module {
  handshake.func @matrix(%arg0: memref<900xi32>, %arg1: memref<900xi32>, %arg2: memref<900xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["inA", "inB", "outC", "inA_start", "inB_start", "outC_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [3 : ui32], "2" = [3 : ui32], "3" = [3 : ui32, 4 : ui32, 2 : ui32], "4" = [2 : ui32, 3 : ui32, 4 : ui32, 5 : ui32, 1 : ui32]}>, resNames = ["inA_end", "inB_end", "outC_end", "end"]} {
    %0:3 = fork [3] %arg6 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg2 : memref<900xi32>] %arg5 (%130, %addressResult_23, %dataResult_24) %184#2 {connectedBlocks = [4 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i32>) -> ()
    %outputs, %memEnd_0 = mem_controller[%arg1 : memref<900xi32>] %arg4 (%addressResult_7) %184#1 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i10>) -> !handshake.channel<i32>
    %outputs_1, %memEnd_2 = mem_controller[%arg0 : memref<900xi32>] %arg3 (%addressResult) %184#0 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i10>) -> !handshake.channel<i32>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui6"} : <i1> to <i5>
    %3 = mux %index [%2, %trueResult_35] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i5>, <i5>] to <i5>
    %4 = buffer %3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i5>
    %5:3 = fork [3] %4 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i5>
    %result, %index = control_merge [%0#2, %trueResult_37]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %6:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <>
    %7 = constant %6#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %8 = extui %7 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i1> to <i5>
    %9 = buffer %8, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i5>
    %10 = mux %16#3 [%9, %trueResult_25] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i5>, <i5>] to <i5>
    %11:2 = fork [2] %10 {handshake.bb = 2 : ui32, handshake.name = "fork3"} : <i5>
    %12 = mux %16#2 [%5#2, %trueResult_27] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i5>, <i5>] to <i5>
    %13 = mux %16#0 [%5#0, %trueResult_29] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %14 = mux %16#1 [%5#1, %trueResult_31] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i5>, <i5>] to <i5>
    %15 = buffer %6#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer47"} : <>
    %result_3, %index_4 = control_merge [%15, %trueResult_33]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %16:4 = fork [4] %index_4 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i1>
    %17:2 = fork [2] %result_3 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <>
    %18 = constant %17#0 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %19:2 = fork [2] %18 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i1>
    %20 = buffer %19#1, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i1>
    %21 = extui %20 {handshake.bb = 2 : ui32, handshake.name = "extui8"} : <i1> to <i32>
    %22 = extui %19#0 {handshake.bb = 3 : ui32, handshake.name = "extui9"} : <i1> to <i5>
    %23 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i5>
    %24 = buffer %13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i5>
    %25 = mux %60#5 [%22, %trueResult] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i5>, <i5>] to <i5>
    %26 = buffer %25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i5>
    %27 = buffer %26, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i5>
    %28:3 = fork [3] %27 {handshake.bb = 3 : ui32, handshake.name = "fork7"} : <i5>
    %29 = extui %28#0 {handshake.bb = 3 : ui32, handshake.name = "extui10"} : <i5> to <i10>
    %30 = extui %28#1 {handshake.bb = 3 : ui32, handshake.name = "extui11"} : <i5> to <i6>
    %31 = constant %62 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 1 : i6} : <>, <i6>
    %32 = buffer %60#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i1>
    %33 = buffer %32, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i1>
    %34 = buffer %33, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i1>
    %35 = buffer %trueResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %36 = buffer %35, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %37 = mux %34 [%21, %36] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %38 = buffer %60#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i1>
    %39 = buffer %trueResult_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i5>
    %40 = buffer %39, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i5>
    %41 = mux %38 [%23, %40] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i5>, <i5>] to <i5>
    %42 = buffer %60#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i1>
    %43 = buffer %trueResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i5>
    %44 = mux %42 [%24, %43] {handshake.bb = 3 : ui32, handshake.name = "mux8"} : <i1>, [<i5>, <i5>] to <i5>
    %45:2 = fork [2] %44 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i5>
    %46 = extui %45#1 {handshake.bb = 3 : ui32, handshake.name = "extui12"} : <i5> to <i64>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i64>
    %48:4 = fork [4] %47 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i64>
    %49 = buffer %60#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i1>
    %50 = buffer %trueResult_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i5>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i5>
    %52 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i5>
    %53 = mux %49 [%52, %51] {handshake.bb = 3 : ui32, handshake.name = "mux9"} : <i1>, [<i5>, <i5>] to <i5>
    %54 = mux %60#4 [%11#1, %trueResult_17] {handshake.bb = 3 : ui32, handshake.name = "mux10"} : <i1>, [<i5>, <i5>] to <i5>
    %55 = mux %60#3 [%11#0, %trueResult_19] {handshake.bb = 3 : ui32, handshake.name = "mux11"} : <i1>, [<i5>, <i5>] to <i5>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i5>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i5>
    %58:2 = fork [2] %57 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i5>
    %59 = extui %58#0 {handshake.bb = 3 : ui32, handshake.name = "extui13"} : <i5> to <i10>
    %result_5, %index_6 = control_merge [%17#1, %trueResult_21]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %60:7 = fork [7] %index_6 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i1>
    %61 = source {handshake.bb = 3 : ui32, handshake.name = "source0"} : <>
    %62 = source {handshake.bb = 3 : ui32, handshake.name = "source1"} : <>
    %63 = source {handshake.bb = 3 : ui32, handshake.name = "source2"} : <>
    %64 = constant %63 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = 4 : i64} : <>, <i64>
    %65:2 = fork [2] %64 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i64>
    %66 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %67 = constant %66 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 3 : i64} : <>, <i64>
    %68:2 = fork [2] %67 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i64>
    %69 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %70 = constant %69 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 2 : i64} : <>, <i64>
    %71:2 = fork [2] %70 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i64>
    %72 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %73 = constant %72 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 1 : i64} : <>, <i64>
    %74:2 = fork [2] %73 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i64>
    %75 = shli %48#0, %74#1 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i64>
    %76 = trunci %75 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %77 = shli %48#1, %71#1 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %78 = trunci %77 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %79 = addi %76, %78 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i10>
    %80 = shli %48#2, %68#1 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %81 = trunci %80 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %82 = shli %48#3, %65#1 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i64>
    %83 = trunci %82 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %84 = addi %81, %83 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i10>
    %85 = addi %79, %84 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i10>
    %86 = addi %85, %29 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%86] %outputs_1 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %87 = extui %28#2 {handshake.bb = 3 : ui32, handshake.name = "extui4"} : <i5> to <i64>
    %88:4 = fork [4] %87 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %89 = shli %88#3, %74#0 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i64>
    %90 = trunci %89 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %91 = shli %88#2, %71#0 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i64>
    %92 = trunci %91 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %93 = addi %90, %92 {handshake.bb = 3 : ui32, handshake.name = "addi10"} : <i10>
    %94 = shli %88#1, %68#0 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i64>
    %95 = trunci %94 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %96 = shli %88#0, %65#0 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i64>
    %97 = trunci %96 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %98 = addi %95, %97 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i10>
    %99 = addi %93, %98 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i10>
    %100 = addi %99, %59 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i10>
    %101 = buffer %100, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i10>
    %addressResult_7, %dataResult_8 = load[%101] %outputs {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i10>, <i32>, <i10>, <i32>
    %102 = muli %dataResult, %dataResult_8 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %103 = addi %37, %102 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %104 = addi %30, %31 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i6>
    %105:2 = fork [2] %104 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i6>
    %106 = trunci %105#0 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i6> to <i5>
    %107 = constant %61 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 30 : i6} : <>, <i6>
    %108 = cmpi ult, %105#1, %107 {handshake.bb = 3 : ui32, handshake.name = "cmpi0"} : <i6>
    %109:8 = fork [8] %108 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i1>
    %trueResult, %falseResult = cond_br %109#0, %106 {handshake.bb = 3 : ui32, handshake.name = "cond_br3"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %110 = buffer %109#6, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i1>
    %trueResult_9, %falseResult_10 = cond_br %110, %103 {handshake.bb = 3 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %trueResult_11, %falseResult_12 = cond_br %109#3, %41 {handshake.bb = 3 : ui32, handshake.name = "cond_br5"} : <i1>, <i5>
    %111 = buffer %45#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i5>
    %trueResult_13, %falseResult_14 = cond_br %109#1, %111 {handshake.bb = 3 : ui32, handshake.name = "cond_br6"} : <i1>, <i5>
    %trueResult_15, %falseResult_16 = cond_br %109#2, %53 {handshake.bb = 3 : ui32, handshake.name = "cond_br7"} : <i1>, <i5>
    %112 = buffer %54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i5>
    %113 = buffer %112, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i5>
    %trueResult_17, %falseResult_18 = cond_br %109#5, %113 {handshake.bb = 3 : ui32, handshake.name = "cond_br8"} : <i1>, <i5>
    %trueResult_19, %falseResult_20 = cond_br %109#4, %58#1 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i5>
    sink %falseResult_20 {handshake.name = "sink1"} : <i5>
    %114 = buffer %result_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <>
    %115 = buffer %114, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <>
    %trueResult_21, %falseResult_22 = cond_br %109#7, %115 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %116 = buffer %falseResult_12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer30"} : <i5>
    %117 = buffer %116, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer31"} : <i5>
    %118 = buffer %falseResult_16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer32"} : <i5>
    %119 = buffer %118, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer33"} : <i5>
    %120:2 = fork [2] %119 {handshake.bb = 4 : ui32, handshake.name = "fork19"} : <i5>
    %121 = extui %120#1 {handshake.bb = 4 : ui32, handshake.name = "extui14"} : <i5> to <i64>
    %122:4 = fork [4] %121 {handshake.bb = 4 : ui32, handshake.name = "fork20"} : <i64>
    %123:2 = fork [2] %falseResult_18 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i5>
    %124 = extui %123#0 {handshake.bb = 4 : ui32, handshake.name = "extui15"} : <i5> to <i10>
    %125 = extui %123#1 {handshake.bb = 4 : ui32, handshake.name = "extui16"} : <i5> to <i6>
    %126 = constant %132 {handshake.bb = 4 : ui32, handshake.name = "constant24", value = 1 : i6} : <>, <i6>
    %127 = buffer %falseResult_22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer34"} : <>
    %128 = buffer %127, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer35"} : <>
    %129:2 = fork [2] %128 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <>
    %130 = constant %129#0 {handshake.bb = 4 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %131 = source {handshake.bb = 4 : ui32, handshake.name = "source6"} : <>
    %132 = source {handshake.bb = 4 : ui32, handshake.name = "source7"} : <>
    %133 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %134 = constant %133 {handshake.bb = 4 : ui32, handshake.name = "constant18", value = 4 : i64} : <>, <i64>
    %135 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %136 = constant %135 {handshake.bb = 4 : ui32, handshake.name = "constant19", value = 3 : i64} : <>, <i64>
    %137 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %138 = constant %137 {handshake.bb = 4 : ui32, handshake.name = "constant20", value = 2 : i64} : <>, <i64>
    %139 = source {handshake.bb = 4 : ui32, handshake.name = "source11"} : <>
    %140 = constant %139 {handshake.bb = 4 : ui32, handshake.name = "constant21", value = 1 : i64} : <>, <i64>
    %141 = shli %122#0, %140 {handshake.bb = 4 : ui32, handshake.name = "shli8"} : <i64>
    %142 = trunci %141 {handshake.bb = 4 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %143 = shli %122#1, %138 {handshake.bb = 4 : ui32, handshake.name = "shli9"} : <i64>
    %144 = trunci %143 {handshake.bb = 4 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %145 = addi %142, %144 {handshake.bb = 4 : ui32, handshake.name = "addi13"} : <i10>
    %146 = shli %122#2, %136 {handshake.bb = 4 : ui32, handshake.name = "shli10"} : <i64>
    %147 = trunci %146 {handshake.bb = 4 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %148 = shli %122#3, %134 {handshake.bb = 4 : ui32, handshake.name = "shli11"} : <i64>
    %149 = trunci %148 {handshake.bb = 4 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %150 = addi %147, %149 {handshake.bb = 4 : ui32, handshake.name = "addi14"} : <i10>
    %151 = addi %145, %150 {handshake.bb = 4 : ui32, handshake.name = "addi15"} : <i10>
    %152 = buffer %124, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer38"} : <i10>
    %153 = addi %151, %152 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i10>
    %154 = buffer %153, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer39"} : <i10>
    %155 = buffer %154, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer40"} : <i10>
    %156 = buffer %155, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer41"} : <i10>
    %addressResult_23, %dataResult_24 = store[%156] %falseResult_10 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store2"} : <i10>, <i32>, <i10>, <i32>
    %157 = addi %125, %126 {handshake.bb = 4 : ui32, handshake.name = "addi5"} : <i6>
    %158 = buffer %157, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer42"} : <i6>
    %159 = buffer %158, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer43"} : <i6>
    %160:2 = fork [2] %159 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i6>
    %161 = trunci %160#0 {handshake.bb = 4 : ui32, handshake.name = "trunci13"} : <i6> to <i5>
    %162 = constant %131 {handshake.bb = 4 : ui32, handshake.name = "constant25", value = 30 : i6} : <>, <i6>
    %163 = buffer %160#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer44"} : <i6>
    %164 = cmpi ult, %163, %162 {handshake.bb = 4 : ui32, handshake.name = "cmpi1"} : <i6>
    %165:5 = fork [5] %164 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i1>
    %trueResult_25, %falseResult_26 = cond_br %165#0, %161 {handshake.bb = 4 : ui32, handshake.name = "cond_br11"} : <i1>, <i5>
    sink %falseResult_26 {handshake.name = "sink3"} : <i5>
    %trueResult_27, %falseResult_28 = cond_br %165#3, %117 {handshake.bb = 4 : ui32, handshake.name = "cond_br12"} : <i1>, <i5>
    %166 = buffer %falseResult_14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer36"} : <i5>
    %167 = buffer %166, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer37"} : <i5>
    %trueResult_29, %falseResult_30 = cond_br %165#1, %167 {handshake.bb = 4 : ui32, handshake.name = "cond_br13"} : <i1>, <i5>
    sink %falseResult_30 {handshake.name = "sink4"} : <i5>
    %trueResult_31, %falseResult_32 = cond_br %165#2, %120#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br14"} : <i1>, <i5>
    sink %falseResult_32 {handshake.name = "sink5"} : <i5>
    %168 = buffer %165#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer45"} : <i1>
    %trueResult_33, %falseResult_34 = cond_br %168, %129#1 {handshake.bb = 4 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %169 = extui %falseResult_28 {handshake.bb = 5 : ui32, handshake.name = "extui17"} : <i5> to <i6>
    %170 = constant %172 {handshake.bb = 5 : ui32, handshake.name = "constant26", value = 1 : i6} : <>, <i6>
    %171 = source {handshake.bb = 5 : ui32, handshake.name = "source12"} : <>
    %172 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %173 = buffer %169, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer48"} : <i6>
    %174 = addi %173, %170 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i6>
    %175 = buffer %174, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer51"} : <i6>
    %176 = buffer %175, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer52"} : <i6>
    %177:2 = fork [2] %176 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <i6>
    %178 = trunci %177#0 {handshake.bb = 5 : ui32, handshake.name = "trunci14"} : <i6> to <i5>
    %179 = constant %171 {handshake.bb = 5 : ui32, handshake.name = "constant27", value = 30 : i6} : <>, <i6>
    %180 = cmpi ult, %177#1, %179 {handshake.bb = 5 : ui32, handshake.name = "cmpi2"} : <i6>
    %181:2 = fork [2] %180 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_35, %falseResult_36 = cond_br %181#0, %178 {handshake.bb = 5 : ui32, handshake.name = "cond_br16"} : <i1>, <i5>
    sink %falseResult_36 {handshake.name = "sink7"} : <i5>
    %182 = buffer %falseResult_34, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer49"} : <>
    %183 = buffer %182, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer50"} : <>
    %trueResult_37, %falseResult_38 = cond_br %181#1, %183 {handshake.bb = 5 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %184:3 = fork [3] %falseResult_38 {handshake.bb = 6 : ui32, handshake.name = "fork27"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %memEnd_2, %memEnd_0, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

