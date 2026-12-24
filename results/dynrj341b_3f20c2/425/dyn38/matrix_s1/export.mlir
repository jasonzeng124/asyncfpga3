module {
  handshake.func @matrix(%arg0: memref<900xi32>, %arg1: memref<900xi32>, %arg2: memref<900xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["inA", "inB", "outC", "inA_start", "inB_start", "outC_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 5.000000e-01 : f64, "1" = 5.000000e-01 : f64, "2" = 5.000000e-01 : f64, "3" = 0.33333332999999998 : f64, "4" = 0.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [3 : ui32], "2" = [3 : ui32], "3" = [3 : ui32, 4 : ui32, 2 : ui32], "4" = [2 : ui32, 3 : ui32, 4 : ui32, 5 : ui32, 1 : ui32]}>, resNames = ["inA_end", "inB_end", "outC_end", "end"]} {
    %0:3 = fork [3] %arg6 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg2 : memref<900xi32>] %arg5 (%135, %addressResult_23, %dataResult_24) %180#2 {connectedBlocks = [4 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i32>) -> ()
    %outputs, %memEnd_0 = mem_controller[%arg1 : memref<900xi32>] %arg4 (%addressResult_7) %180#1 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i10>) -> !handshake.channel<i32>
    %outputs_1, %memEnd_2 = mem_controller[%arg0 : memref<900xi32>] %arg3 (%addressResult) %180#0 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i10>) -> !handshake.channel<i32>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui6"} : <i1> to <i5>
    %3 = mux %index [%2, %trueResult_35] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i5>, <i5>] to <i5>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i5>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i5>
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
    %25 = mux %52#5 [%21, %trueResult] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i5>, <i5>] to <i5>
    %26 = buffer %25, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i5>
    %27:3 = fork [3] %26 {handshake.bb = 3 : ui32, handshake.name = "fork7"} : <i5>
    %28 = extui %27#0 {handshake.bb = 3 : ui32, handshake.name = "extui10"} : <i5> to <i10>
    %29 = extui %27#1 {handshake.bb = 3 : ui32, handshake.name = "extui11"} : <i5> to <i6>
    %30 = constant %54 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 1 : i6} : <>, <i6>
    %31 = buffer %52#6, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i1>
    %32 = mux %31 [%20, %trueResult_9] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %33 = buffer %trueResult_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i5>
    %34 = mux %52#2 [%22, %33] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i5>, <i5>] to <i5>
    %35 = buffer %trueResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i5>
    %36 = mux %52#0 [%23, %35] {handshake.bb = 3 : ui32, handshake.name = "mux8"} : <i1>, [<i5>, <i5>] to <i5>
    %37 = buffer %36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i5>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i5>
    %39:2 = fork [2] %38 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i5>
    %40 = extui %39#1 {handshake.bb = 3 : ui32, handshake.name = "extui12"} : <i5> to <i64>
    %41:4 = fork [4] %40 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i64>
    %42 = buffer %trueResult_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i5>
    %43 = mux %52#1 [%24, %42] {handshake.bb = 3 : ui32, handshake.name = "mux9"} : <i1>, [<i5>, <i5>] to <i5>
    %44 = buffer %trueResult_17, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i5>
    %45 = mux %52#4 [%12#1, %44] {handshake.bb = 3 : ui32, handshake.name = "mux10"} : <i1>, [<i5>, <i5>] to <i5>
    %46 = buffer %trueResult_19, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i5>
    %47 = mux %52#3 [%12#0, %46] {handshake.bb = 3 : ui32, handshake.name = "mux11"} : <i1>, [<i5>, <i5>] to <i5>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i5>
    %49:2 = fork [2] %48 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i5>
    %50 = buffer %49#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i5>
    %51 = extui %50 {handshake.bb = 3 : ui32, handshake.name = "extui13"} : <i5> to <i10>
    %result_5, %index_6 = control_merge [%17#1, %trueResult_21]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %52:7 = fork [7] %index_6 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i1>
    %53 = source {handshake.bb = 3 : ui32, handshake.name = "source0"} : <>
    %54 = source {handshake.bb = 3 : ui32, handshake.name = "source1"} : <>
    %55 = source {handshake.bb = 3 : ui32, handshake.name = "source2"} : <>
    %56 = constant %55 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = 4 : i64} : <>, <i64>
    %57:2 = fork [2] %56 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i64>
    %58 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %59 = constant %58 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 3 : i64} : <>, <i64>
    %60:2 = fork [2] %59 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i64>
    %61 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %62 = constant %61 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 2 : i64} : <>, <i64>
    %63:2 = fork [2] %62 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i64>
    %64 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %65 = constant %64 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 1 : i64} : <>, <i64>
    %66:2 = fork [2] %65 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i64>
    %67 = shli %41#0, %66#1 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i64>
    %68 = trunci %67 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %69 = shli %41#1, %63#1 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %70 = trunci %69 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %71 = addi %68, %70 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i10>
    %72 = shli %41#2, %60#1 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %73 = trunci %72 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %74 = shli %41#3, %57#1 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i64>
    %75 = trunci %74 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %76 = addi %73, %75 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i10>
    %77 = addi %71, %76 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i10>
    %78 = buffer %28, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i10>
    %79 = buffer %77, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i10>
    %80 = addi %79, %78 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%80] %outputs_1 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %81 = extui %27#2 {handshake.bb = 3 : ui32, handshake.name = "extui4"} : <i5> to <i64>
    %82 = buffer %81, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i64>
    %83:4 = fork [4] %82 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %84 = shli %83#3, %66#0 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i64>
    %85 = trunci %84 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %86 = shli %83#2, %63#0 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i64>
    %87 = trunci %86 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %88 = addi %85, %87 {handshake.bb = 3 : ui32, handshake.name = "addi10"} : <i10>
    %89 = shli %83#1, %60#0 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i64>
    %90 = trunci %89 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %91 = shli %83#0, %57#0 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i64>
    %92 = trunci %91 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %93 = addi %90, %92 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i10>
    %94 = addi %88, %93 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i10>
    %95 = buffer %94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i10>
    %96 = addi %95, %51 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i10>
    %addressResult_7, %dataResult_8 = load[%96] %outputs {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i10>, <i32>, <i10>, <i32>
    %97 = muli %dataResult, %dataResult_8 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %98 = buffer %32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %99 = buffer %98, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %100 = buffer %99, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %101 = addi %100, %97 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %102 = addi %29, %30 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i6>
    %103 = buffer %102, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i6>
    %104:2 = fork [2] %103 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i6>
    %105 = buffer %104#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i6>
    %106 = trunci %105 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i6> to <i5>
    %107 = constant %53 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 30 : i6} : <>, <i6>
    %108 = cmpi ult, %104#1, %107 {handshake.bb = 3 : ui32, handshake.name = "cmpi0"} : <i6>
    %109:8 = fork [8] %108 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i1>
    %110 = buffer %109#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i1>
    %trueResult, %falseResult = cond_br %110, %106 {handshake.bb = 3 : ui32, handshake.name = "cond_br3"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %111 = buffer %109#6, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i1>
    %trueResult_9, %falseResult_10 = cond_br %111, %101 {handshake.bb = 3 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %112 = buffer %34, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i5>
    %113 = buffer %112, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i5>
    %trueResult_11, %falseResult_12 = cond_br %109#3, %113 {handshake.bb = 3 : ui32, handshake.name = "cond_br5"} : <i1>, <i5>
    %trueResult_13, %falseResult_14 = cond_br %109#1, %39#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br6"} : <i1>, <i5>
    %114 = buffer %43, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i5>
    %115 = buffer %114, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i5>
    %trueResult_15, %falseResult_16 = cond_br %109#2, %115 {handshake.bb = 3 : ui32, handshake.name = "cond_br7"} : <i1>, <i5>
    %116 = buffer %45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i5>
    %117 = buffer %116, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i5>
    %trueResult_17, %falseResult_18 = cond_br %109#5, %117 {handshake.bb = 3 : ui32, handshake.name = "cond_br8"} : <i1>, <i5>
    %118 = buffer %49#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i5>
    %trueResult_19, %falseResult_20 = cond_br %109#4, %118 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i5>
    sink %falseResult_20 {handshake.name = "sink1"} : <i5>
    %119 = buffer %result_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <>
    %120 = buffer %109#7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i1>
    %trueResult_21, %falseResult_22 = cond_br %120, %119 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %121 = buffer %falseResult_12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer33"} : <i5>
    %122 = buffer %falseResult_16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer36"} : <i5>
    %123:2 = fork [2] %122 {handshake.bb = 4 : ui32, handshake.name = "fork19"} : <i5>
    %124 = extui %123#1 {handshake.bb = 4 : ui32, handshake.name = "extui14"} : <i5> to <i64>
    %125 = buffer %124, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer40"} : <i64>
    %126:4 = fork [4] %125 {handshake.bb = 4 : ui32, handshake.name = "fork20"} : <i64>
    %127 = buffer %falseResult_18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer41"} : <i5>
    %128:2 = fork [2] %127 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i5>
    %129 = buffer %128#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer42"} : <i5>
    %130 = buffer %129, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer43"} : <i5>
    %131 = extui %130 {handshake.bb = 4 : ui32, handshake.name = "extui15"} : <i5> to <i10>
    %132 = extui %128#1 {handshake.bb = 4 : ui32, handshake.name = "extui16"} : <i5> to <i6>
    %133 = constant %137 {handshake.bb = 4 : ui32, handshake.name = "constant24", value = 1 : i6} : <>, <i6>
    %134:2 = fork [2] %falseResult_22 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <>
    %135 = constant %134#0 {handshake.bb = 4 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %136 = source {handshake.bb = 4 : ui32, handshake.name = "source6"} : <>
    %137 = source {handshake.bb = 4 : ui32, handshake.name = "source7"} : <>
    %138 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %139 = constant %138 {handshake.bb = 4 : ui32, handshake.name = "constant18", value = 4 : i64} : <>, <i64>
    %140 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %141 = constant %140 {handshake.bb = 4 : ui32, handshake.name = "constant19", value = 3 : i64} : <>, <i64>
    %142 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %143 = constant %142 {handshake.bb = 4 : ui32, handshake.name = "constant20", value = 2 : i64} : <>, <i64>
    %144 = source {handshake.bb = 4 : ui32, handshake.name = "source11"} : <>
    %145 = constant %144 {handshake.bb = 4 : ui32, handshake.name = "constant21", value = 1 : i64} : <>, <i64>
    %146 = shli %126#0, %145 {handshake.bb = 4 : ui32, handshake.name = "shli8"} : <i64>
    %147 = trunci %146 {handshake.bb = 4 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %148 = shli %126#1, %143 {handshake.bb = 4 : ui32, handshake.name = "shli9"} : <i64>
    %149 = trunci %148 {handshake.bb = 4 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %150 = addi %147, %149 {handshake.bb = 4 : ui32, handshake.name = "addi13"} : <i10>
    %151 = shli %126#2, %141 {handshake.bb = 4 : ui32, handshake.name = "shli10"} : <i64>
    %152 = trunci %151 {handshake.bb = 4 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %153 = shli %126#3, %139 {handshake.bb = 4 : ui32, handshake.name = "shli11"} : <i64>
    %154 = trunci %153 {handshake.bb = 4 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %155 = addi %152, %154 {handshake.bb = 4 : ui32, handshake.name = "addi14"} : <i10>
    %156 = addi %150, %155 {handshake.bb = 4 : ui32, handshake.name = "addi15"} : <i10>
    %157 = buffer %156, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer44"} : <i10>
    %158 = addi %157, %131 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i10>
    %addressResult_23, %dataResult_24 = store[%158] %falseResult_10 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store2"} : <i10>, <i32>, <i10>, <i32>
    %159 = addi %132, %133 {handshake.bb = 4 : ui32, handshake.name = "addi5"} : <i6>
    %160:2 = fork [2] %159 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i6>
    %161 = trunci %160#0 {handshake.bb = 4 : ui32, handshake.name = "trunci13"} : <i6> to <i5>
    %162 = constant %136 {handshake.bb = 4 : ui32, handshake.name = "constant25", value = 30 : i6} : <>, <i6>
    %163 = cmpi ult, %160#1, %162 {handshake.bb = 4 : ui32, handshake.name = "cmpi1"} : <i6>
    %164 = buffer %163, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer46"} : <i1>
    %165:5 = fork [5] %164 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i1>
    %166 = buffer %161, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer45"} : <i5>
    %trueResult_25, %falseResult_26 = cond_br %165#0, %166 {handshake.bb = 4 : ui32, handshake.name = "cond_br11"} : <i1>, <i5>
    sink %falseResult_26 {handshake.name = "sink3"} : <i5>
    %trueResult_27, %falseResult_28 = cond_br %165#3, %121 {handshake.bb = 4 : ui32, handshake.name = "cond_br12"} : <i1>, <i5>
    %167 = buffer %falseResult_14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer39"} : <i5>
    %trueResult_29, %falseResult_30 = cond_br %165#1, %167 {handshake.bb = 4 : ui32, handshake.name = "cond_br13"} : <i1>, <i5>
    sink %falseResult_30 {handshake.name = "sink4"} : <i5>
    %trueResult_31, %falseResult_32 = cond_br %165#2, %123#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br14"} : <i1>, <i5>
    sink %falseResult_32 {handshake.name = "sink5"} : <i5>
    %trueResult_33, %falseResult_34 = cond_br %165#4, %134#1 {handshake.bb = 4 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %168 = extui %falseResult_28 {handshake.bb = 5 : ui32, handshake.name = "extui17"} : <i5> to <i6>
    %169 = constant %171 {handshake.bb = 5 : ui32, handshake.name = "constant26", value = 1 : i6} : <>, <i6>
    %170 = source {handshake.bb = 5 : ui32, handshake.name = "source12"} : <>
    %171 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %172 = addi %168, %169 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i6>
    %173 = buffer %172, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer47"} : <i6>
    %174:2 = fork [2] %173 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <i6>
    %175 = trunci %174#0 {handshake.bb = 5 : ui32, handshake.name = "trunci14"} : <i6> to <i5>
    %176 = constant %170 {handshake.bb = 5 : ui32, handshake.name = "constant27", value = 30 : i6} : <>, <i6>
    %177 = cmpi ult, %174#1, %176 {handshake.bb = 5 : ui32, handshake.name = "cmpi2"} : <i6>
    %178:2 = fork [2] %177 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_35, %falseResult_36 = cond_br %178#0, %175 {handshake.bb = 5 : ui32, handshake.name = "cond_br16"} : <i1>, <i5>
    sink %falseResult_36 {handshake.name = "sink7"} : <i5>
    %179 = buffer %178#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer48"} : <i1>
    %trueResult_37, %falseResult_38 = cond_br %179, %falseResult_34 {handshake.bb = 5 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %180:3 = fork [3] %falseResult_38 {handshake.bb = 6 : ui32, handshake.name = "fork27"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %memEnd_2, %memEnd_0, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

