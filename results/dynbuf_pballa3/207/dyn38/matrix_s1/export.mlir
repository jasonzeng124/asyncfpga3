module {
  handshake.func @matrix(%arg0: memref<900xi32>, %arg1: memref<900xi32>, %arg2: memref<900xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["inA", "inB", "outC", "inA_start", "inB_start", "outC_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.000000e+00 : f64, "1" = 1.000000e+00 : f64, "2" = 1.000000e+00 : f64, "3" = 5.000000e-01 : f64, "4" = 2.500000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [3 : ui32], "2" = [3 : ui32], "3" = [3 : ui32, 4 : ui32, 2 : ui32], "4" = [2 : ui32, 3 : ui32, 4 : ui32, 5 : ui32, 1 : ui32]}>, resNames = ["inA_end", "inB_end", "outC_end", "end"]} {
    %0:3 = fork [3] %arg6 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg2 : memref<900xi32>] %arg5 (%126, %addressResult_23, %dataResult_24) %171#2 {connectedBlocks = [4 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i32>) -> ()
    %outputs, %memEnd_0 = mem_controller[%arg1 : memref<900xi32>] %arg4 (%addressResult_7) %171#1 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i10>) -> !handshake.channel<i32>
    %outputs_1, %memEnd_2 = mem_controller[%arg0 : memref<900xi32>] %arg3 (%addressResult) %171#0 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i10>) -> !handshake.channel<i32>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui6"} : <i1> to <i5>
    %3 = buffer %index, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i1>
    %4 = mux %3 [%2, %trueResult_35] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i5>, <i5>] to <i5>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i5>
    %6:3 = fork [3] %5 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i5>
    %result, %index = control_merge [%0#2, %trueResult_37]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %7:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <>
    %8 = constant %7#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %9 = extui %8 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i1> to <i5>
    %10 = mux %16#3 [%9, %trueResult_25] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i5>, <i5>] to <i5>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i5>
    %12:2 = fork [2] %11 {handshake.bb = 2 : ui32, handshake.name = "fork3"} : <i5>
    %13 = mux %16#2 [%6#2, %trueResult_27] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i5>, <i5>] to <i5>
    %14 = mux %16#0 [%6#0, %trueResult_29] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %15 = mux %16#1 [%6#1, %trueResult_31] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i5>, <i5>] to <i5>
    %result_3, %index_4 = control_merge [%7#1, %trueResult_33]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %16:4 = fork [4] %index_4 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i1>
    %17:2 = fork [2] %result_3 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <>
    %18 = constant %17#0 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %19:2 = fork [2] %18 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i1>
    %20 = extui %19#1 {handshake.bb = 2 : ui32, handshake.name = "extui8"} : <i1> to <i32>
    %21 = extui %19#0 {handshake.bb = 3 : ui32, handshake.name = "extui9"} : <i1> to <i5>
    %22 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i5>
    %23 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i5>
    %24 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i5>
    %25 = mux %48#5 [%21, %trueResult] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i5>, <i5>] to <i5>
    %26 = buffer %25, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i5>
    %27:3 = fork [3] %26 {handshake.bb = 3 : ui32, handshake.name = "fork7"} : <i5>
    %28 = buffer %27#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i5>
    %29 = extui %28 {handshake.bb = 3 : ui32, handshake.name = "extui10"} : <i5> to <i10>
    %30 = extui %27#1 {handshake.bb = 3 : ui32, handshake.name = "extui11"} : <i5> to <i6>
    %31 = constant %50 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 1 : i6} : <>, <i6>
    %32 = buffer %48#6, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i1>
    %33 = mux %32 [%20, %trueResult_9] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %34 = mux %48#2 [%22, %trueResult_11] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i5>, <i5>] to <i5>
    %35 = mux %48#0 [%23, %trueResult_13] {handshake.bb = 3 : ui32, handshake.name = "mux8"} : <i1>, [<i5>, <i5>] to <i5>
    %36 = buffer %35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i5>
    %37 = buffer %36, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i5>
    %38:2 = fork [2] %37 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i5>
    %39 = extui %38#1 {handshake.bb = 3 : ui32, handshake.name = "extui12"} : <i5> to <i64>
    %40:4 = fork [4] %39 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i64>
    %41 = mux %48#1 [%24, %trueResult_15] {handshake.bb = 3 : ui32, handshake.name = "mux9"} : <i1>, [<i5>, <i5>] to <i5>
    %42 = mux %48#4 [%12#1, %trueResult_17] {handshake.bb = 3 : ui32, handshake.name = "mux10"} : <i1>, [<i5>, <i5>] to <i5>
    %43 = mux %48#3 [%12#0, %trueResult_19] {handshake.bb = 3 : ui32, handshake.name = "mux11"} : <i1>, [<i5>, <i5>] to <i5>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i5>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i5>
    %46:2 = fork [2] %45 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i5>
    %47 = extui %46#0 {handshake.bb = 3 : ui32, handshake.name = "extui13"} : <i5> to <i10>
    %result_5, %index_6 = control_merge [%17#1, %trueResult_21]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %48:7 = fork [7] %index_6 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i1>
    %49 = source {handshake.bb = 3 : ui32, handshake.name = "source0"} : <>
    %50 = source {handshake.bb = 3 : ui32, handshake.name = "source1"} : <>
    %51 = source {handshake.bb = 3 : ui32, handshake.name = "source2"} : <>
    %52 = constant %51 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = 4 : i64} : <>, <i64>
    %53:2 = fork [2] %52 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i64>
    %54 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %55 = constant %54 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 3 : i64} : <>, <i64>
    %56:2 = fork [2] %55 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i64>
    %57 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %58 = constant %57 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 2 : i64} : <>, <i64>
    %59:2 = fork [2] %58 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i64>
    %60 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %61 = constant %60 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 1 : i64} : <>, <i64>
    %62:2 = fork [2] %61 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i64>
    %63 = shli %40#0, %62#1 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i64>
    %64 = trunci %63 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %65 = shli %40#1, %59#1 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %66 = trunci %65 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %67 = addi %64, %66 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i10>
    %68 = shli %40#2, %56#1 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %69 = trunci %68 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %70 = shli %40#3, %53#1 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i64>
    %71 = trunci %70 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %72 = addi %69, %71 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i10>
    %73 = addi %67, %72 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i10>
    %74 = addi %73, %29 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%74] %outputs_1 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %75 = extui %27#2 {handshake.bb = 3 : ui32, handshake.name = "extui4"} : <i5> to <i64>
    %76 = buffer %75, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i64>
    %77:4 = fork [4] %76 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %78 = shli %77#3, %62#0 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i64>
    %79 = trunci %78 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %80 = shli %77#2, %59#0 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i64>
    %81 = trunci %80 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %82 = addi %79, %81 {handshake.bb = 3 : ui32, handshake.name = "addi10"} : <i10>
    %83 = shli %77#1, %56#0 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i64>
    %84 = trunci %83 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %85 = shli %77#0, %53#0 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i64>
    %86 = trunci %85 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %87 = addi %84, %86 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i10>
    %88 = addi %82, %87 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i10>
    %89 = addi %88, %47 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i10>
    %addressResult_7, %dataResult_8 = load[%89] %outputs {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i10>, <i32>, <i10>, <i32>
    %90 = muli %dataResult, %dataResult_8 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %91 = buffer %33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %92 = buffer %91, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %93 = buffer %92, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %94 = addi %93, %90 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %95 = addi %30, %31 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i6>
    %96 = buffer %95, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i6>
    %97:2 = fork [2] %96 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i6>
    %98 = buffer %97#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i6>
    %99 = trunci %98 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i6> to <i5>
    %100 = constant %49 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 30 : i6} : <>, <i6>
    %101 = buffer %97#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i6>
    %102 = cmpi ult, %101, %100 {handshake.bb = 3 : ui32, handshake.name = "cmpi0"} : <i6>
    %103:8 = fork [8] %102 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i1>
    %trueResult, %falseResult = cond_br %103#0, %99 {handshake.bb = 3 : ui32, handshake.name = "cond_br3"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %104 = buffer %103#6, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i1>
    %trueResult_9, %falseResult_10 = cond_br %104, %94 {handshake.bb = 3 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %105 = buffer %34, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i5>
    %106 = buffer %105, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i5>
    %107 = buffer %103#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i1>
    %trueResult_11, %falseResult_12 = cond_br %107, %106 {handshake.bb = 3 : ui32, handshake.name = "cond_br5"} : <i1>, <i5>
    %108 = buffer %38#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i5>
    %109 = buffer %103#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i1>
    %trueResult_13, %falseResult_14 = cond_br %109, %108 {handshake.bb = 3 : ui32, handshake.name = "cond_br6"} : <i1>, <i5>
    %110 = buffer %41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i5>
    %111 = buffer %110, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i5>
    %trueResult_15, %falseResult_16 = cond_br %103#2, %111 {handshake.bb = 3 : ui32, handshake.name = "cond_br7"} : <i1>, <i5>
    %112 = buffer %42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i5>
    %113 = buffer %112, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i5>
    %trueResult_17, %falseResult_18 = cond_br %103#5, %113 {handshake.bb = 3 : ui32, handshake.name = "cond_br8"} : <i1>, <i5>
    %trueResult_19, %falseResult_20 = cond_br %103#4, %46#1 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i5>
    sink %falseResult_20 {handshake.name = "sink1"} : <i5>
    %114 = buffer %result_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <>
    %trueResult_21, %falseResult_22 = cond_br %103#7, %114 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %115 = buffer %falseResult_16, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer31"} : <i5>
    %116:2 = fork [2] %115 {handshake.bb = 4 : ui32, handshake.name = "fork19"} : <i5>
    %117 = buffer %116#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer32"} : <i5>
    %118 = extui %117 {handshake.bb = 4 : ui32, handshake.name = "extui14"} : <i5> to <i64>
    %119:4 = fork [4] %118 {handshake.bb = 4 : ui32, handshake.name = "fork20"} : <i64>
    %120:2 = fork [2] %falseResult_18 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i5>
    %121 = buffer %120#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer33"} : <i5>
    %122 = extui %121 {handshake.bb = 4 : ui32, handshake.name = "extui15"} : <i5> to <i10>
    %123 = extui %120#1 {handshake.bb = 4 : ui32, handshake.name = "extui16"} : <i5> to <i6>
    %124 = constant %128 {handshake.bb = 4 : ui32, handshake.name = "constant24", value = 1 : i6} : <>, <i6>
    %125:2 = fork [2] %falseResult_22 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <>
    %126 = constant %125#0 {handshake.bb = 4 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %127 = source {handshake.bb = 4 : ui32, handshake.name = "source6"} : <>
    %128 = source {handshake.bb = 4 : ui32, handshake.name = "source7"} : <>
    %129 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %130 = constant %129 {handshake.bb = 4 : ui32, handshake.name = "constant18", value = 4 : i64} : <>, <i64>
    %131 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %132 = constant %131 {handshake.bb = 4 : ui32, handshake.name = "constant19", value = 3 : i64} : <>, <i64>
    %133 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %134 = constant %133 {handshake.bb = 4 : ui32, handshake.name = "constant20", value = 2 : i64} : <>, <i64>
    %135 = source {handshake.bb = 4 : ui32, handshake.name = "source11"} : <>
    %136 = constant %135 {handshake.bb = 4 : ui32, handshake.name = "constant21", value = 1 : i64} : <>, <i64>
    %137 = shli %119#0, %136 {handshake.bb = 4 : ui32, handshake.name = "shli8"} : <i64>
    %138 = trunci %137 {handshake.bb = 4 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %139 = shli %119#1, %134 {handshake.bb = 4 : ui32, handshake.name = "shli9"} : <i64>
    %140 = trunci %139 {handshake.bb = 4 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %141 = addi %138, %140 {handshake.bb = 4 : ui32, handshake.name = "addi13"} : <i10>
    %142 = shli %119#2, %132 {handshake.bb = 4 : ui32, handshake.name = "shli10"} : <i64>
    %143 = trunci %142 {handshake.bb = 4 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %144 = shli %119#3, %130 {handshake.bb = 4 : ui32, handshake.name = "shli11"} : <i64>
    %145 = trunci %144 {handshake.bb = 4 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %146 = addi %143, %145 {handshake.bb = 4 : ui32, handshake.name = "addi14"} : <i10>
    %147 = addi %141, %146 {handshake.bb = 4 : ui32, handshake.name = "addi15"} : <i10>
    %148 = addi %147, %122 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i10>
    %149 = buffer %148, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer35"} : <i10>
    %addressResult_23, %dataResult_24 = store[%149] %falseResult_10 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store2"} : <i10>, <i32>, <i10>, <i32>
    %150 = addi %123, %124 {handshake.bb = 4 : ui32, handshake.name = "addi5"} : <i6>
    %151 = buffer %150, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer36"} : <i6>
    %152:2 = fork [2] %151 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i6>
    %153 = trunci %152#0 {handshake.bb = 4 : ui32, handshake.name = "trunci13"} : <i6> to <i5>
    %154 = constant %127 {handshake.bb = 4 : ui32, handshake.name = "constant25", value = 30 : i6} : <>, <i6>
    %155 = cmpi ult, %152#1, %154 {handshake.bb = 4 : ui32, handshake.name = "cmpi1"} : <i6>
    %156:5 = fork [5] %155 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i1>
    %trueResult_25, %falseResult_26 = cond_br %156#0, %153 {handshake.bb = 4 : ui32, handshake.name = "cond_br11"} : <i1>, <i5>
    sink %falseResult_26 {handshake.name = "sink3"} : <i5>
    %trueResult_27, %falseResult_28 = cond_br %156#3, %falseResult_12 {handshake.bb = 4 : ui32, handshake.name = "cond_br12"} : <i1>, <i5>
    %trueResult_29, %falseResult_30 = cond_br %156#1, %falseResult_14 {handshake.bb = 4 : ui32, handshake.name = "cond_br13"} : <i1>, <i5>
    sink %falseResult_30 {handshake.name = "sink4"} : <i5>
    %trueResult_31, %falseResult_32 = cond_br %156#2, %116#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br14"} : <i1>, <i5>
    sink %falseResult_32 {handshake.name = "sink5"} : <i5>
    %157 = buffer %125#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer34"} : <>
    %trueResult_33, %falseResult_34 = cond_br %156#4, %157 {handshake.bb = 4 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %158 = extui %falseResult_28 {handshake.bb = 5 : ui32, handshake.name = "extui17"} : <i5> to <i6>
    %159 = constant %162 {handshake.bb = 5 : ui32, handshake.name = "constant26", value = 1 : i6} : <>, <i6>
    %160 = buffer %falseResult_34, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer37"} : <>
    %161 = source {handshake.bb = 5 : ui32, handshake.name = "source12"} : <>
    %162 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %163 = buffer %158, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer38"} : <i6>
    %164 = addi %163, %159 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i6>
    %165 = buffer %164, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer39"} : <i6>
    %166:2 = fork [2] %165 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <i6>
    %167 = trunci %166#0 {handshake.bb = 5 : ui32, handshake.name = "trunci14"} : <i6> to <i5>
    %168 = constant %161 {handshake.bb = 5 : ui32, handshake.name = "constant27", value = 30 : i6} : <>, <i6>
    %169 = cmpi ult, %166#1, %168 {handshake.bb = 5 : ui32, handshake.name = "cmpi2"} : <i6>
    %170:2 = fork [2] %169 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_35, %falseResult_36 = cond_br %170#0, %167 {handshake.bb = 5 : ui32, handshake.name = "cond_br16"} : <i1>, <i5>
    sink %falseResult_36 {handshake.name = "sink7"} : <i5>
    %trueResult_37, %falseResult_38 = cond_br %170#1, %160 {handshake.bb = 5 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %171:3 = fork [3] %falseResult_38 {handshake.bb = 6 : ui32, handshake.name = "fork27"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %memEnd_2, %memEnd_0, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

