module {
  handshake.func @ns_search(%arg0: !handshake.channel<i32>, %arg1: memref<625xi32>, %arg2: memref<625xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["x", "keys", "answer", "keys_start", "answer_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [6 : ui32, 4 : ui32], "1" = [4 : ui32, 6 : ui32, 7 : ui32, 3 : ui32], "2" = [3 : ui32, 4 : ui32, 6 : ui32, 7 : ui32, 8 : ui32, 2 : ui32], "3" = [2 : ui32, 3 : ui32, 4 : ui32, 6 : ui32, 7 : ui32, 8 : ui32, 9 : ui32, 1 : ui32]}>, resNames = ["out0", "keys_end", "answer_end", "end"]} {
    %0:3 = fork [3] %arg5 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs, %memEnd = mem_controller[%arg2 : memref<625xi32>] %arg4 (%addressResult_24) %259#1 {connectedBlocks = [5 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller2"} :    (!handshake.channel<i10>) -> !handshake.channel<i32>
    %outputs_0:2, %memEnd_1 = mem_controller[%arg1 : memref<625xi32>] %arg3 (%addressResult, %addressResult_26) %259#0 {connectedBlocks = [4 : i32, 5 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i10>, !handshake.channel<i10>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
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
    %30 = mux %53#6 [%29, %trueResult_28] {handshake.bb = 4 : ui32, handshake.name = "mux12"} : <i1>, [<i3>, <i3>] to <i3>
    %31:2 = fork [2] %30 {handshake.bb = 4 : ui32, handshake.name = "fork10"} : <i3>
    %32 = extui %31#0 {handshake.bb = 4 : ui32, handshake.name = "extui16"} : <i3> to <i10>
    %33 = mux %53#7 [%21, %trueResult_30] {handshake.bb = 4 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %34 = buffer %33, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer1"} : <i32>
    %35:2 = fork [2] %34 {handshake.bb = 4 : ui32, handshake.name = "fork11"} : <i32>
    %36 = mux %53#1 [%22, %trueResult_32] {handshake.bb = 4 : ui32, handshake.name = "mux14"} : <i1>, [<i3>, <i3>] to <i3>
    %37 = mux %53#0 [%23, %trueResult_34] {handshake.bb = 4 : ui32, handshake.name = "mux15"} : <i1>, [<i3>, <i3>] to <i3>
    %38:3 = fork [3] %37 {handshake.bb = 4 : ui32, handshake.name = "fork12"} : <i3>
    %39 = extui %38#0 {handshake.bb = 4 : ui32, handshake.name = "extui17"} : <i3> to <i10>
    %40 = extui %38#2 {handshake.bb = 4 : ui32, handshake.name = "extui18"} : <i3> to <i64>
    %41:5 = fork [5] %40 {handshake.bb = 4 : ui32, handshake.name = "fork13"} : <i64>
    %42 = mux %53#3 [%24, %trueResult_36] {handshake.bb = 4 : ui32, handshake.name = "mux16"} : <i1>, [<i3>, <i3>] to <i3>
    %43 = mux %53#2 [%25, %trueResult_38] {handshake.bb = 4 : ui32, handshake.name = "mux17"} : <i1>, [<i3>, <i3>] to <i3>
    %44:3 = fork [3] %43 {handshake.bb = 4 : ui32, handshake.name = "fork14"} : <i3>
    %45 = extui %44#0 {handshake.bb = 4 : ui32, handshake.name = "extui19"} : <i3> to <i10>
    %46 = extui %44#2 {handshake.bb = 4 : ui32, handshake.name = "extui20"} : <i3> to <i64>
    %47:2 = fork [2] %46 {handshake.bb = 4 : ui32, handshake.name = "fork15"} : <i64>
    %48 = mux %53#5 [%20#1, %trueResult_40] {handshake.bb = 4 : ui32, handshake.name = "mux18"} : <i1>, [<i3>, <i3>] to <i3>
    %49 = mux %53#4 [%20#0, %trueResult_42] {handshake.bb = 4 : ui32, handshake.name = "mux19"} : <i1>, [<i3>, <i3>] to <i3>
    %50:3 = fork [3] %49 {handshake.bb = 4 : ui32, handshake.name = "fork16"} : <i3>
    %51 = extui %50#0 {handshake.bb = 4 : ui32, handshake.name = "extui21"} : <i3> to <i10>
    %52 = extui %50#2 {handshake.bb = 4 : ui32, handshake.name = "extui22"} : <i3> to <i64>
    %result_6, %index_7 = control_merge [%27#1, %trueResult_44]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %53:8 = fork [8] %index_7 {handshake.bb = 4 : ui32, handshake.name = "fork17"} : <i1>
    %54 = source {handshake.bb = 4 : ui32, handshake.name = "source0"} : <>
    %55 = constant %54 {handshake.bb = 4 : ui32, handshake.name = "constant14", value = 5 : i64} : <>, <i64>
    %56 = source {handshake.bb = 4 : ui32, handshake.name = "source1"} : <>
    %57 = constant %56 {handshake.bb = 4 : ui32, handshake.name = "constant15", value = 6 : i64} : <>, <i64>
    %58 = source {handshake.bb = 4 : ui32, handshake.name = "source2"} : <>
    %59 = constant %58 {handshake.bb = 4 : ui32, handshake.name = "constant16", value = 4 : i64} : <>, <i64>
    %60:2 = fork [2] %59 {handshake.bb = 4 : ui32, handshake.name = "fork18"} : <i64>
    %61 = source {handshake.bb = 4 : ui32, handshake.name = "source3"} : <>
    %62 = constant %61 {handshake.bb = 4 : ui32, handshake.name = "constant17", value = 3 : i64} : <>, <i64>
    %63:2 = fork [2] %62 {handshake.bb = 4 : ui32, handshake.name = "fork19"} : <i64>
    %64 = source {handshake.bb = 4 : ui32, handshake.name = "source4"} : <>
    %65 = constant %64 {handshake.bb = 4 : ui32, handshake.name = "constant18", value = 2 : i64} : <>, <i64>
    %66:2 = fork [2] %65 {handshake.bb = 4 : ui32, handshake.name = "fork20"} : <i64>
    %67 = shli %41#0, %66#1 {handshake.bb = 4 : ui32, handshake.name = "shli0"} : <i64>
    %68 = trunci %67 {handshake.bb = 4 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %69 = shli %41#1, %63#1 {handshake.bb = 4 : ui32, handshake.name = "shli1"} : <i64>
    %70 = trunci %69 {handshake.bb = 4 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %71 = addi %68, %70 {handshake.bb = 4 : ui32, handshake.name = "addi14"} : <i10>
    %72 = buffer %39, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer6"} : <i10>
    %73 = addi %72, %71 {handshake.bb = 4 : ui32, handshake.name = "addi15"} : <i10>
    %74 = shli %41#2, %60#1 {handshake.bb = 4 : ui32, handshake.name = "shli2"} : <i64>
    %75 = trunci %74 {handshake.bb = 4 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %76 = shli %41#3, %55 {handshake.bb = 4 : ui32, handshake.name = "shli3"} : <i64>
    %77 = trunci %76 {handshake.bb = 4 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %78 = shli %41#4, %57 {handshake.bb = 4 : ui32, handshake.name = "shli4"} : <i64>
    %79 = trunci %78 {handshake.bb = 4 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %80 = addi %77, %79 {handshake.bb = 4 : ui32, handshake.name = "addi16"} : <i10>
    %81 = addi %75, %80 {handshake.bb = 4 : ui32, handshake.name = "addi17"} : <i10>
    %82 = buffer %81, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer17"} : <i10>
    %83 = addi %73, %82 {handshake.bb = 4 : ui32, handshake.name = "addi18"} : <i10>
    %84 = shli %47#0, %63#0 {handshake.bb = 4 : ui32, handshake.name = "shli5"} : <i64>
    %85 = trunci %84 {handshake.bb = 4 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %86 = shli %47#1, %60#0 {handshake.bb = 4 : ui32, handshake.name = "shli6"} : <i64>
    %87 = trunci %86 {handshake.bb = 4 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %88 = addi %85, %87 {handshake.bb = 4 : ui32, handshake.name = "addi19"} : <i10>
    %89 = addi %45, %88 {handshake.bb = 4 : ui32, handshake.name = "addi20"} : <i10>
    %90 = shli %52, %66#0 {handshake.bb = 4 : ui32, handshake.name = "shli7"} : <i64>
    %91 = trunci %90 {handshake.bb = 4 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %92 = addi %51, %91 {handshake.bb = 4 : ui32, handshake.name = "addi21"} : <i10>
    %93 = addi %83, %89 {handshake.bb = 4 : ui32, handshake.name = "addi0"} : <i10>
    %94 = addi %92, %32 {handshake.bb = 4 : ui32, handshake.name = "addi1"} : <i10>
    %95 = addi %93, %94 {handshake.bb = 4 : ui32, handshake.name = "addi2"} : <i10>
    %addressResult, %dataResult = load[%95] %outputs_0#0 {handshake.bb = 4 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %96 = cmpi eq, %dataResult, %35#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi0"} : <i32>
    %97 = buffer %96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer18"} : <i1>
    %98 = buffer %97, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer19"} : <i1>
    %99:9 = fork [9] %98 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i1>
    %100 = buffer %36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer3"} : <i3>
    %101 = buffer %100, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer4"} : <i3>
    %trueResult, %falseResult = cond_br %99#1, %101 {handshake.bb = 4 : ui32, handshake.name = "cond_br5"} : <i1>, <i3>
    %102 = buffer %42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer7"} : <i3>
    %103 = buffer %102, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer8"} : <i3>
    %trueResult_8, %falseResult_9 = cond_br %99#3, %103 {handshake.bb = 4 : ui32, handshake.name = "cond_br6"} : <i1>, <i3>
    %104 = buffer %48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer11"} : <i3>
    %105 = buffer %104, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer12"} : <i3>
    %trueResult_10, %falseResult_11 = cond_br %99#5, %105 {handshake.bb = 4 : ui32, handshake.name = "cond_br7"} : <i1>, <i3>
    %106 = buffer %31#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer0"} : <i3>
    %trueResult_12, %falseResult_13 = cond_br %99#6, %106 {handshake.bb = 4 : ui32, handshake.name = "cond_br8"} : <i1>, <i3>
    %107 = buffer %result_6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer15"} : <>
    %108 = buffer %107, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer16"} : <>
    %trueResult_14, %falseResult_15 = cond_br %99#8, %108 {handshake.bb = 4 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %109 = buffer %35#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer2"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %99#7, %109 {handshake.bb = 4 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    sink %trueResult_16 {handshake.name = "sink0"} : <i32>
    %110 = buffer %38#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer5"} : <i3>
    %trueResult_18, %falseResult_19 = cond_br %99#0, %110 {handshake.bb = 4 : ui32, handshake.name = "cond_br11"} : <i1>, <i3>
    sink %trueResult_18 {handshake.name = "sink1"} : <i3>
    %111 = buffer %44#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer9"} : <i3>
    %112 = buffer %111, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer10"} : <i3>
    %trueResult_20, %falseResult_21 = cond_br %99#2, %112 {handshake.bb = 4 : ui32, handshake.name = "cond_br12"} : <i1>, <i3>
    sink %trueResult_20 {handshake.name = "sink2"} : <i3>
    %113 = buffer %50#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer13"} : <i3>
    %114 = buffer %113, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer14"} : <i3>
    %trueResult_22, %falseResult_23 = cond_br %99#4, %114 {handshake.bb = 4 : ui32, handshake.name = "cond_br13"} : <i1>, <i3>
    sink %trueResult_22 {handshake.name = "sink3"} : <i3>
    %115:4 = fork [4] %trueResult {handshake.bb = 5 : ui32, handshake.name = "fork22"} : <i3>
    %116 = extui %115#0 {handshake.bb = 5 : ui32, handshake.name = "extui23"} : <i3> to <i10>
    %117 = extui %115#1 {handshake.bb = 5 : ui32, handshake.name = "extui24"} : <i3> to <i10>
    %118:4 = fork [4] %trueResult_8 {handshake.bb = 5 : ui32, handshake.name = "fork23"} : <i3>
    %119 = extui %118#0 {handshake.bb = 5 : ui32, handshake.name = "extui25"} : <i3> to <i10>
    %120 = extui %118#1 {handshake.bb = 5 : ui32, handshake.name = "extui26"} : <i3> to <i10>
    %121:4 = fork [4] %trueResult_10 {handshake.bb = 5 : ui32, handshake.name = "fork24"} : <i3>
    %122 = extui %121#0 {handshake.bb = 5 : ui32, handshake.name = "extui27"} : <i3> to <i10>
    %123 = extui %121#1 {handshake.bb = 5 : ui32, handshake.name = "extui28"} : <i3> to <i10>
    %124:2 = fork [2] %trueResult_12 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <i3>
    %125 = extui %124#0 {handshake.bb = 5 : ui32, handshake.name = "extui29"} : <i3> to <i10>
    %126 = extui %124#1 {handshake.bb = 5 : ui32, handshake.name = "extui30"} : <i3> to <i10>
    %127 = source {handshake.bb = 5 : ui32, handshake.name = "source5"} : <>
    %128 = constant %127 {handshake.bb = 5 : ui32, handshake.name = "constant19", value = 5 : i64} : <>, <i64>
    %129:2 = fork [2] %128 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i64>
    %130 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %131 = constant %130 {handshake.bb = 5 : ui32, handshake.name = "constant20", value = 6 : i64} : <>, <i64>
    %132:2 = fork [2] %131 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i64>
    %133 = source {handshake.bb = 5 : ui32, handshake.name = "source7"} : <>
    %134 = constant %133 {handshake.bb = 5 : ui32, handshake.name = "constant21", value = 4 : i64} : <>, <i64>
    %135:4 = fork [4] %134 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i64>
    %136 = source {handshake.bb = 5 : ui32, handshake.name = "source8"} : <>
    %137 = constant %136 {handshake.bb = 5 : ui32, handshake.name = "constant22", value = 3 : i64} : <>, <i64>
    %138:4 = fork [4] %137 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <i64>
    %139 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %140 = constant %139 {handshake.bb = 5 : ui32, handshake.name = "constant23", value = 2 : i64} : <>, <i64>
    %141:4 = fork [4] %140 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i64>
    %142 = extui %115#3 {handshake.bb = 5 : ui32, handshake.name = "extui4"} : <i3> to <i64>
    %143:5 = fork [5] %142 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i64>
    %144 = extui %118#3 {handshake.bb = 5 : ui32, handshake.name = "extui5"} : <i3> to <i64>
    %145:2 = fork [2] %144 {handshake.bb = 5 : ui32, handshake.name = "fork32"} : <i64>
    %146 = extui %121#3 {handshake.bb = 5 : ui32, handshake.name = "extui6"} : <i3> to <i64>
    %147 = shli %143#4, %141#3 {handshake.bb = 5 : ui32, handshake.name = "shli8"} : <i64>
    %148 = trunci %147 {handshake.bb = 5 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %149 = shli %143#3, %138#3 {handshake.bb = 5 : ui32, handshake.name = "shli9"} : <i64>
    %150 = trunci %149 {handshake.bb = 5 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %151 = addi %148, %150 {handshake.bb = 5 : ui32, handshake.name = "addi22"} : <i10>
    %152 = addi %116, %151 {handshake.bb = 5 : ui32, handshake.name = "addi23"} : <i10>
    %153 = shli %143#2, %135#3 {handshake.bb = 5 : ui32, handshake.name = "shli10"} : <i64>
    %154 = trunci %153 {handshake.bb = 5 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %155 = shli %143#1, %129#1 {handshake.bb = 5 : ui32, handshake.name = "shli11"} : <i64>
    %156 = trunci %155 {handshake.bb = 5 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %157 = shli %143#0, %132#1 {handshake.bb = 5 : ui32, handshake.name = "shli12"} : <i64>
    %158 = trunci %157 {handshake.bb = 5 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %159 = addi %156, %158 {handshake.bb = 5 : ui32, handshake.name = "addi24"} : <i10>
    %160 = addi %154, %159 {handshake.bb = 5 : ui32, handshake.name = "addi25"} : <i10>
    %161 = addi %152, %160 {handshake.bb = 5 : ui32, handshake.name = "addi26"} : <i10>
    %162 = shli %145#1, %138#2 {handshake.bb = 5 : ui32, handshake.name = "shli13"} : <i64>
    %163 = trunci %162 {handshake.bb = 5 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %164 = shli %145#0, %135#2 {handshake.bb = 5 : ui32, handshake.name = "shli14"} : <i64>
    %165 = trunci %164 {handshake.bb = 5 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %166 = addi %163, %165 {handshake.bb = 5 : ui32, handshake.name = "addi27"} : <i10>
    %167 = addi %119, %166 {handshake.bb = 5 : ui32, handshake.name = "addi28"} : <i10>
    %168 = shli %146, %141#2 {handshake.bb = 5 : ui32, handshake.name = "shli15"} : <i64>
    %169 = trunci %168 {handshake.bb = 5 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %170 = addi %122, %169 {handshake.bb = 5 : ui32, handshake.name = "addi29"} : <i10>
    %171 = addi %161, %167 {handshake.bb = 5 : ui32, handshake.name = "addi3"} : <i10>
    %172 = addi %170, %125 {handshake.bb = 5 : ui32, handshake.name = "addi4"} : <i10>
    %173 = addi %171, %172 {handshake.bb = 5 : ui32, handshake.name = "addi5"} : <i10>
    %addressResult_24, %dataResult_25 = load[%173] %outputs {handshake.bb = 5 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i10>, <i32>, <i10>, <i32>
    %174 = extui %115#2 {handshake.bb = 5 : ui32, handshake.name = "extui8"} : <i3> to <i64>
    %175:5 = fork [5] %174 {handshake.bb = 5 : ui32, handshake.name = "fork33"} : <i64>
    %176 = extui %118#2 {handshake.bb = 5 : ui32, handshake.name = "extui9"} : <i3> to <i64>
    %177:2 = fork [2] %176 {handshake.bb = 5 : ui32, handshake.name = "fork34"} : <i64>
    %178 = extui %121#2 {handshake.bb = 5 : ui32, handshake.name = "extui10"} : <i3> to <i64>
    %179 = shli %175#4, %141#1 {handshake.bb = 5 : ui32, handshake.name = "shli16"} : <i64>
    %180 = trunci %179 {handshake.bb = 5 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %181 = shli %175#3, %138#1 {handshake.bb = 5 : ui32, handshake.name = "shli17"} : <i64>
    %182 = trunci %181 {handshake.bb = 5 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %183 = addi %180, %182 {handshake.bb = 5 : ui32, handshake.name = "addi30"} : <i10>
    %184 = addi %117, %183 {handshake.bb = 5 : ui32, handshake.name = "addi31"} : <i10>
    %185 = shli %175#2, %135#1 {handshake.bb = 5 : ui32, handshake.name = "shli18"} : <i64>
    %186 = trunci %185 {handshake.bb = 5 : ui32, handshake.name = "trunci18"} : <i64> to <i10>
    %187 = shli %175#1, %129#0 {handshake.bb = 5 : ui32, handshake.name = "shli19"} : <i64>
    %188 = trunci %187 {handshake.bb = 5 : ui32, handshake.name = "trunci19"} : <i64> to <i10>
    %189 = shli %175#0, %132#0 {handshake.bb = 5 : ui32, handshake.name = "shli20"} : <i64>
    %190 = trunci %189 {handshake.bb = 5 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %191 = addi %188, %190 {handshake.bb = 5 : ui32, handshake.name = "addi32"} : <i10>
    %192 = addi %186, %191 {handshake.bb = 5 : ui32, handshake.name = "addi33"} : <i10>
    %193 = addi %184, %192 {handshake.bb = 5 : ui32, handshake.name = "addi34"} : <i10>
    %194 = shli %177#1, %138#0 {handshake.bb = 5 : ui32, handshake.name = "shli21"} : <i64>
    %195 = trunci %194 {handshake.bb = 5 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %196 = shli %177#0, %135#0 {handshake.bb = 5 : ui32, handshake.name = "shli22"} : <i64>
    %197 = trunci %196 {handshake.bb = 5 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %198 = addi %195, %197 {handshake.bb = 5 : ui32, handshake.name = "addi35"} : <i10>
    %199 = addi %120, %198 {handshake.bb = 5 : ui32, handshake.name = "addi36"} : <i10>
    %200 = shli %178, %141#0 {handshake.bb = 5 : ui32, handshake.name = "shli23"} : <i64>
    %201 = trunci %200 {handshake.bb = 5 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %202 = addi %123, %201 {handshake.bb = 5 : ui32, handshake.name = "addi37"} : <i10>
    %203 = addi %193, %199 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i10>
    %204 = addi %202, %126 {handshake.bb = 5 : ui32, handshake.name = "addi7"} : <i10>
    %205 = addi %203, %204 {handshake.bb = 5 : ui32, handshake.name = "addi8"} : <i10>
    %addressResult_26, %dataResult_27 = load[%205] %outputs_0#1 {handshake.bb = 5 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %206 = addi %dataResult_25, %dataResult_27 {handshake.bb = 5 : ui32, handshake.name = "addi9"} : <i32>
    %207 = extui %falseResult_13 {handshake.bb = 6 : ui32, handshake.name = "extui31"} : <i3> to <i4>
    %208 = constant %210 {handshake.bb = 6 : ui32, handshake.name = "constant5", value = 1 : i4} : <>, <i4>
    %209 = source {handshake.bb = 6 : ui32, handshake.name = "source10"} : <>
    %210 = source {handshake.bb = 6 : ui32, handshake.name = "source11"} : <>
    %211 = buffer %207, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer21"} : <i4>
    %212 = addi %211, %208 {handshake.bb = 6 : ui32, handshake.name = "addi10"} : <i4>
    %213:2 = fork [2] %212 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i4>
    %214 = trunci %213#0 {handshake.bb = 6 : ui32, handshake.name = "trunci24"} : <i4> to <i3>
    %215 = constant %209 {handshake.bb = 6 : ui32, handshake.name = "constant6", value = 5 : i4} : <>, <i4>
    %216 = cmpi ult, %213#1, %215 {handshake.bb = 6 : ui32, handshake.name = "cmpi1"} : <i4>
    %217:9 = fork [9] %216 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %217#0, %214 {handshake.bb = 6 : ui32, handshake.name = "cond_br14"} : <i1>, <i3>
    sink %falseResult_29 {handshake.name = "sink6"} : <i3>
    %trueResult_30, %falseResult_31 = cond_br %217#7, %falseResult_17 {handshake.bb = 6 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %trueResult_32, %falseResult_33 = cond_br %217#2, %falseResult {handshake.bb = 6 : ui32, handshake.name = "cond_br16"} : <i1>, <i3>
    %218 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer20"} : <i3>
    %trueResult_34, %falseResult_35 = cond_br %217#1, %218 {handshake.bb = 6 : ui32, handshake.name = "cond_br17"} : <i1>, <i3>
    %trueResult_36, %falseResult_37 = cond_br %217#4, %falseResult_9 {handshake.bb = 6 : ui32, handshake.name = "cond_br18"} : <i1>, <i3>
    %trueResult_38, %falseResult_39 = cond_br %217#3, %falseResult_21 {handshake.bb = 6 : ui32, handshake.name = "cond_br19"} : <i1>, <i3>
    %trueResult_40, %falseResult_41 = cond_br %217#6, %falseResult_11 {handshake.bb = 6 : ui32, handshake.name = "cond_br20"} : <i1>, <i3>
    %trueResult_42, %falseResult_43 = cond_br %217#5, %falseResult_23 {handshake.bb = 6 : ui32, handshake.name = "cond_br21"} : <i1>, <i3>
    sink %falseResult_43 {handshake.name = "sink7"} : <i3>
    %trueResult_44, %falseResult_45 = cond_br %217#8, %falseResult_15 {handshake.bb = 6 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %219 = extui %falseResult_41 {handshake.bb = 7 : ui32, handshake.name = "extui32"} : <i3> to <i4>
    %220 = constant %222 {handshake.bb = 7 : ui32, handshake.name = "constant7", value = 1 : i4} : <>, <i4>
    %221 = source {handshake.bb = 7 : ui32, handshake.name = "source12"} : <>
    %222 = source {handshake.bb = 7 : ui32, handshake.name = "source13"} : <>
    %223 = addi %219, %220 {handshake.bb = 7 : ui32, handshake.name = "addi11"} : <i4>
    %224:2 = fork [2] %223 {handshake.bb = 7 : ui32, handshake.name = "fork37"} : <i4>
    %225 = trunci %224#0 {handshake.bb = 7 : ui32, handshake.name = "trunci25"} : <i4> to <i3>
    %226 = constant %221 {handshake.bb = 7 : ui32, handshake.name = "constant8", value = 5 : i4} : <>, <i4>
    %227 = cmpi ult, %224#1, %226 {handshake.bb = 7 : ui32, handshake.name = "cmpi2"} : <i4>
    %228:7 = fork [7] %227 {handshake.bb = 7 : ui32, handshake.name = "fork38"} : <i1>
    %trueResult_46, %falseResult_47 = cond_br %228#0, %225 {handshake.bb = 7 : ui32, handshake.name = "cond_br23"} : <i1>, <i3>
    sink %falseResult_47 {handshake.name = "sink9"} : <i3>
    %trueResult_48, %falseResult_49 = cond_br %228#5, %falseResult_31 {handshake.bb = 7 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    %trueResult_50, %falseResult_51 = cond_br %228#2, %falseResult_33 {handshake.bb = 7 : ui32, handshake.name = "cond_br25"} : <i1>, <i3>
    %trueResult_52, %falseResult_53 = cond_br %228#1, %falseResult_35 {handshake.bb = 7 : ui32, handshake.name = "cond_br26"} : <i1>, <i3>
    %trueResult_54, %falseResult_55 = cond_br %228#4, %falseResult_37 {handshake.bb = 7 : ui32, handshake.name = "cond_br27"} : <i1>, <i3>
    %trueResult_56, %falseResult_57 = cond_br %228#3, %falseResult_39 {handshake.bb = 7 : ui32, handshake.name = "cond_br28"} : <i1>, <i3>
    sink %falseResult_57 {handshake.name = "sink10"} : <i3>
    %trueResult_58, %falseResult_59 = cond_br %228#6, %falseResult_45 {handshake.bb = 7 : ui32, handshake.name = "cond_br29"} : <i1>, <>
    %229 = extui %falseResult_55 {handshake.bb = 8 : ui32, handshake.name = "extui33"} : <i3> to <i4>
    %230 = constant %232 {handshake.bb = 8 : ui32, handshake.name = "constant9", value = 1 : i4} : <>, <i4>
    %231 = source {handshake.bb = 8 : ui32, handshake.name = "source14"} : <>
    %232 = source {handshake.bb = 8 : ui32, handshake.name = "source15"} : <>
    %233 = addi %229, %230 {handshake.bb = 8 : ui32, handshake.name = "addi12"} : <i4>
    %234:2 = fork [2] %233 {handshake.bb = 8 : ui32, handshake.name = "fork39"} : <i4>
    %235 = trunci %234#0 {handshake.bb = 8 : ui32, handshake.name = "trunci26"} : <i4> to <i3>
    %236 = constant %231 {handshake.bb = 8 : ui32, handshake.name = "constant10", value = 5 : i4} : <>, <i4>
    %237 = cmpi ult, %234#1, %236 {handshake.bb = 8 : ui32, handshake.name = "cmpi3"} : <i4>
    %238 = buffer %237, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer24"} : <i1>
    %239:5 = fork [5] %238 {handshake.bb = 8 : ui32, handshake.name = "fork40"} : <i1>
    %trueResult_60, %falseResult_61 = cond_br %239#0, %235 {handshake.bb = 8 : ui32, handshake.name = "cond_br30"} : <i1>, <i3>
    sink %falseResult_61 {handshake.name = "sink12"} : <i3>
    %240 = buffer %falseResult_49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer22"} : <i32>
    %trueResult_62, %falseResult_63 = cond_br %239#3, %240 {handshake.bb = 8 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    %trueResult_64, %falseResult_65 = cond_br %239#2, %falseResult_51 {handshake.bb = 8 : ui32, handshake.name = "cond_br32"} : <i1>, <i3>
    %trueResult_66, %falseResult_67 = cond_br %239#1, %falseResult_53 {handshake.bb = 8 : ui32, handshake.name = "cond_br33"} : <i1>, <i3>
    sink %falseResult_67 {handshake.name = "sink13"} : <i3>
    %241 = buffer %falseResult_59, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer23"} : <>
    %242 = buffer %239#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer25"} : <i1>
    %trueResult_68, %falseResult_69 = cond_br %242, %241 {handshake.bb = 8 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %243 = extui %falseResult_65 {handshake.bb = 9 : ui32, handshake.name = "extui34"} : <i3> to <i4>
    %244 = constant %247 {handshake.bb = 9 : ui32, handshake.name = "constant33", value = 1 : i4} : <>, <i4>
    %245:2 = fork [2] %falseResult_69 {handshake.bb = 9 : ui32, handshake.name = "fork41"} : <>
    %246 = source {handshake.bb = 9 : ui32, handshake.name = "source16"} : <>
    %247 = source {handshake.bb = 9 : ui32, handshake.name = "source17"} : <>
    %248 = buffer %243, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer27"} : <i4>
    %249 = addi %248, %244 {handshake.bb = 9 : ui32, handshake.name = "addi13"} : <i4>
    %250:2 = fork [2] %249 {handshake.bb = 9 : ui32, handshake.name = "fork42"} : <i4>
    %251 = trunci %250#0 {handshake.bb = 9 : ui32, handshake.name = "trunci27"} : <i4> to <i3>
    %252 = constant %246 {handshake.bb = 9 : ui32, handshake.name = "constant34", value = 5 : i4} : <>, <i4>
    %253 = cmpi ult, %250#1, %252 {handshake.bb = 9 : ui32, handshake.name = "cmpi4"} : <i4>
    %254:4 = fork [4] %253 {handshake.bb = 9 : ui32, handshake.name = "fork43"} : <i1>
    %trueResult_70, %falseResult_71 = cond_br %254#0, %251 {handshake.bb = 9 : ui32, handshake.name = "cond_br35"} : <i1>, <i3>
    sink %falseResult_71 {handshake.name = "sink15"} : <i3>
    %255 = buffer %falseResult_63, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer26"} : <i32>
    %trueResult_72, %falseResult_73 = cond_br %254#1, %255 {handshake.bb = 9 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    sink %falseResult_73 {handshake.name = "sink16"} : <i32>
    %trueResult_74, %falseResult_75 = cond_br %254#2, %245#1 {handshake.bb = 9 : ui32, handshake.name = "cond_br37"} : <i1>, <>
    %256 = constant %245#0 {handshake.bb = 9 : ui32, handshake.name = "constant35", value = true} : <>, <i1>
    %trueResult_76, %falseResult_77 = cond_br %254#3, %256 {handshake.bb = 9 : ui32, handshake.name = "cond_br38"} : <i1>, <i1>
    sink %trueResult_76 {handshake.name = "sink17"} : <i1>
    %257 = extsi %falseResult_77 {handshake.bb = 9 : ui32, handshake.name = "extsi0"} : <i1> to <i32>
    %258 = mux %index_79 [%206, %257] {handshake.bb = 10 : ui32, handshake.name = "mux20"} : <i1>, [<i32>, <i32>] to <i32>
    %result_78, %index_79 = control_merge [%trueResult_14, %falseResult_75]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %259:2 = fork [2] %result_78 {handshake.bb = 10 : ui32, handshake.name = "fork44"} : <>
    end {handshake.bb = 10 : ui32, handshake.name = "end0"} %258, %memEnd_1, %memEnd, %0#1 : <i32>, <>, <>, <>
  }
}

