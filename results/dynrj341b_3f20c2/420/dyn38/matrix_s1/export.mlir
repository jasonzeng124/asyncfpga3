module {
  handshake.func @matrix(%arg0: memref<900xi32>, %arg1: memref<900xi32>, %arg2: memref<900xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["inA", "inB", "outC", "inA_start", "inB_start", "outC_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.000000e+00 : f64, "1" = 1.000000e+00 : f64, "2" = 1.000000e+00 : f64, "3" = 1.000000e+00 : f64, "4" = 1.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [3 : ui32], "2" = [3 : ui32], "3" = [3 : ui32, 4 : ui32, 2 : ui32], "4" = [2 : ui32, 3 : ui32, 4 : ui32, 5 : ui32, 1 : ui32]}>, resNames = ["inA_end", "inB_end", "outC_end", "end"]} {
    %0:3 = fork [3] %arg6 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg2 : memref<900xi32>] %arg5 (%115, %addressResult_23, %dataResult_24) %155#2 {connectedBlocks = [4 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i32>) -> ()
    %outputs, %memEnd_0 = mem_controller[%arg1 : memref<900xi32>] %arg4 (%addressResult_7) %155#1 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i10>) -> !handshake.channel<i32>
    %outputs_1, %memEnd_2 = mem_controller[%arg0 : memref<900xi32>] %arg3 (%addressResult) %155#0 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i10>) -> !handshake.channel<i32>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui6"} : <i1> to <i5>
    %3 = mux %index [%2, %trueResult_35] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i5>, <i5>] to <i5>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i5>
    %5:3 = fork [3] %4 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i5>
    %result, %index = control_merge [%0#2, %trueResult_37]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %6:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <>
    %7 = constant %6#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %8 = extui %7 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i1> to <i5>
    %9 = mux %15#3 [%8, %trueResult_25] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i5>, <i5>] to <i5>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <i5>
    %11:2 = fork [2] %10 {handshake.bb = 2 : ui32, handshake.name = "fork3"} : <i5>
    %12 = mux %15#2 [%5#2, %trueResult_27] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i5>, <i5>] to <i5>
    %13 = mux %15#0 [%5#0, %trueResult_29] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %14 = mux %15#1 [%5#1, %trueResult_31] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i5>, <i5>] to <i5>
    %result_3, %index_4 = control_merge [%6#1, %trueResult_33]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %15:4 = fork [4] %index_4 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i1>
    %16:2 = fork [2] %result_3 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <>
    %17 = constant %16#0 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %18:2 = fork [2] %17 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i1>
    %19 = extui %18#1 {handshake.bb = 2 : ui32, handshake.name = "extui8"} : <i1> to <i32>
    %20 = extui %18#0 {handshake.bb = 3 : ui32, handshake.name = "extui9"} : <i1> to <i5>
    %21 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i5>
    %22 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i5>
    %23 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i5>
    %24 = mux %47#5 [%20, %trueResult] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i5>, <i5>] to <i5>
    %25 = buffer %24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i5>
    %26 = buffer %25, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i5>
    %27:3 = fork [3] %26 {handshake.bb = 3 : ui32, handshake.name = "fork7"} : <i5>
    %28 = extui %27#0 {handshake.bb = 3 : ui32, handshake.name = "extui10"} : <i5> to <i10>
    %29 = extui %27#1 {handshake.bb = 3 : ui32, handshake.name = "extui11"} : <i5> to <i6>
    %30 = constant %49 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 1 : i6} : <>, <i6>
    %31 = buffer %47#6, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i1>
    %32 = mux %31 [%19, %trueResult_9] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %33 = mux %47#2 [%21, %trueResult_11] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i5>, <i5>] to <i5>
    %34 = mux %47#0 [%22, %trueResult_13] {handshake.bb = 3 : ui32, handshake.name = "mux8"} : <i1>, [<i5>, <i5>] to <i5>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i5>
    %36 = buffer %35, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i5>
    %37:2 = fork [2] %36 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i5>
    %38 = extui %37#1 {handshake.bb = 3 : ui32, handshake.name = "extui12"} : <i5> to <i64>
    %39:4 = fork [4] %38 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i64>
    %40 = mux %47#1 [%23, %trueResult_15] {handshake.bb = 3 : ui32, handshake.name = "mux9"} : <i1>, [<i5>, <i5>] to <i5>
    %41 = mux %47#4 [%11#1, %trueResult_17] {handshake.bb = 3 : ui32, handshake.name = "mux10"} : <i1>, [<i5>, <i5>] to <i5>
    %42 = mux %47#3 [%11#0, %trueResult_19] {handshake.bb = 3 : ui32, handshake.name = "mux11"} : <i1>, [<i5>, <i5>] to <i5>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i5>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i5>
    %45:2 = fork [2] %44 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i5>
    %46 = extui %45#0 {handshake.bb = 3 : ui32, handshake.name = "extui13"} : <i5> to <i10>
    %result_5, %index_6 = control_merge [%16#1, %trueResult_21]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %47:7 = fork [7] %index_6 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i1>
    %48 = source {handshake.bb = 3 : ui32, handshake.name = "source0"} : <>
    %49 = source {handshake.bb = 3 : ui32, handshake.name = "source1"} : <>
    %50 = source {handshake.bb = 3 : ui32, handshake.name = "source2"} : <>
    %51 = constant %50 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = 4 : i64} : <>, <i64>
    %52:2 = fork [2] %51 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i64>
    %53 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %54 = constant %53 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 3 : i64} : <>, <i64>
    %55:2 = fork [2] %54 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i64>
    %56 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %57 = constant %56 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 2 : i64} : <>, <i64>
    %58:2 = fork [2] %57 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i64>
    %59 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %60 = constant %59 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 1 : i64} : <>, <i64>
    %61:2 = fork [2] %60 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i64>
    %62 = shli %39#0, %61#1 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i64>
    %63 = trunci %62 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %64 = shli %39#1, %58#1 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %65 = trunci %64 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %66 = addi %63, %65 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i10>
    %67 = shli %39#2, %55#1 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %68 = trunci %67 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %69 = shli %39#3, %52#1 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i64>
    %70 = trunci %69 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %71 = addi %68, %70 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i10>
    %72 = addi %66, %71 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i10>
    %73 = addi %72, %28 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%73] %outputs_1 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %74 = extui %27#2 {handshake.bb = 3 : ui32, handshake.name = "extui4"} : <i5> to <i64>
    %75:4 = fork [4] %74 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %76 = shli %75#3, %61#0 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i64>
    %77 = trunci %76 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %78 = shli %75#2, %58#0 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i64>
    %79 = trunci %78 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %80 = addi %77, %79 {handshake.bb = 3 : ui32, handshake.name = "addi10"} : <i10>
    %81 = shli %75#1, %55#0 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i64>
    %82 = trunci %81 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %83 = shli %75#0, %52#0 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i64>
    %84 = trunci %83 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %85 = addi %82, %84 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i10>
    %86 = addi %80, %85 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i10>
    %87 = addi %86, %46 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i10>
    %addressResult_7, %dataResult_8 = load[%87] %outputs {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i10>, <i32>, <i10>, <i32>
    %88 = muli %dataResult, %dataResult_8 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %89 = buffer %32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %90 = buffer %89, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %91 = buffer %90, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %92 = addi %91, %88 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %93 = addi %29, %30 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i6>
    %94:2 = fork [2] %93 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i6>
    %95 = trunci %94#0 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i6> to <i5>
    %96 = constant %48 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 30 : i6} : <>, <i6>
    %97 = cmpi ult, %94#1, %96 {handshake.bb = 3 : ui32, handshake.name = "cmpi0"} : <i6>
    %98:8 = fork [8] %97 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i1>
    %trueResult, %falseResult = cond_br %98#0, %95 {handshake.bb = 3 : ui32, handshake.name = "cond_br3"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %99 = buffer %98#6, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i1>
    %trueResult_9, %falseResult_10 = cond_br %99, %92 {handshake.bb = 3 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %100 = buffer %33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i5>
    %101 = buffer %100, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i5>
    %trueResult_11, %falseResult_12 = cond_br %98#3, %101 {handshake.bb = 3 : ui32, handshake.name = "cond_br5"} : <i1>, <i5>
    %trueResult_13, %falseResult_14 = cond_br %98#1, %37#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br6"} : <i1>, <i5>
    %102 = buffer %40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i5>
    %103 = buffer %102, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i5>
    %trueResult_15, %falseResult_16 = cond_br %98#2, %103 {handshake.bb = 3 : ui32, handshake.name = "cond_br7"} : <i1>, <i5>
    %104 = buffer %41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i5>
    %105 = buffer %104, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i5>
    %trueResult_17, %falseResult_18 = cond_br %98#5, %105 {handshake.bb = 3 : ui32, handshake.name = "cond_br8"} : <i1>, <i5>
    %trueResult_19, %falseResult_20 = cond_br %98#4, %45#1 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i5>
    sink %falseResult_20 {handshake.name = "sink1"} : <i5>
    %106 = buffer %result_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <>
    %trueResult_21, %falseResult_22 = cond_br %98#7, %106 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %107:2 = fork [2] %falseResult_16 {handshake.bb = 4 : ui32, handshake.name = "fork19"} : <i5>
    %108 = extui %107#1 {handshake.bb = 4 : ui32, handshake.name = "extui14"} : <i5> to <i64>
    %109:4 = fork [4] %108 {handshake.bb = 4 : ui32, handshake.name = "fork20"} : <i64>
    %110:2 = fork [2] %falseResult_18 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i5>
    %111 = extui %110#0 {handshake.bb = 4 : ui32, handshake.name = "extui15"} : <i5> to <i10>
    %112 = extui %110#1 {handshake.bb = 4 : ui32, handshake.name = "extui16"} : <i5> to <i6>
    %113 = constant %117 {handshake.bb = 4 : ui32, handshake.name = "constant24", value = 1 : i6} : <>, <i6>
    %114:2 = fork [2] %falseResult_22 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <>
    %115 = constant %114#0 {handshake.bb = 4 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %116 = source {handshake.bb = 4 : ui32, handshake.name = "source6"} : <>
    %117 = source {handshake.bb = 4 : ui32, handshake.name = "source7"} : <>
    %118 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %119 = constant %118 {handshake.bb = 4 : ui32, handshake.name = "constant18", value = 4 : i64} : <>, <i64>
    %120 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %121 = constant %120 {handshake.bb = 4 : ui32, handshake.name = "constant19", value = 3 : i64} : <>, <i64>
    %122 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %123 = constant %122 {handshake.bb = 4 : ui32, handshake.name = "constant20", value = 2 : i64} : <>, <i64>
    %124 = source {handshake.bb = 4 : ui32, handshake.name = "source11"} : <>
    %125 = constant %124 {handshake.bb = 4 : ui32, handshake.name = "constant21", value = 1 : i64} : <>, <i64>
    %126 = shli %109#0, %125 {handshake.bb = 4 : ui32, handshake.name = "shli8"} : <i64>
    %127 = trunci %126 {handshake.bb = 4 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %128 = shli %109#1, %123 {handshake.bb = 4 : ui32, handshake.name = "shli9"} : <i64>
    %129 = trunci %128 {handshake.bb = 4 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %130 = addi %127, %129 {handshake.bb = 4 : ui32, handshake.name = "addi13"} : <i10>
    %131 = shli %109#2, %121 {handshake.bb = 4 : ui32, handshake.name = "shli10"} : <i64>
    %132 = trunci %131 {handshake.bb = 4 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %133 = shli %109#3, %119 {handshake.bb = 4 : ui32, handshake.name = "shli11"} : <i64>
    %134 = trunci %133 {handshake.bb = 4 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %135 = addi %132, %134 {handshake.bb = 4 : ui32, handshake.name = "addi14"} : <i10>
    %136 = addi %130, %135 {handshake.bb = 4 : ui32, handshake.name = "addi15"} : <i10>
    %137 = addi %136, %111 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i10>
    %138 = buffer %137, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer23"} : <i10>
    %addressResult_23, %dataResult_24 = store[%138] %falseResult_10 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store2"} : <i10>, <i32>, <i10>, <i32>
    %139 = addi %112, %113 {handshake.bb = 4 : ui32, handshake.name = "addi5"} : <i6>
    %140:2 = fork [2] %139 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i6>
    %141 = trunci %140#0 {handshake.bb = 4 : ui32, handshake.name = "trunci13"} : <i6> to <i5>
    %142 = constant %116 {handshake.bb = 4 : ui32, handshake.name = "constant25", value = 30 : i6} : <>, <i6>
    %143 = cmpi ult, %140#1, %142 {handshake.bb = 4 : ui32, handshake.name = "cmpi1"} : <i6>
    %144:5 = fork [5] %143 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i1>
    %trueResult_25, %falseResult_26 = cond_br %144#0, %141 {handshake.bb = 4 : ui32, handshake.name = "cond_br11"} : <i1>, <i5>
    sink %falseResult_26 {handshake.name = "sink3"} : <i5>
    %trueResult_27, %falseResult_28 = cond_br %144#3, %falseResult_12 {handshake.bb = 4 : ui32, handshake.name = "cond_br12"} : <i1>, <i5>
    %trueResult_29, %falseResult_30 = cond_br %144#1, %falseResult_14 {handshake.bb = 4 : ui32, handshake.name = "cond_br13"} : <i1>, <i5>
    sink %falseResult_30 {handshake.name = "sink4"} : <i5>
    %trueResult_31, %falseResult_32 = cond_br %144#2, %107#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br14"} : <i1>, <i5>
    sink %falseResult_32 {handshake.name = "sink5"} : <i5>
    %trueResult_33, %falseResult_34 = cond_br %144#4, %114#1 {handshake.bb = 4 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %145 = extui %falseResult_28 {handshake.bb = 5 : ui32, handshake.name = "extui17"} : <i5> to <i6>
    %146 = constant %148 {handshake.bb = 5 : ui32, handshake.name = "constant26", value = 1 : i6} : <>, <i6>
    %147 = source {handshake.bb = 5 : ui32, handshake.name = "source12"} : <>
    %148 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %149 = addi %145, %146 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i6>
    %150:2 = fork [2] %149 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <i6>
    %151 = trunci %150#0 {handshake.bb = 5 : ui32, handshake.name = "trunci14"} : <i6> to <i5>
    %152 = constant %147 {handshake.bb = 5 : ui32, handshake.name = "constant27", value = 30 : i6} : <>, <i6>
    %153 = cmpi ult, %150#1, %152 {handshake.bb = 5 : ui32, handshake.name = "cmpi2"} : <i6>
    %154:2 = fork [2] %153 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_35, %falseResult_36 = cond_br %154#0, %151 {handshake.bb = 5 : ui32, handshake.name = "cond_br16"} : <i1>, <i5>
    sink %falseResult_36 {handshake.name = "sink7"} : <i5>
    %trueResult_37, %falseResult_38 = cond_br %154#1, %falseResult_34 {handshake.bb = 5 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %155:3 = fork [3] %falseResult_38 {handshake.bb = 6 : ui32, handshake.name = "fork27"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %memEnd_2, %memEnd_0, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

