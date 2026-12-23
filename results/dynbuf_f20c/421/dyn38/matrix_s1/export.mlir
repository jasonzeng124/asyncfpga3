module {
  handshake.func @matrix(%arg0: memref<900xi32>, %arg1: memref<900xi32>, %arg2: memref<900xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["inA", "inB", "outC", "inA_start", "inB_start", "outC_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.33333332999999998 : f64, "1" = 0.33333332999999998 : f64, "2" = 0.33333332999999998 : f64, "3" = 0.16666666999999999 : f64, "4" = 1.000000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [3 : ui32], "2" = [3 : ui32], "3" = [3 : ui32, 4 : ui32, 2 : ui32], "4" = [2 : ui32, 3 : ui32, 4 : ui32, 5 : ui32, 1 : ui32]}>, resNames = ["inA_end", "inB_end", "outC_end", "end"]} {
    %0:3 = fork [3] %arg6 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg2 : memref<900xi32>] %arg5 (%152, %addressResult_23, %dataResult_24) %204#2 {connectedBlocks = [4 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i32>) -> ()
    %outputs, %memEnd_0 = mem_controller[%arg1 : memref<900xi32>] %arg4 (%addressResult_7) %204#1 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i10>) -> !handshake.channel<i32>
    %outputs_1, %memEnd_2 = mem_controller[%arg0 : memref<900xi32>] %arg3 (%addressResult) %204#0 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i10>) -> !handshake.channel<i32>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui6"} : <i1> to <i5>
    %3 = buffer %index, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i1>
    %4 = buffer %trueResult_35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer72"} : <i5>
    %5 = mux %3 [%2, %4] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i5>, <i5>] to <i5>
    %6 = buffer %5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i5>
    %7 = buffer %6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i5>
    %8:3 = fork [3] %7 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i5>
    %result, %index = control_merge [%0#2, %trueResult_37]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %9 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <>
    %10:2 = fork [2] %9 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <>
    %11 = constant %10#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %12 = extui %11 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i1> to <i5>
    %13 = buffer %trueResult_25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer68"} : <i5>
    %14 = mux %22#3 [%12, %13] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i5>, <i5>] to <i5>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i5>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i5>
    %17:2 = fork [2] %16 {handshake.bb = 2 : ui32, handshake.name = "fork3"} : <i5>
    %18 = mux %22#2 [%8#2, %trueResult_27] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i5>, <i5>] to <i5>
    %19 = mux %22#0 [%8#0, %trueResult_29] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %20 = buffer %trueResult_31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer69"} : <i5>
    %21 = mux %22#1 [%8#1, %20] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i5>, <i5>] to <i5>
    %result_3, %index_4 = control_merge [%10#1, %trueResult_33]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %22:4 = fork [4] %index_4 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i1>
    %23:2 = fork [2] %result_3 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <>
    %24 = constant %23#0 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %25:2 = fork [2] %24 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i1>
    %26 = extui %25#1 {handshake.bb = 2 : ui32, handshake.name = "extui8"} : <i1> to <i32>
    %27 = extui %25#0 {handshake.bb = 3 : ui32, handshake.name = "extui9"} : <i1> to <i5>
    %28 = buffer %18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i5>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i5>
    %30 = buffer %19, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i5>
    %31 = buffer %21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i5>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i5>
    %33 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer54"} : <i5>
    %34 = mux %62#5 [%27, %33] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i5>, <i5>] to <i5>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i5>
    %36:3 = fork [3] %35 {handshake.bb = 3 : ui32, handshake.name = "fork7"} : <i5>
    %37 = extui %36#0 {handshake.bb = 3 : ui32, handshake.name = "extui10"} : <i5> to <i10>
    %38 = extui %36#1 {handshake.bb = 3 : ui32, handshake.name = "extui11"} : <i5> to <i6>
    %39 = constant %64 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 1 : i6} : <>, <i6>
    %40 = buffer %62#6, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i1>
    %41 = mux %40 [%26, %trueResult_9] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %42 = buffer %62#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i1>
    %43 = mux %42 [%29, %trueResult_11] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i5>, <i5>] to <i5>
    %44 = buffer %30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i5>
    %45 = buffer %62#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i1>
    %46 = mux %45 [%44, %trueResult_13] {handshake.bb = 3 : ui32, handshake.name = "mux8"} : <i1>, [<i5>, <i5>] to <i5>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i5>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i5>
    %49:2 = fork [2] %48 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i5>
    %50 = extui %49#1 {handshake.bb = 3 : ui32, handshake.name = "extui12"} : <i5> to <i64>
    %51:4 = fork [4] %50 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i64>
    %52 = buffer %62#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i1>
    %53 = mux %52 [%32, %trueResult_15] {handshake.bb = 3 : ui32, handshake.name = "mux9"} : <i1>, [<i5>, <i5>] to <i5>
    %54 = buffer %62#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i1>
    %55 = mux %54 [%17#1, %trueResult_17] {handshake.bb = 3 : ui32, handshake.name = "mux10"} : <i1>, [<i5>, <i5>] to <i5>
    %56 = buffer %62#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i1>
    %57 = mux %56 [%17#0, %trueResult_19] {handshake.bb = 3 : ui32, handshake.name = "mux11"} : <i1>, [<i5>, <i5>] to <i5>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i5>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i5>
    %60:2 = fork [2] %59 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i5>
    %61 = extui %60#0 {handshake.bb = 3 : ui32, handshake.name = "extui13"} : <i5> to <i10>
    %result_5, %index_6 = control_merge [%23#1, %trueResult_21]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %62:7 = fork [7] %index_6 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i1>
    %63 = source {handshake.bb = 3 : ui32, handshake.name = "source0"} : <>
    %64 = source {handshake.bb = 3 : ui32, handshake.name = "source1"} : <>
    %65 = source {handshake.bb = 3 : ui32, handshake.name = "source2"} : <>
    %66 = constant %65 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = 4 : i64} : <>, <i64>
    %67:2 = fork [2] %66 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i64>
    %68 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %69 = constant %68 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 3 : i64} : <>, <i64>
    %70:2 = fork [2] %69 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i64>
    %71 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %72 = constant %71 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 2 : i64} : <>, <i64>
    %73:2 = fork [2] %72 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i64>
    %74 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %75 = constant %74 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 1 : i64} : <>, <i64>
    %76:2 = fork [2] %75 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i64>
    %77 = shli %51#0, %76#1 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i64>
    %78 = trunci %77 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %79 = shli %51#1, %73#1 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %80 = trunci %79 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %81 = addi %78, %80 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i10>
    %82 = shli %51#2, %70#1 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %83 = trunci %82 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %84 = shli %51#3, %67#1 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i64>
    %85 = trunci %84 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %86 = addi %83, %85 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i10>
    %87 = buffer %81, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i10>
    %88 = buffer %86, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i10>
    %89 = addi %87, %88 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i10>
    %90 = buffer %37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i10>
    %91 = buffer %90, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i10>
    %92 = buffer %89, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i10>
    %93 = addi %92, %91 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%93] %outputs_1 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %94 = buffer %36#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i5>
    %95 = extui %94 {handshake.bb = 3 : ui32, handshake.name = "extui4"} : <i5> to <i64>
    %96:4 = fork [4] %95 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %97 = shli %96#3, %76#0 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i64>
    %98 = trunci %97 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %99 = shli %96#2, %73#0 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i64>
    %100 = trunci %99 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %101 = addi %98, %100 {handshake.bb = 3 : ui32, handshake.name = "addi10"} : <i10>
    %102 = shli %96#1, %70#0 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i64>
    %103 = trunci %102 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %104 = shli %96#0, %67#0 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i64>
    %105 = trunci %104 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %106 = addi %103, %105 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i10>
    %107 = buffer %101, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i10>
    %108 = buffer %106, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i10>
    %109 = addi %107, %108 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i10>
    %110 = buffer %109, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <i10>
    %111 = addi %110, %61 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i10>
    %addressResult_7, %dataResult_8 = load[%111] %outputs {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i10>, <i32>, <i10>, <i32>
    %112 = muli %dataResult, %dataResult_8 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %113 = buffer %41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %114 = buffer %113, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %115 = buffer %114, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %116 = addi %115, %112 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %117 = buffer %38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i6>
    %118 = addi %117, %39 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i6>
    %119:2 = fork [2] %118 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i6>
    %120 = buffer %119#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <i6>
    %121 = trunci %120 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i6> to <i5>
    %122 = constant %63 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 30 : i6} : <>, <i6>
    %123 = buffer %119#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer45"} : <i6>
    %124 = cmpi ult, %123, %122 {handshake.bb = 3 : ui32, handshake.name = "cmpi0"} : <i6>
    %125:8 = fork [8] %124 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i1>
    %trueResult, %falseResult = cond_br %125#0, %121 {handshake.bb = 3 : ui32, handshake.name = "cond_br3"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %126 = buffer %116, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <i32>
    %127 = buffer %125#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer51"} : <i1>
    %128 = buffer %127, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer52"} : <i1>
    %trueResult_9, %falseResult_10 = cond_br %128, %126 {handshake.bb = 3 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %129 = buffer %43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i5>
    %130 = buffer %129, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i5>
    %131 = buffer %125#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer48"} : <i1>
    %trueResult_11, %falseResult_12 = cond_br %131, %130 {handshake.bb = 3 : ui32, handshake.name = "cond_br5"} : <i1>, <i5>
    %132 = buffer %125#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer46"} : <i1>
    %trueResult_13, %falseResult_14 = cond_br %132, %49#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br6"} : <i1>, <i5>
    %133 = buffer %53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i5>
    %134 = buffer %133, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i5>
    %135 = buffer %125#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer47"} : <i1>
    %trueResult_15, %falseResult_16 = cond_br %135, %134 {handshake.bb = 3 : ui32, handshake.name = "cond_br7"} : <i1>, <i5>
    %136 = buffer %55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i5>
    %137 = buffer %136, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i5>
    %138 = buffer %125#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer50"} : <i1>
    %trueResult_17, %falseResult_18 = cond_br %138, %137 {handshake.bb = 3 : ui32, handshake.name = "cond_br8"} : <i1>, <i5>
    %139 = buffer %125#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer49"} : <i1>
    %trueResult_19, %falseResult_20 = cond_br %139, %60#1 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i5>
    sink %falseResult_20 {handshake.name = "sink1"} : <i5>
    %140 = buffer %result_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <>
    %141 = buffer %125#7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer53"} : <i1>
    %trueResult_21, %falseResult_22 = cond_br %141, %140 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %142:2 = fork [2] %falseResult_16 {handshake.bb = 4 : ui32, handshake.name = "fork19"} : <i5>
    %143 = extui %142#1 {handshake.bb = 4 : ui32, handshake.name = "extui14"} : <i5> to <i64>
    %144 = buffer %143, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer57"} : <i64>
    %145:4 = fork [4] %144 {handshake.bb = 4 : ui32, handshake.name = "fork20"} : <i64>
    %146 = buffer %falseResult_18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer58"} : <i5>
    %147:2 = fork [2] %146 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i5>
    %148 = extui %147#0 {handshake.bb = 4 : ui32, handshake.name = "extui15"} : <i5> to <i10>
    %149 = extui %147#1 {handshake.bb = 4 : ui32, handshake.name = "extui16"} : <i5> to <i6>
    %150 = constant %154 {handshake.bb = 4 : ui32, handshake.name = "constant24", value = 1 : i6} : <>, <i6>
    %151:2 = fork [2] %falseResult_22 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <>
    %152 = constant %151#0 {handshake.bb = 4 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %153 = source {handshake.bb = 4 : ui32, handshake.name = "source6"} : <>
    %154 = source {handshake.bb = 4 : ui32, handshake.name = "source7"} : <>
    %155 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %156 = constant %155 {handshake.bb = 4 : ui32, handshake.name = "constant18", value = 4 : i64} : <>, <i64>
    %157 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %158 = constant %157 {handshake.bb = 4 : ui32, handshake.name = "constant19", value = 3 : i64} : <>, <i64>
    %159 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %160 = constant %159 {handshake.bb = 4 : ui32, handshake.name = "constant20", value = 2 : i64} : <>, <i64>
    %161 = source {handshake.bb = 4 : ui32, handshake.name = "source11"} : <>
    %162 = constant %161 {handshake.bb = 4 : ui32, handshake.name = "constant21", value = 1 : i64} : <>, <i64>
    %163 = shli %145#0, %162 {handshake.bb = 4 : ui32, handshake.name = "shli8"} : <i64>
    %164 = trunci %163 {handshake.bb = 4 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %165 = shli %145#1, %160 {handshake.bb = 4 : ui32, handshake.name = "shli9"} : <i64>
    %166 = trunci %165 {handshake.bb = 4 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %167 = addi %164, %166 {handshake.bb = 4 : ui32, handshake.name = "addi13"} : <i10>
    %168 = shli %145#2, %158 {handshake.bb = 4 : ui32, handshake.name = "shli10"} : <i64>
    %169 = trunci %168 {handshake.bb = 4 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %170 = shli %145#3, %156 {handshake.bb = 4 : ui32, handshake.name = "shli11"} : <i64>
    %171 = trunci %170 {handshake.bb = 4 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %172 = addi %169, %171 {handshake.bb = 4 : ui32, handshake.name = "addi14"} : <i10>
    %173 = buffer %167, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer61"} : <i10>
    %174 = buffer %172, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer62"} : <i10>
    %175 = addi %173, %174 {handshake.bb = 4 : ui32, handshake.name = "addi15"} : <i10>
    %176 = buffer %148, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer59"} : <i10>
    %177 = buffer %176, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer60"} : <i10>
    %178 = buffer %175, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer63"} : <i10>
    %179 = addi %178, %177 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i10>
    %addressResult_23, %dataResult_24 = store[%179] %falseResult_10 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store2"} : <i10>, <i32>, <i10>, <i32>
    %180 = addi %149, %150 {handshake.bb = 4 : ui32, handshake.name = "addi5"} : <i6>
    %181 = buffer %180, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer64"} : <i6>
    %182:2 = fork [2] %181 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i6>
    %183 = trunci %182#0 {handshake.bb = 4 : ui32, handshake.name = "trunci13"} : <i6> to <i5>
    %184 = constant %153 {handshake.bb = 4 : ui32, handshake.name = "constant25", value = 30 : i6} : <>, <i6>
    %185 = cmpi ult, %182#1, %184 {handshake.bb = 4 : ui32, handshake.name = "cmpi1"} : <i6>
    %186:5 = fork [5] %185 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i1>
    %trueResult_25, %falseResult_26 = cond_br %186#0, %183 {handshake.bb = 4 : ui32, handshake.name = "cond_br11"} : <i1>, <i5>
    sink %falseResult_26 {handshake.name = "sink3"} : <i5>
    %187 = buffer %falseResult_12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer55"} : <i5>
    %188 = buffer %186#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer66"} : <i1>
    %trueResult_27, %falseResult_28 = cond_br %188, %187 {handshake.bb = 4 : ui32, handshake.name = "cond_br12"} : <i1>, <i5>
    %189 = buffer %falseResult_14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer56"} : <i5>
    %190 = buffer %186#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer65"} : <i1>
    %trueResult_29, %falseResult_30 = cond_br %190, %189 {handshake.bb = 4 : ui32, handshake.name = "cond_br13"} : <i1>, <i5>
    sink %falseResult_30 {handshake.name = "sink4"} : <i5>
    %trueResult_31, %falseResult_32 = cond_br %186#2, %142#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br14"} : <i1>, <i5>
    sink %falseResult_32 {handshake.name = "sink5"} : <i5>
    %191 = buffer %186#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer67"} : <i1>
    %trueResult_33, %falseResult_34 = cond_br %191, %151#1 {handshake.bb = 4 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %192 = extui %falseResult_28 {handshake.bb = 5 : ui32, handshake.name = "extui17"} : <i5> to <i6>
    %193 = constant %195 {handshake.bb = 5 : ui32, handshake.name = "constant26", value = 1 : i6} : <>, <i6>
    %194 = source {handshake.bb = 5 : ui32, handshake.name = "source12"} : <>
    %195 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %196 = buffer %192, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer70"} : <i6>
    %197 = addi %196, %193 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i6>
    %198 = buffer %197, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer71"} : <i6>
    %199:2 = fork [2] %198 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <i6>
    %200 = trunci %199#0 {handshake.bb = 5 : ui32, handshake.name = "trunci14"} : <i6> to <i5>
    %201 = constant %194 {handshake.bb = 5 : ui32, handshake.name = "constant27", value = 30 : i6} : <>, <i6>
    %202 = cmpi ult, %199#1, %201 {handshake.bb = 5 : ui32, handshake.name = "cmpi2"} : <i6>
    %203:2 = fork [2] %202 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_35, %falseResult_36 = cond_br %203#0, %200 {handshake.bb = 5 : ui32, handshake.name = "cond_br16"} : <i1>, <i5>
    sink %falseResult_36 {handshake.name = "sink7"} : <i5>
    %trueResult_37, %falseResult_38 = cond_br %203#1, %falseResult_34 {handshake.bb = 5 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %204:3 = fork [3] %falseResult_38 {handshake.bb = 6 : ui32, handshake.name = "fork27"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %memEnd_2, %memEnd_0, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

