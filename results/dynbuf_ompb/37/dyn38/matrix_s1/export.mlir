module {
  handshake.func @matrix(%arg0: memref<900xi32>, %arg1: memref<900xi32>, %arg2: memref<900xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["inA", "inB", "outC", "inA_start", "inB_start", "outC_start", "start"], resNames = ["inA_end", "inB_end", "outC_end", "end"]} {
    %0:3 = fork [3] %arg6 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg2 : memref<900xi32>] %arg5 (%128, %addressResult_23, %dataResult_24) %179#2 {connectedBlocks = [4 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i32>) -> ()
    %outputs, %memEnd_0 = mem_controller[%arg1 : memref<900xi32>] %arg4 (%addressResult_7) %179#1 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i10>) -> !handshake.channel<i32>
    %outputs_1, %memEnd_2 = mem_controller[%arg0 : memref<900xi32>] %arg3 (%addressResult) %179#0 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i10>) -> !handshake.channel<i32>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui6"} : <i1> to <i5>
    %3 = mux %index [%2, %trueResult_35] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i5>, <i5>] to <i5>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i5>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i5>
    %6:3 = fork [3] %5 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i5>
    %result, %index = control_merge [%0#2, %trueResult_37]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %7 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <>
    %8 = buffer %7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <>
    %9:2 = fork [2] %8 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <>
    %10 = constant %9#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %11 = extui %10 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i1> to <i5>
    %12 = mux %19#3 [%11, %trueResult_25] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i5>, <i5>] to <i5>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i5>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i5>
    %15:2 = fork [2] %14 {handshake.bb = 2 : ui32, handshake.name = "fork3"} : <i5>
    %16 = mux %19#2 [%6#2, %trueResult_27] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i5>, <i5>] to <i5>
    %17 = mux %19#0 [%6#0, %trueResult_29] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %18 = mux %19#1 [%6#1, %trueResult_31] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i5>, <i5>] to <i5>
    %result_3, %index_4 = control_merge [%9#1, %trueResult_33]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %19:4 = fork [4] %index_4 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i1>
    %20 = buffer %result_3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <>
    %22:2 = fork [2] %21 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <>
    %23 = constant %22#0 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %24:2 = fork [2] %23 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i1>
    %25 = extui %24#1 {handshake.bb = 2 : ui32, handshake.name = "extui8"} : <i1> to <i32>
    %26 = extui %24#0 {handshake.bb = 3 : ui32, handshake.name = "extui9"} : <i1> to <i5>
    %27 = buffer %16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i5>
    %28 = buffer %27, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i5>
    %29 = buffer %17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i5>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i5>
    %31 = buffer %18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i5>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i5>
    %33 = mux %55#5 [%26, %trueResult] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i5>, <i5>] to <i5>
    %34 = buffer %33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i5>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i5>
    %36:3 = fork [3] %35 {handshake.bb = 3 : ui32, handshake.name = "fork7"} : <i5>
    %37 = extui %36#0 {handshake.bb = 3 : ui32, handshake.name = "extui10"} : <i5> to <i10>
    %38 = extui %36#1 {handshake.bb = 3 : ui32, handshake.name = "extui11"} : <i5> to <i6>
    %39 = constant %57 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 1 : i6} : <>, <i6>
    %40 = mux %55#6 [%25, %trueResult_9] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %41 = mux %55#2 [%28, %trueResult_11] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i5>, <i5>] to <i5>
    %42 = mux %55#0 [%30, %trueResult_13] {handshake.bb = 3 : ui32, handshake.name = "mux8"} : <i1>, [<i5>, <i5>] to <i5>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i5>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i5>
    %45:2 = fork [2] %44 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i5>
    %46 = extui %45#1 {handshake.bb = 3 : ui32, handshake.name = "extui12"} : <i5> to <i64>
    %47:4 = fork [4] %46 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i64>
    %48 = mux %55#1 [%32, %trueResult_15] {handshake.bb = 3 : ui32, handshake.name = "mux9"} : <i1>, [<i5>, <i5>] to <i5>
    %49 = mux %55#4 [%15#1, %trueResult_17] {handshake.bb = 3 : ui32, handshake.name = "mux10"} : <i1>, [<i5>, <i5>] to <i5>
    %50 = mux %55#3 [%15#0, %trueResult_19] {handshake.bb = 3 : ui32, handshake.name = "mux11"} : <i1>, [<i5>, <i5>] to <i5>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i5>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i5>
    %53:2 = fork [2] %52 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i5>
    %54 = extui %53#0 {handshake.bb = 3 : ui32, handshake.name = "extui13"} : <i5> to <i10>
    %result_5, %index_6 = control_merge [%22#1, %trueResult_21]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %55:7 = fork [7] %index_6 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i1>
    %56 = source {handshake.bb = 3 : ui32, handshake.name = "source0"} : <>
    %57 = source {handshake.bb = 3 : ui32, handshake.name = "source1"} : <>
    %58 = source {handshake.bb = 3 : ui32, handshake.name = "source2"} : <>
    %59 = constant %58 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = 4 : i64} : <>, <i64>
    %60:2 = fork [2] %59 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i64>
    %61 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %62 = constant %61 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 3 : i64} : <>, <i64>
    %63:2 = fork [2] %62 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i64>
    %64 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %65 = constant %64 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 2 : i64} : <>, <i64>
    %66:2 = fork [2] %65 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i64>
    %67 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %68 = constant %67 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 1 : i64} : <>, <i64>
    %69:2 = fork [2] %68 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i64>
    %70 = shli %47#0, %69#1 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i64>
    %71 = trunci %70 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %72 = shli %47#1, %66#1 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %73 = trunci %72 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %74 = addi %71, %73 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i10>
    %75 = shli %47#2, %63#1 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %76 = trunci %75 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %77 = shli %47#3, %60#1 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i64>
    %78 = trunci %77 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %79 = addi %76, %78 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i10>
    %80 = addi %74, %79 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i10>
    %81 = addi %80, %37 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%81] %outputs_1 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %82 = extui %36#2 {handshake.bb = 3 : ui32, handshake.name = "extui4"} : <i5> to <i64>
    %83:4 = fork [4] %82 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %84 = shli %83#3, %69#0 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i64>
    %85 = trunci %84 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %86 = shli %83#2, %66#0 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i64>
    %87 = trunci %86 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %88 = addi %85, %87 {handshake.bb = 3 : ui32, handshake.name = "addi10"} : <i10>
    %89 = shli %83#1, %63#0 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i64>
    %90 = trunci %89 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %91 = shli %83#0, %60#0 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i64>
    %92 = trunci %91 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %93 = addi %90, %92 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i10>
    %94 = addi %88, %93 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i10>
    %95 = addi %94, %54 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i10>
    %addressResult_7, %dataResult_8 = load[%95] %outputs {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i10>, <i32>, <i10>, <i32>
    %96 = muli %dataResult, %dataResult_8 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %97 = buffer %40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %98 = buffer %97, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %99 = addi %98, %96 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %100 = addi %38, %39 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i6>
    %101:2 = fork [2] %100 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i6>
    %102 = trunci %101#0 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i6> to <i5>
    %103 = constant %56 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 30 : i6} : <>, <i6>
    %104 = cmpi ult, %101#1, %103 {handshake.bb = 3 : ui32, handshake.name = "cmpi0"} : <i6>
    %105:8 = fork [8] %104 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i1>
    %trueResult, %falseResult = cond_br %105#0, %102 {handshake.bb = 3 : ui32, handshake.name = "cond_br3"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %trueResult_9, %falseResult_10 = cond_br %105#6, %99 {handshake.bb = 3 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %106 = buffer %41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i5>
    %107 = buffer %106, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i5>
    %trueResult_11, %falseResult_12 = cond_br %105#3, %107 {handshake.bb = 3 : ui32, handshake.name = "cond_br5"} : <i1>, <i5>
    %trueResult_13, %falseResult_14 = cond_br %105#1, %45#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br6"} : <i1>, <i5>
    %108 = buffer %48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i5>
    %109 = buffer %108, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i5>
    %trueResult_15, %falseResult_16 = cond_br %105#2, %109 {handshake.bb = 3 : ui32, handshake.name = "cond_br7"} : <i1>, <i5>
    %110 = buffer %49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i5>
    %111 = buffer %110, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i5>
    %trueResult_17, %falseResult_18 = cond_br %105#5, %111 {handshake.bb = 3 : ui32, handshake.name = "cond_br8"} : <i1>, <i5>
    %trueResult_19, %falseResult_20 = cond_br %105#4, %53#1 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i5>
    sink %falseResult_20 {handshake.name = "sink1"} : <i5>
    %112 = buffer %result_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <>
    %113 = buffer %112, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <>
    %trueResult_21, %falseResult_22 = cond_br %105#7, %113 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %114 = buffer %falseResult_16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer36"} : <i5>
    %115 = buffer %114, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer37"} : <i5>
    %116:2 = fork [2] %115 {handshake.bb = 4 : ui32, handshake.name = "fork19"} : <i5>
    %117 = extui %116#1 {handshake.bb = 4 : ui32, handshake.name = "extui14"} : <i5> to <i64>
    %118:4 = fork [4] %117 {handshake.bb = 4 : ui32, handshake.name = "fork20"} : <i64>
    %119 = buffer %falseResult_18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer38"} : <i5>
    %120 = buffer %119, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer39"} : <i5>
    %121:2 = fork [2] %120 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i5>
    %122 = extui %121#0 {handshake.bb = 4 : ui32, handshake.name = "extui15"} : <i5> to <i10>
    %123 = extui %121#1 {handshake.bb = 4 : ui32, handshake.name = "extui16"} : <i5> to <i6>
    %124 = constant %130 {handshake.bb = 4 : ui32, handshake.name = "constant24", value = 1 : i6} : <>, <i6>
    %125 = buffer %falseResult_22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer40"} : <>
    %126 = buffer %125, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer41"} : <>
    %127:2 = fork [2] %126 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <>
    %128 = constant %127#0 {handshake.bb = 4 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %129 = source {handshake.bb = 4 : ui32, handshake.name = "source6"} : <>
    %130 = source {handshake.bb = 4 : ui32, handshake.name = "source7"} : <>
    %131 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %132 = constant %131 {handshake.bb = 4 : ui32, handshake.name = "constant18", value = 4 : i64} : <>, <i64>
    %133 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %134 = constant %133 {handshake.bb = 4 : ui32, handshake.name = "constant19", value = 3 : i64} : <>, <i64>
    %135 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %136 = constant %135 {handshake.bb = 4 : ui32, handshake.name = "constant20", value = 2 : i64} : <>, <i64>
    %137 = source {handshake.bb = 4 : ui32, handshake.name = "source11"} : <>
    %138 = constant %137 {handshake.bb = 4 : ui32, handshake.name = "constant21", value = 1 : i64} : <>, <i64>
    %139 = shli %118#0, %138 {handshake.bb = 4 : ui32, handshake.name = "shli8"} : <i64>
    %140 = trunci %139 {handshake.bb = 4 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %141 = shli %118#1, %136 {handshake.bb = 4 : ui32, handshake.name = "shli9"} : <i64>
    %142 = trunci %141 {handshake.bb = 4 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %143 = addi %140, %142 {handshake.bb = 4 : ui32, handshake.name = "addi13"} : <i10>
    %144 = shli %118#2, %134 {handshake.bb = 4 : ui32, handshake.name = "shli10"} : <i64>
    %145 = trunci %144 {handshake.bb = 4 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %146 = shli %118#3, %132 {handshake.bb = 4 : ui32, handshake.name = "shli11"} : <i64>
    %147 = trunci %146 {handshake.bb = 4 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %148 = addi %145, %147 {handshake.bb = 4 : ui32, handshake.name = "addi14"} : <i10>
    %149 = addi %143, %148 {handshake.bb = 4 : ui32, handshake.name = "addi15"} : <i10>
    %150 = addi %149, %122 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i10>
    %151 = buffer %falseResult_10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer30"} : <i32>
    %152 = buffer %151, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer31"} : <i32>
    %addressResult_23, %dataResult_24 = store[%150] %152 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store2"} : <i10>, <i32>, <i10>, <i32>
    %153 = addi %123, %124 {handshake.bb = 4 : ui32, handshake.name = "addi5"} : <i6>
    %154:2 = fork [2] %153 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i6>
    %155 = trunci %154#0 {handshake.bb = 4 : ui32, handshake.name = "trunci13"} : <i6> to <i5>
    %156 = constant %129 {handshake.bb = 4 : ui32, handshake.name = "constant25", value = 30 : i6} : <>, <i6>
    %157 = cmpi ult, %154#1, %156 {handshake.bb = 4 : ui32, handshake.name = "cmpi1"} : <i6>
    %158:5 = fork [5] %157 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i1>
    %trueResult_25, %falseResult_26 = cond_br %158#0, %155 {handshake.bb = 4 : ui32, handshake.name = "cond_br11"} : <i1>, <i5>
    sink %falseResult_26 {handshake.name = "sink3"} : <i5>
    %159 = buffer %falseResult_12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer32"} : <i5>
    %160 = buffer %159, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer33"} : <i5>
    %trueResult_27, %falseResult_28 = cond_br %158#3, %160 {handshake.bb = 4 : ui32, handshake.name = "cond_br12"} : <i1>, <i5>
    %161 = buffer %falseResult_14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer34"} : <i5>
    %162 = buffer %161, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer35"} : <i5>
    %trueResult_29, %falseResult_30 = cond_br %158#1, %162 {handshake.bb = 4 : ui32, handshake.name = "cond_br13"} : <i1>, <i5>
    sink %falseResult_30 {handshake.name = "sink4"} : <i5>
    %trueResult_31, %falseResult_32 = cond_br %158#2, %116#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br14"} : <i1>, <i5>
    sink %falseResult_32 {handshake.name = "sink5"} : <i5>
    %trueResult_33, %falseResult_34 = cond_br %158#4, %127#1 {handshake.bb = 4 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %163 = buffer %falseResult_28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer42"} : <i5>
    %164 = buffer %163, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer43"} : <i5>
    %165 = extui %164 {handshake.bb = 5 : ui32, handshake.name = "extui17"} : <i5> to <i6>
    %166 = constant %168 {handshake.bb = 5 : ui32, handshake.name = "constant26", value = 1 : i6} : <>, <i6>
    %167 = source {handshake.bb = 5 : ui32, handshake.name = "source12"} : <>
    %168 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %169 = addi %165, %166 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i6>
    %170:2 = fork [2] %169 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <i6>
    %171 = trunci %170#0 {handshake.bb = 5 : ui32, handshake.name = "trunci14"} : <i6> to <i5>
    %172 = constant %167 {handshake.bb = 5 : ui32, handshake.name = "constant27", value = 30 : i6} : <>, <i6>
    %173 = cmpi ult, %170#1, %172 {handshake.bb = 5 : ui32, handshake.name = "cmpi2"} : <i6>
    %174:2 = fork [2] %173 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_35, %falseResult_36 = cond_br %174#0, %171 {handshake.bb = 5 : ui32, handshake.name = "cond_br16"} : <i1>, <i5>
    sink %falseResult_36 {handshake.name = "sink7"} : <i5>
    %175 = buffer %falseResult_34, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer44"} : <>
    %176 = buffer %175, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer45"} : <>
    %trueResult_37, %falseResult_38 = cond_br %174#1, %176 {handshake.bb = 5 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %177 = buffer %falseResult_38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer46"} : <>
    %178 = buffer %177, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer47"} : <>
    %179:3 = fork [3] %178 {handshake.bb = 6 : ui32, handshake.name = "fork27"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %memEnd_2, %memEnd_0, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

