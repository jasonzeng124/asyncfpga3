module {
  handshake.func @ns_search(%arg0: !handshake.channel<i32>, %arg1: memref<625xi32>, %arg2: memref<625xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["x", "keys", "answer", "keys_start", "answer_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [6 : ui32, 4 : ui32], "1" = [4 : ui32, 6 : ui32, 7 : ui32, 3 : ui32], "2" = [3 : ui32, 4 : ui32, 6 : ui32, 7 : ui32, 8 : ui32, 2 : ui32], "3" = [2 : ui32, 3 : ui32, 4 : ui32, 6 : ui32, 7 : ui32, 8 : ui32, 9 : ui32, 1 : ui32]}>, resNames = ["out0", "keys_end", "answer_end", "end"]} {
    %0:3 = fork [3] %arg5 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs, %memEnd = mem_controller[%arg2 : memref<625xi32>] %arg4 (%addressResult_24) %256#1 {connectedBlocks = [5 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller2"} :    (!handshake.channel<i10>) -> !handshake.channel<i32>
    %outputs_0:2, %memEnd_1 = mem_controller[%arg1 : memref<625xi32>] %arg3 (%addressResult, %addressResult_26) %256#0 {connectedBlocks = [4 : i32, 5 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i10>, !handshake.channel<i10>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui12"} : <i1> to <i3>
    %3 = mux %6#0 [%2, %trueResult_70] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i3>, <i3>] to <i3>
    %4:2 = fork [2] %3 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i3>
    %5 = mux %6#1 [%arg0, %trueResult_72] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%0#2, %trueResult_74]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %6:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %7:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <>
    %8 = constant %7#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %9 = extui %8 {handshake.bb = 2 : ui32, handshake.name = "extui13"} : <i1> to <i3>
    %10 = mux %15#2 [%9, %trueResult_60] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %11:2 = fork [2] %10 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i3>
    %12 = mux %15#3 [%5, %trueResult_62] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %13 = mux %15#1 [%4#1, %trueResult_64] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i3>, <i3>] to <i3>
    %14 = mux %15#0 [%4#0, %trueResult_66] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i3>, <i3>] to <i3>
    %result_2, %index_3 = control_merge [%7#1, %trueResult_68]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %15:4 = fork [4] %index_3 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i1>
    %16:2 = fork [2] %result_2 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <>
    %17 = constant %16#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %18 = extui %17 {handshake.bb = 3 : ui32, handshake.name = "extui14"} : <i1> to <i3>
    %19 = mux %26#4 [%18, %trueResult_46] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i3>, <i3>] to <i3>
    %20:2 = fork [2] %19 {handshake.bb = 3 : ui32, handshake.name = "fork7"} : <i3>
    %21 = mux %26#5 [%12, %trueResult_48] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %22 = mux %26#1 [%13, %trueResult_50] {handshake.bb = 3 : ui32, handshake.name = "mux8"} : <i1>, [<i3>, <i3>] to <i3>
    %23 = mux %26#0 [%14, %trueResult_52] {handshake.bb = 3 : ui32, handshake.name = "mux9"} : <i1>, [<i3>, <i3>] to <i3>
    %24 = mux %26#3 [%11#1, %trueResult_54] {handshake.bb = 3 : ui32, handshake.name = "mux10"} : <i1>, [<i3>, <i3>] to <i3>
    %25 = mux %26#2 [%11#0, %trueResult_56] {handshake.bb = 3 : ui32, handshake.name = "mux11"} : <i1>, [<i3>, <i3>] to <i3>
    %result_4, %index_5 = control_merge [%16#1, %trueResult_58]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %26:6 = fork [6] %index_5 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i1>
    %27:2 = fork [2] %result_4 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <>
    %28 = constant %27#0 {handshake.bb = 3 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %29 = extui %28 {handshake.bb = 4 : ui32, handshake.name = "extui15"} : <i1> to <i3>
    %30 = mux %57#6 [%29, %trueResult_28] {handshake.bb = 4 : ui32, handshake.name = "mux12"} : <i1>, [<i3>, <i3>] to <i3>
    %31 = buffer %30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer0"} : <i3>
    %32:2 = fork [2] %31 {handshake.bb = 4 : ui32, handshake.name = "fork10"} : <i3>
    %33 = extui %32#0 {handshake.bb = 4 : ui32, handshake.name = "extui16"} : <i3> to <i10>
    %34 = mux %57#7 [%21, %trueResult_30] {handshake.bb = 4 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer2"} : <i32>
    %36 = buffer %35, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer3"} : <i32>
    %37:2 = fork [2] %36 {handshake.bb = 4 : ui32, handshake.name = "fork11"} : <i32>
    %38 = mux %57#1 [%22, %trueResult_32] {handshake.bb = 4 : ui32, handshake.name = "mux14"} : <i1>, [<i3>, <i3>] to <i3>
    %39 = mux %57#0 [%23, %trueResult_34] {handshake.bb = 4 : ui32, handshake.name = "mux15"} : <i1>, [<i3>, <i3>] to <i3>
    %40 = buffer %39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer6"} : <i3>
    %41:3 = fork [3] %40 {handshake.bb = 4 : ui32, handshake.name = "fork12"} : <i3>
    %42 = extui %41#0 {handshake.bb = 4 : ui32, handshake.name = "extui17"} : <i3> to <i10>
    %43 = extui %41#2 {handshake.bb = 4 : ui32, handshake.name = "extui18"} : <i3> to <i64>
    %44:5 = fork [5] %43 {handshake.bb = 4 : ui32, handshake.name = "fork13"} : <i64>
    %45 = mux %57#3 [%24, %trueResult_36] {handshake.bb = 4 : ui32, handshake.name = "mux16"} : <i1>, [<i3>, <i3>] to <i3>
    %46 = mux %57#2 [%25, %trueResult_38] {handshake.bb = 4 : ui32, handshake.name = "mux17"} : <i1>, [<i3>, <i3>] to <i3>
    %47:3 = fork [3] %46 {handshake.bb = 4 : ui32, handshake.name = "fork14"} : <i3>
    %48 = extui %47#0 {handshake.bb = 4 : ui32, handshake.name = "extui19"} : <i3> to <i10>
    %49 = extui %47#2 {handshake.bb = 4 : ui32, handshake.name = "extui20"} : <i3> to <i64>
    %50:2 = fork [2] %49 {handshake.bb = 4 : ui32, handshake.name = "fork15"} : <i64>
    %51 = mux %57#5 [%20#1, %trueResult_40] {handshake.bb = 4 : ui32, handshake.name = "mux18"} : <i1>, [<i3>, <i3>] to <i3>
    %52 = mux %57#4 [%20#0, %trueResult_42] {handshake.bb = 4 : ui32, handshake.name = "mux19"} : <i1>, [<i3>, <i3>] to <i3>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer14"} : <i3>
    %54:3 = fork [3] %53 {handshake.bb = 4 : ui32, handshake.name = "fork16"} : <i3>
    %55 = extui %54#0 {handshake.bb = 4 : ui32, handshake.name = "extui21"} : <i3> to <i10>
    %56 = extui %54#2 {handshake.bb = 4 : ui32, handshake.name = "extui22"} : <i3> to <i64>
    %result_6, %index_7 = control_merge [%27#1, %trueResult_44]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %57:8 = fork [8] %index_7 {handshake.bb = 4 : ui32, handshake.name = "fork17"} : <i1>
    %58 = source {handshake.bb = 4 : ui32, handshake.name = "source0"} : <>
    %59 = constant %58 {handshake.bb = 4 : ui32, handshake.name = "constant14", value = 5 : i64} : <>, <i64>
    %60 = source {handshake.bb = 4 : ui32, handshake.name = "source1"} : <>
    %61 = constant %60 {handshake.bb = 4 : ui32, handshake.name = "constant15", value = 6 : i64} : <>, <i64>
    %62 = source {handshake.bb = 4 : ui32, handshake.name = "source2"} : <>
    %63 = constant %62 {handshake.bb = 4 : ui32, handshake.name = "constant16", value = 4 : i64} : <>, <i64>
    %64:2 = fork [2] %63 {handshake.bb = 4 : ui32, handshake.name = "fork18"} : <i64>
    %65 = source {handshake.bb = 4 : ui32, handshake.name = "source3"} : <>
    %66 = constant %65 {handshake.bb = 4 : ui32, handshake.name = "constant17", value = 3 : i64} : <>, <i64>
    %67:2 = fork [2] %66 {handshake.bb = 4 : ui32, handshake.name = "fork19"} : <i64>
    %68 = source {handshake.bb = 4 : ui32, handshake.name = "source4"} : <>
    %69 = constant %68 {handshake.bb = 4 : ui32, handshake.name = "constant18", value = 2 : i64} : <>, <i64>
    %70:2 = fork [2] %69 {handshake.bb = 4 : ui32, handshake.name = "fork20"} : <i64>
    %71 = shli %44#0, %70#1 {handshake.bb = 4 : ui32, handshake.name = "shli0"} : <i64>
    %72 = trunci %71 {handshake.bb = 4 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %73 = buffer %67#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer19"} : <i64>
    %74 = shli %44#1, %73 {handshake.bb = 4 : ui32, handshake.name = "shli1"} : <i64>
    %75 = trunci %74 {handshake.bb = 4 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %76 = addi %72, %75 {handshake.bb = 4 : ui32, handshake.name = "addi14"} : <i10>
    %77 = addi %42, %76 {handshake.bb = 4 : ui32, handshake.name = "addi15"} : <i10>
    %78 = buffer %64#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer18"} : <i64>
    %79 = shli %44#2, %78 {handshake.bb = 4 : ui32, handshake.name = "shli2"} : <i64>
    %80 = trunci %79 {handshake.bb = 4 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %81 = shli %44#3, %59 {handshake.bb = 4 : ui32, handshake.name = "shli3"} : <i64>
    %82 = trunci %81 {handshake.bb = 4 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %83 = shli %44#4, %61 {handshake.bb = 4 : ui32, handshake.name = "shli4"} : <i64>
    %84 = trunci %83 {handshake.bb = 4 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %85 = addi %82, %84 {handshake.bb = 4 : ui32, handshake.name = "addi16"} : <i10>
    %86 = addi %80, %85 {handshake.bb = 4 : ui32, handshake.name = "addi17"} : <i10>
    %87 = addi %77, %86 {handshake.bb = 4 : ui32, handshake.name = "addi18"} : <i10>
    %88 = shli %50#0, %67#0 {handshake.bb = 4 : ui32, handshake.name = "shli5"} : <i64>
    %89 = buffer %88, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer20"} : <i64>
    %90 = trunci %89 {handshake.bb = 4 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %91 = shli %50#1, %64#0 {handshake.bb = 4 : ui32, handshake.name = "shli6"} : <i64>
    %92 = trunci %91 {handshake.bb = 4 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %93 = buffer %92, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer21"} : <i10>
    %94 = addi %90, %93 {handshake.bb = 4 : ui32, handshake.name = "addi19"} : <i10>
    %95 = buffer %48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer11"} : <i10>
    %96 = addi %95, %94 {handshake.bb = 4 : ui32, handshake.name = "addi20"} : <i10>
    %97 = shli %56, %70#0 {handshake.bb = 4 : ui32, handshake.name = "shli7"} : <i64>
    %98 = trunci %97 {handshake.bb = 4 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %99 = addi %55, %98 {handshake.bb = 4 : ui32, handshake.name = "addi21"} : <i10>
    %100 = addi %87, %96 {handshake.bb = 4 : ui32, handshake.name = "addi0"} : <i10>
    %101 = addi %99, %33 {handshake.bb = 4 : ui32, handshake.name = "addi1"} : <i10>
    %102 = addi %100, %101 {handshake.bb = 4 : ui32, handshake.name = "addi2"} : <i10>
    %103 = buffer %102, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer22"} : <i10>
    %addressResult, %dataResult = load[%103] %outputs_0#0 {handshake.bb = 4 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %104 = cmpi eq, %dataResult, %37#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi0"} : <i32>
    %105:9 = fork [9] %104 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i1>
    %106 = buffer %38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer4"} : <i3>
    %107 = buffer %106, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer5"} : <i3>
    %trueResult, %falseResult = cond_br %105#1, %107 {handshake.bb = 4 : ui32, handshake.name = "cond_br5"} : <i1>, <i3>
    %108 = buffer %45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer8"} : <i3>
    %109 = buffer %108, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer9"} : <i3>
    %trueResult_8, %falseResult_9 = cond_br %105#3, %109 {handshake.bb = 4 : ui32, handshake.name = "cond_br6"} : <i1>, <i3>
    %110 = buffer %51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer12"} : <i3>
    %111 = buffer %110, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer13"} : <i3>
    %trueResult_10, %falseResult_11 = cond_br %105#5, %111 {handshake.bb = 4 : ui32, handshake.name = "cond_br7"} : <i1>, <i3>
    %112 = buffer %32#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer1"} : <i3>
    %trueResult_12, %falseResult_13 = cond_br %105#6, %112 {handshake.bb = 4 : ui32, handshake.name = "cond_br8"} : <i1>, <i3>
    %113 = buffer %result_6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer16"} : <>
    %114 = buffer %113, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer17"} : <>
    %trueResult_14, %falseResult_15 = cond_br %105#8, %114 {handshake.bb = 4 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %trueResult_16, %falseResult_17 = cond_br %105#7, %37#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    sink %trueResult_16 {handshake.name = "sink0"} : <i32>
    %115 = buffer %41#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer7"} : <i3>
    %trueResult_18, %falseResult_19 = cond_br %105#0, %115 {handshake.bb = 4 : ui32, handshake.name = "cond_br11"} : <i1>, <i3>
    sink %trueResult_18 {handshake.name = "sink1"} : <i3>
    %116 = buffer %47#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer10"} : <i3>
    %trueResult_20, %falseResult_21 = cond_br %105#2, %116 {handshake.bb = 4 : ui32, handshake.name = "cond_br12"} : <i1>, <i3>
    sink %trueResult_20 {handshake.name = "sink2"} : <i3>
    %117 = buffer %54#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer15"} : <i3>
    %trueResult_22, %falseResult_23 = cond_br %105#4, %117 {handshake.bb = 4 : ui32, handshake.name = "cond_br13"} : <i1>, <i3>
    sink %trueResult_22 {handshake.name = "sink3"} : <i3>
    %118:4 = fork [4] %trueResult {handshake.bb = 5 : ui32, handshake.name = "fork22"} : <i3>
    %119 = extui %118#0 {handshake.bb = 5 : ui32, handshake.name = "extui23"} : <i3> to <i10>
    %120 = extui %118#1 {handshake.bb = 5 : ui32, handshake.name = "extui24"} : <i3> to <i10>
    %121:4 = fork [4] %trueResult_8 {handshake.bb = 5 : ui32, handshake.name = "fork23"} : <i3>
    %122 = extui %121#0 {handshake.bb = 5 : ui32, handshake.name = "extui25"} : <i3> to <i10>
    %123 = extui %121#1 {handshake.bb = 5 : ui32, handshake.name = "extui26"} : <i3> to <i10>
    %124:4 = fork [4] %trueResult_10 {handshake.bb = 5 : ui32, handshake.name = "fork24"} : <i3>
    %125 = extui %124#0 {handshake.bb = 5 : ui32, handshake.name = "extui27"} : <i3> to <i10>
    %126 = extui %124#1 {handshake.bb = 5 : ui32, handshake.name = "extui28"} : <i3> to <i10>
    %127:2 = fork [2] %trueResult_12 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <i3>
    %128 = extui %127#0 {handshake.bb = 5 : ui32, handshake.name = "extui29"} : <i3> to <i10>
    %129 = extui %127#1 {handshake.bb = 5 : ui32, handshake.name = "extui30"} : <i3> to <i10>
    %130 = source {handshake.bb = 5 : ui32, handshake.name = "source5"} : <>
    %131 = constant %130 {handshake.bb = 5 : ui32, handshake.name = "constant19", value = 5 : i64} : <>, <i64>
    %132:2 = fork [2] %131 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i64>
    %133 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %134 = constant %133 {handshake.bb = 5 : ui32, handshake.name = "constant20", value = 6 : i64} : <>, <i64>
    %135:2 = fork [2] %134 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i64>
    %136 = source {handshake.bb = 5 : ui32, handshake.name = "source7"} : <>
    %137 = constant %136 {handshake.bb = 5 : ui32, handshake.name = "constant21", value = 4 : i64} : <>, <i64>
    %138:4 = fork [4] %137 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i64>
    %139 = source {handshake.bb = 5 : ui32, handshake.name = "source8"} : <>
    %140 = constant %139 {handshake.bb = 5 : ui32, handshake.name = "constant22", value = 3 : i64} : <>, <i64>
    %141:4 = fork [4] %140 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <i64>
    %142 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %143 = constant %142 {handshake.bb = 5 : ui32, handshake.name = "constant23", value = 2 : i64} : <>, <i64>
    %144:4 = fork [4] %143 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i64>
    %145 = extui %118#3 {handshake.bb = 5 : ui32, handshake.name = "extui4"} : <i3> to <i64>
    %146:5 = fork [5] %145 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i64>
    %147 = extui %121#3 {handshake.bb = 5 : ui32, handshake.name = "extui5"} : <i3> to <i64>
    %148:2 = fork [2] %147 {handshake.bb = 5 : ui32, handshake.name = "fork32"} : <i64>
    %149 = extui %124#3 {handshake.bb = 5 : ui32, handshake.name = "extui6"} : <i3> to <i64>
    %150 = shli %146#4, %144#3 {handshake.bb = 5 : ui32, handshake.name = "shli8"} : <i64>
    %151 = trunci %150 {handshake.bb = 5 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %152 = shli %146#3, %141#3 {handshake.bb = 5 : ui32, handshake.name = "shli9"} : <i64>
    %153 = trunci %152 {handshake.bb = 5 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %154 = addi %151, %153 {handshake.bb = 5 : ui32, handshake.name = "addi22"} : <i10>
    %155 = addi %119, %154 {handshake.bb = 5 : ui32, handshake.name = "addi23"} : <i10>
    %156 = shli %146#2, %138#3 {handshake.bb = 5 : ui32, handshake.name = "shli10"} : <i64>
    %157 = trunci %156 {handshake.bb = 5 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %158 = shli %146#1, %132#1 {handshake.bb = 5 : ui32, handshake.name = "shli11"} : <i64>
    %159 = trunci %158 {handshake.bb = 5 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %160 = shli %146#0, %135#1 {handshake.bb = 5 : ui32, handshake.name = "shli12"} : <i64>
    %161 = trunci %160 {handshake.bb = 5 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %162 = addi %159, %161 {handshake.bb = 5 : ui32, handshake.name = "addi24"} : <i10>
    %163 = addi %157, %162 {handshake.bb = 5 : ui32, handshake.name = "addi25"} : <i10>
    %164 = addi %155, %163 {handshake.bb = 5 : ui32, handshake.name = "addi26"} : <i10>
    %165 = shli %148#1, %141#2 {handshake.bb = 5 : ui32, handshake.name = "shli13"} : <i64>
    %166 = trunci %165 {handshake.bb = 5 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %167 = shli %148#0, %138#2 {handshake.bb = 5 : ui32, handshake.name = "shli14"} : <i64>
    %168 = trunci %167 {handshake.bb = 5 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %169 = addi %166, %168 {handshake.bb = 5 : ui32, handshake.name = "addi27"} : <i10>
    %170 = addi %122, %169 {handshake.bb = 5 : ui32, handshake.name = "addi28"} : <i10>
    %171 = shli %149, %144#2 {handshake.bb = 5 : ui32, handshake.name = "shli15"} : <i64>
    %172 = trunci %171 {handshake.bb = 5 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %173 = addi %125, %172 {handshake.bb = 5 : ui32, handshake.name = "addi29"} : <i10>
    %174 = addi %164, %170 {handshake.bb = 5 : ui32, handshake.name = "addi3"} : <i10>
    %175 = addi %173, %128 {handshake.bb = 5 : ui32, handshake.name = "addi4"} : <i10>
    %176 = addi %174, %175 {handshake.bb = 5 : ui32, handshake.name = "addi5"} : <i10>
    %addressResult_24, %dataResult_25 = load[%176] %outputs {handshake.bb = 5 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i10>, <i32>, <i10>, <i32>
    %177 = extui %118#2 {handshake.bb = 5 : ui32, handshake.name = "extui8"} : <i3> to <i64>
    %178:5 = fork [5] %177 {handshake.bb = 5 : ui32, handshake.name = "fork33"} : <i64>
    %179 = extui %121#2 {handshake.bb = 5 : ui32, handshake.name = "extui9"} : <i3> to <i64>
    %180:2 = fork [2] %179 {handshake.bb = 5 : ui32, handshake.name = "fork34"} : <i64>
    %181 = extui %124#2 {handshake.bb = 5 : ui32, handshake.name = "extui10"} : <i3> to <i64>
    %182 = shli %178#4, %144#1 {handshake.bb = 5 : ui32, handshake.name = "shli16"} : <i64>
    %183 = trunci %182 {handshake.bb = 5 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %184 = shli %178#3, %141#1 {handshake.bb = 5 : ui32, handshake.name = "shli17"} : <i64>
    %185 = trunci %184 {handshake.bb = 5 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %186 = addi %183, %185 {handshake.bb = 5 : ui32, handshake.name = "addi30"} : <i10>
    %187 = addi %120, %186 {handshake.bb = 5 : ui32, handshake.name = "addi31"} : <i10>
    %188 = shli %178#2, %138#1 {handshake.bb = 5 : ui32, handshake.name = "shli18"} : <i64>
    %189 = trunci %188 {handshake.bb = 5 : ui32, handshake.name = "trunci18"} : <i64> to <i10>
    %190 = shli %178#1, %132#0 {handshake.bb = 5 : ui32, handshake.name = "shli19"} : <i64>
    %191 = trunci %190 {handshake.bb = 5 : ui32, handshake.name = "trunci19"} : <i64> to <i10>
    %192 = shli %178#0, %135#0 {handshake.bb = 5 : ui32, handshake.name = "shli20"} : <i64>
    %193 = trunci %192 {handshake.bb = 5 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %194 = addi %191, %193 {handshake.bb = 5 : ui32, handshake.name = "addi32"} : <i10>
    %195 = addi %189, %194 {handshake.bb = 5 : ui32, handshake.name = "addi33"} : <i10>
    %196 = addi %187, %195 {handshake.bb = 5 : ui32, handshake.name = "addi34"} : <i10>
    %197 = shli %180#1, %141#0 {handshake.bb = 5 : ui32, handshake.name = "shli21"} : <i64>
    %198 = trunci %197 {handshake.bb = 5 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %199 = shli %180#0, %138#0 {handshake.bb = 5 : ui32, handshake.name = "shli22"} : <i64>
    %200 = trunci %199 {handshake.bb = 5 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %201 = addi %198, %200 {handshake.bb = 5 : ui32, handshake.name = "addi35"} : <i10>
    %202 = addi %123, %201 {handshake.bb = 5 : ui32, handshake.name = "addi36"} : <i10>
    %203 = shli %181, %144#0 {handshake.bb = 5 : ui32, handshake.name = "shli23"} : <i64>
    %204 = trunci %203 {handshake.bb = 5 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %205 = addi %126, %204 {handshake.bb = 5 : ui32, handshake.name = "addi37"} : <i10>
    %206 = addi %196, %202 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i10>
    %207 = addi %205, %129 {handshake.bb = 5 : ui32, handshake.name = "addi7"} : <i10>
    %208 = addi %206, %207 {handshake.bb = 5 : ui32, handshake.name = "addi8"} : <i10>
    %addressResult_26, %dataResult_27 = load[%208] %outputs_0#1 {handshake.bb = 5 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %209 = addi %dataResult_25, %dataResult_27 {handshake.bb = 5 : ui32, handshake.name = "addi9"} : <i32>
    %210 = extui %falseResult_13 {handshake.bb = 6 : ui32, handshake.name = "extui31"} : <i3> to <i4>
    %211 = constant %213 {handshake.bb = 6 : ui32, handshake.name = "constant5", value = 1 : i4} : <>, <i4>
    %212 = source {handshake.bb = 6 : ui32, handshake.name = "source10"} : <>
    %213 = source {handshake.bb = 6 : ui32, handshake.name = "source11"} : <>
    %214 = addi %210, %211 {handshake.bb = 6 : ui32, handshake.name = "addi10"} : <i4>
    %215:2 = fork [2] %214 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i4>
    %216 = trunci %215#0 {handshake.bb = 6 : ui32, handshake.name = "trunci24"} : <i4> to <i3>
    %217 = constant %212 {handshake.bb = 6 : ui32, handshake.name = "constant6", value = 5 : i4} : <>, <i4>
    %218 = cmpi ult, %215#1, %217 {handshake.bb = 6 : ui32, handshake.name = "cmpi1"} : <i4>
    %219:9 = fork [9] %218 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %219#0, %216 {handshake.bb = 6 : ui32, handshake.name = "cond_br14"} : <i1>, <i3>
    sink %falseResult_29 {handshake.name = "sink6"} : <i3>
    %trueResult_30, %falseResult_31 = cond_br %219#7, %falseResult_17 {handshake.bb = 6 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %trueResult_32, %falseResult_33 = cond_br %219#2, %falseResult {handshake.bb = 6 : ui32, handshake.name = "cond_br16"} : <i1>, <i3>
    %220 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer23"} : <i3>
    %trueResult_34, %falseResult_35 = cond_br %219#1, %220 {handshake.bb = 6 : ui32, handshake.name = "cond_br17"} : <i1>, <i3>
    %trueResult_36, %falseResult_37 = cond_br %219#4, %falseResult_9 {handshake.bb = 6 : ui32, handshake.name = "cond_br18"} : <i1>, <i3>
    %221 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer24"} : <i3>
    %trueResult_38, %falseResult_39 = cond_br %219#3, %221 {handshake.bb = 6 : ui32, handshake.name = "cond_br19"} : <i1>, <i3>
    %trueResult_40, %falseResult_41 = cond_br %219#6, %falseResult_11 {handshake.bb = 6 : ui32, handshake.name = "cond_br20"} : <i1>, <i3>
    %trueResult_42, %falseResult_43 = cond_br %219#5, %falseResult_23 {handshake.bb = 6 : ui32, handshake.name = "cond_br21"} : <i1>, <i3>
    sink %falseResult_43 {handshake.name = "sink7"} : <i3>
    %trueResult_44, %falseResult_45 = cond_br %219#8, %falseResult_15 {handshake.bb = 6 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %222 = extui %falseResult_41 {handshake.bb = 7 : ui32, handshake.name = "extui32"} : <i3> to <i4>
    %223 = constant %225 {handshake.bb = 7 : ui32, handshake.name = "constant7", value = 1 : i4} : <>, <i4>
    %224 = source {handshake.bb = 7 : ui32, handshake.name = "source12"} : <>
    %225 = source {handshake.bb = 7 : ui32, handshake.name = "source13"} : <>
    %226 = addi %222, %223 {handshake.bb = 7 : ui32, handshake.name = "addi11"} : <i4>
    %227:2 = fork [2] %226 {handshake.bb = 7 : ui32, handshake.name = "fork37"} : <i4>
    %228 = trunci %227#0 {handshake.bb = 7 : ui32, handshake.name = "trunci25"} : <i4> to <i3>
    %229 = constant %224 {handshake.bb = 7 : ui32, handshake.name = "constant8", value = 5 : i4} : <>, <i4>
    %230 = cmpi ult, %227#1, %229 {handshake.bb = 7 : ui32, handshake.name = "cmpi2"} : <i4>
    %231:7 = fork [7] %230 {handshake.bb = 7 : ui32, handshake.name = "fork38"} : <i1>
    %trueResult_46, %falseResult_47 = cond_br %231#0, %228 {handshake.bb = 7 : ui32, handshake.name = "cond_br23"} : <i1>, <i3>
    sink %falseResult_47 {handshake.name = "sink9"} : <i3>
    %trueResult_48, %falseResult_49 = cond_br %231#5, %falseResult_31 {handshake.bb = 7 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    %trueResult_50, %falseResult_51 = cond_br %231#2, %falseResult_33 {handshake.bb = 7 : ui32, handshake.name = "cond_br25"} : <i1>, <i3>
    %trueResult_52, %falseResult_53 = cond_br %231#1, %falseResult_35 {handshake.bb = 7 : ui32, handshake.name = "cond_br26"} : <i1>, <i3>
    %trueResult_54, %falseResult_55 = cond_br %231#4, %falseResult_37 {handshake.bb = 7 : ui32, handshake.name = "cond_br27"} : <i1>, <i3>
    %trueResult_56, %falseResult_57 = cond_br %231#3, %falseResult_39 {handshake.bb = 7 : ui32, handshake.name = "cond_br28"} : <i1>, <i3>
    sink %falseResult_57 {handshake.name = "sink10"} : <i3>
    %trueResult_58, %falseResult_59 = cond_br %231#6, %falseResult_45 {handshake.bb = 7 : ui32, handshake.name = "cond_br29"} : <i1>, <>
    %232 = extui %falseResult_55 {handshake.bb = 8 : ui32, handshake.name = "extui33"} : <i3> to <i4>
    %233 = constant %235 {handshake.bb = 8 : ui32, handshake.name = "constant9", value = 1 : i4} : <>, <i4>
    %234 = source {handshake.bb = 8 : ui32, handshake.name = "source14"} : <>
    %235 = source {handshake.bb = 8 : ui32, handshake.name = "source15"} : <>
    %236 = addi %232, %233 {handshake.bb = 8 : ui32, handshake.name = "addi12"} : <i4>
    %237:2 = fork [2] %236 {handshake.bb = 8 : ui32, handshake.name = "fork39"} : <i4>
    %238 = trunci %237#0 {handshake.bb = 8 : ui32, handshake.name = "trunci26"} : <i4> to <i3>
    %239 = constant %234 {handshake.bb = 8 : ui32, handshake.name = "constant10", value = 5 : i4} : <>, <i4>
    %240 = cmpi ult, %237#1, %239 {handshake.bb = 8 : ui32, handshake.name = "cmpi3"} : <i4>
    %241:5 = fork [5] %240 {handshake.bb = 8 : ui32, handshake.name = "fork40"} : <i1>
    %trueResult_60, %falseResult_61 = cond_br %241#0, %238 {handshake.bb = 8 : ui32, handshake.name = "cond_br30"} : <i1>, <i3>
    sink %falseResult_61 {handshake.name = "sink12"} : <i3>
    %trueResult_62, %falseResult_63 = cond_br %241#3, %falseResult_49 {handshake.bb = 8 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    %trueResult_64, %falseResult_65 = cond_br %241#2, %falseResult_51 {handshake.bb = 8 : ui32, handshake.name = "cond_br32"} : <i1>, <i3>
    %trueResult_66, %falseResult_67 = cond_br %241#1, %falseResult_53 {handshake.bb = 8 : ui32, handshake.name = "cond_br33"} : <i1>, <i3>
    sink %falseResult_67 {handshake.name = "sink13"} : <i3>
    %trueResult_68, %falseResult_69 = cond_br %241#4, %falseResult_59 {handshake.bb = 8 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %242 = extui %falseResult_65 {handshake.bb = 9 : ui32, handshake.name = "extui34"} : <i3> to <i4>
    %243 = constant %246 {handshake.bb = 9 : ui32, handshake.name = "constant33", value = 1 : i4} : <>, <i4>
    %244:2 = fork [2] %falseResult_69 {handshake.bb = 9 : ui32, handshake.name = "fork41"} : <>
    %245 = source {handshake.bb = 9 : ui32, handshake.name = "source16"} : <>
    %246 = source {handshake.bb = 9 : ui32, handshake.name = "source17"} : <>
    %247 = addi %242, %243 {handshake.bb = 9 : ui32, handshake.name = "addi13"} : <i4>
    %248:2 = fork [2] %247 {handshake.bb = 9 : ui32, handshake.name = "fork42"} : <i4>
    %249 = trunci %248#0 {handshake.bb = 9 : ui32, handshake.name = "trunci27"} : <i4> to <i3>
    %250 = constant %245 {handshake.bb = 9 : ui32, handshake.name = "constant34", value = 5 : i4} : <>, <i4>
    %251 = cmpi ult, %248#1, %250 {handshake.bb = 9 : ui32, handshake.name = "cmpi4"} : <i4>
    %252:4 = fork [4] %251 {handshake.bb = 9 : ui32, handshake.name = "fork43"} : <i1>
    %trueResult_70, %falseResult_71 = cond_br %252#0, %249 {handshake.bb = 9 : ui32, handshake.name = "cond_br35"} : <i1>, <i3>
    sink %falseResult_71 {handshake.name = "sink15"} : <i3>
    %trueResult_72, %falseResult_73 = cond_br %252#1, %falseResult_63 {handshake.bb = 9 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    sink %falseResult_73 {handshake.name = "sink16"} : <i32>
    %trueResult_74, %falseResult_75 = cond_br %252#2, %244#1 {handshake.bb = 9 : ui32, handshake.name = "cond_br37"} : <i1>, <>
    %253 = constant %244#0 {handshake.bb = 9 : ui32, handshake.name = "constant35", value = true} : <>, <i1>
    %trueResult_76, %falseResult_77 = cond_br %252#3, %253 {handshake.bb = 9 : ui32, handshake.name = "cond_br38"} : <i1>, <i1>
    sink %trueResult_76 {handshake.name = "sink17"} : <i1>
    %254 = extsi %falseResult_77 {handshake.bb = 9 : ui32, handshake.name = "extsi0"} : <i1> to <i32>
    %255 = mux %index_79 [%209, %254] {handshake.bb = 10 : ui32, handshake.name = "mux20"} : <i1>, [<i32>, <i32>] to <i32>
    %result_78, %index_79 = control_merge [%trueResult_14, %falseResult_75]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %256:2 = fork [2] %result_78 {handshake.bb = 10 : ui32, handshake.name = "fork44"} : <>
    end {handshake.bb = 10 : ui32, handshake.name = "end0"} %255, %memEnd_1, %memEnd, %0#1 : <i32>, <>, <>, <>
  }
}

