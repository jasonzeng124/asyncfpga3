module {
  handshake.func @ns_search(%arg0: !handshake.channel<i32>, %arg1: memref<625xi32>, %arg2: memref<625xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["x", "keys", "answer", "keys_start", "answer_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [6 : ui32, 4 : ui32], "1" = [4 : ui32, 6 : ui32, 7 : ui32, 3 : ui32], "2" = [3 : ui32, 4 : ui32, 6 : ui32, 7 : ui32, 8 : ui32, 2 : ui32], "3" = [2 : ui32, 3 : ui32, 4 : ui32, 6 : ui32, 7 : ui32, 8 : ui32, 9 : ui32, 1 : ui32]}>, resNames = ["out0", "keys_end", "answer_end", "end"]} {
    %0:3 = fork [3] %arg5 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs, %memEnd = mem_controller[%arg2 : memref<625xi32>] %arg4 (%addressResult_24) %378#1 {connectedBlocks = [5 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller2"} :    (!handshake.channel<i10>) -> !handshake.channel<i32>
    %outputs_0:2, %memEnd_1 = mem_controller[%arg1 : memref<625xi32>] %arg3 (%addressResult, %addressResult_26) %378#0 {connectedBlocks = [4 : i32, 5 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i10>, !handshake.channel<i10>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui12"} : <i1> to <i3>
    %3 = mux %8#0 [%2, %trueResult_70] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i3>, <i3>] to <i3>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer117"} : <i3>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer118"} : <i3>
    %6:2 = fork [2] %5 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i3>
    %7 = mux %8#1 [%arg0, %trueResult_72] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%0#2, %trueResult_74]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %8:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %9 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer119"} : <>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer120"} : <>
    %11:2 = fork [2] %10 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <>
    %12 = constant %11#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %13 = extui %12 {handshake.bb = 2 : ui32, handshake.name = "extui13"} : <i1> to <i3>
    %14 = mux %25#2 [%13, %trueResult_60] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %15:2 = fork [2] %14 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i3>
    %16 = buffer %7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer121"} : <i32>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer122"} : <i32>
    %18 = mux %25#3 [%17, %trueResult_62] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %19 = mux %25#1 [%6#1, %trueResult_64] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i3>, <i3>] to <i3>
    %20 = buffer %trueResult_66, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer115"} : <i3>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer116"} : <i3>
    %22 = mux %25#0 [%6#0, %21] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i3>, <i3>] to <i3>
    %result_2, %index_3 = control_merge [%11#1, %trueResult_68]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %23 = buffer %index_3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer99"} : <i1>
    %24 = buffer %23, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer100"} : <i1>
    %25:4 = fork [4] %24 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i1>
    %26:2 = fork [2] %result_2 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <>
    %27 = buffer %26#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer101"} : <>
    %28 = constant %27 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %29 = extui %28 {handshake.bb = 3 : ui32, handshake.name = "extui14"} : <i1> to <i3>
    %30 = buffer %trueResult_46, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer94"} : <i3>
    %31 = mux %45#4 [%29, %30] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i3>, <i3>] to <i3>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer62"} : <i3>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer63"} : <i3>
    %34:2 = fork [2] %33 {handshake.bb = 3 : ui32, handshake.name = "fork7"} : <i3>
    %35 = mux %45#5 [%18, %trueResult_48] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %36 = mux %45#1 [%19, %trueResult_50] {handshake.bb = 3 : ui32, handshake.name = "mux8"} : <i1>, [<i3>, <i3>] to <i3>
    %37 = mux %45#0 [%22, %trueResult_52] {handshake.bb = 3 : ui32, handshake.name = "mux9"} : <i1>, [<i3>, <i3>] to <i3>
    %38 = buffer %trueResult_54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer95"} : <i3>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer96"} : <i3>
    %40 = mux %45#3 [%15#1, %39] {handshake.bb = 3 : ui32, handshake.name = "mux10"} : <i1>, [<i3>, <i3>] to <i3>
    %41 = mux %45#2 [%15#0, %trueResult_56] {handshake.bb = 3 : ui32, handshake.name = "mux11"} : <i1>, [<i3>, <i3>] to <i3>
    %42 = buffer %trueResult_58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer97"} : <>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer98"} : <>
    %44 = buffer %26#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer102"} : <>
    %result_4, %index_5 = control_merge [%44, %43]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %45:6 = fork [6] %index_5 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i1>
    %46 = buffer %result_4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer70"} : <>
    %47:2 = fork [2] %46 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <>
    %48 = constant %47#0 {handshake.bb = 3 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %49 = extui %48 {handshake.bb = 4 : ui32, handshake.name = "extui15"} : <i1> to <i3>
    %50 = buffer %36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer64"} : <i3>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer65"} : <i3>
    %52 = buffer %37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer66"} : <i3>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer67"} : <i3>
    %54 = buffer %41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer68"} : <i3>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer69"} : <i3>
    %56 = mux %98#6 [%49, %trueResult_28] {handshake.bb = 4 : ui32, handshake.name = "mux12"} : <i1>, [<i3>, <i3>] to <i3>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer0"} : <i3>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer1"} : <i3>
    %59:2 = fork [2] %58 {handshake.bb = 4 : ui32, handshake.name = "fork10"} : <i3>
    %60 = extui %59#0 {handshake.bb = 4 : ui32, handshake.name = "extui16"} : <i3> to <i10>
    %61 = buffer %35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer71"} : <i32>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer72"} : <i32>
    %63 = mux %98#7 [%62, %trueResult_30] {handshake.bb = 4 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %64 = buffer %63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer3"} : <i32>
    %65 = buffer %64, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer4"} : <i32>
    %66:2 = fork [2] %65 {handshake.bb = 4 : ui32, handshake.name = "fork11"} : <i32>
    %67 = buffer %98#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer22"} : <i1>
    %68 = mux %67 [%51, %trueResult_32] {handshake.bb = 4 : ui32, handshake.name = "mux14"} : <i1>, [<i3>, <i3>] to <i3>
    %69 = mux %98#0 [%53, %trueResult_34] {handshake.bb = 4 : ui32, handshake.name = "mux15"} : <i1>, [<i3>, <i3>] to <i3>
    %70 = buffer %69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer8"} : <i3>
    %71 = buffer %70, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer9"} : <i3>
    %72:3 = fork [3] %71 {handshake.bb = 4 : ui32, handshake.name = "fork12"} : <i3>
    %73 = buffer %72#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer10"} : <i3>
    %74 = extui %73 {handshake.bb = 4 : ui32, handshake.name = "extui17"} : <i3> to <i10>
    %75 = extui %72#2 {handshake.bb = 4 : ui32, handshake.name = "extui18"} : <i3> to <i64>
    %76:5 = fork [5] %75 {handshake.bb = 4 : ui32, handshake.name = "fork13"} : <i64>
    %77 = buffer %40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer73"} : <i3>
    %78 = buffer %77, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer74"} : <i3>
    %79 = mux %98#3 [%78, %trueResult_36] {handshake.bb = 4 : ui32, handshake.name = "mux16"} : <i1>, [<i3>, <i3>] to <i3>
    %80 = buffer %98#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer23"} : <i1>
    %81 = buffer %trueResult_38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer60"} : <i3>
    %82 = buffer %81, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer61"} : <i3>
    %83 = mux %80 [%55, %82] {handshake.bb = 4 : ui32, handshake.name = "mux17"} : <i1>, [<i3>, <i3>] to <i3>
    %84 = buffer %83, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer13"} : <i3>
    %85 = buffer %84, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer14"} : <i3>
    %86:3 = fork [3] %85 {handshake.bb = 4 : ui32, handshake.name = "fork14"} : <i3>
    %87 = buffer %86#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer15"} : <i3>
    %88 = extui %87 {handshake.bb = 4 : ui32, handshake.name = "extui19"} : <i3> to <i10>
    %89 = extui %86#2 {handshake.bb = 4 : ui32, handshake.name = "extui20"} : <i3> to <i64>
    %90:2 = fork [2] %89 {handshake.bb = 4 : ui32, handshake.name = "fork15"} : <i64>
    %91 = mux %98#5 [%34#1, %trueResult_40] {handshake.bb = 4 : ui32, handshake.name = "mux18"} : <i1>, [<i3>, <i3>] to <i3>
    %92 = mux %98#4 [%34#0, %trueResult_42] {handshake.bb = 4 : ui32, handshake.name = "mux19"} : <i1>, [<i3>, <i3>] to <i3>
    %93 = buffer %92, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer18"} : <i3>
    %94 = buffer %93, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer19"} : <i3>
    %95:3 = fork [3] %94 {handshake.bb = 4 : ui32, handshake.name = "fork16"} : <i3>
    %96 = extui %95#0 {handshake.bb = 4 : ui32, handshake.name = "extui21"} : <i3> to <i10>
    %97 = extui %95#2 {handshake.bb = 4 : ui32, handshake.name = "extui22"} : <i3> to <i64>
    %result_6, %index_7 = control_merge [%47#1, %trueResult_44]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %98:8 = fork [8] %index_7 {handshake.bb = 4 : ui32, handshake.name = "fork17"} : <i1>
    %99 = source {handshake.bb = 4 : ui32, handshake.name = "source0"} : <>
    %100 = constant %99 {handshake.bb = 4 : ui32, handshake.name = "constant14", value = 5 : i64} : <>, <i64>
    %101 = source {handshake.bb = 4 : ui32, handshake.name = "source1"} : <>
    %102 = constant %101 {handshake.bb = 4 : ui32, handshake.name = "constant15", value = 6 : i64} : <>, <i64>
    %103 = source {handshake.bb = 4 : ui32, handshake.name = "source2"} : <>
    %104 = constant %103 {handshake.bb = 4 : ui32, handshake.name = "constant16", value = 4 : i64} : <>, <i64>
    %105:2 = fork [2] %104 {handshake.bb = 4 : ui32, handshake.name = "fork18"} : <i64>
    %106 = source {handshake.bb = 4 : ui32, handshake.name = "source3"} : <>
    %107 = constant %106 {handshake.bb = 4 : ui32, handshake.name = "constant17", value = 3 : i64} : <>, <i64>
    %108:2 = fork [2] %107 {handshake.bb = 4 : ui32, handshake.name = "fork19"} : <i64>
    %109 = source {handshake.bb = 4 : ui32, handshake.name = "source4"} : <>
    %110 = constant %109 {handshake.bb = 4 : ui32, handshake.name = "constant18", value = 2 : i64} : <>, <i64>
    %111:2 = fork [2] %110 {handshake.bb = 4 : ui32, handshake.name = "fork20"} : <i64>
    %112 = shli %76#0, %111#1 {handshake.bb = 4 : ui32, handshake.name = "shli0"} : <i64>
    %113 = trunci %112 {handshake.bb = 4 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %114 = shli %76#1, %108#1 {handshake.bb = 4 : ui32, handshake.name = "shli1"} : <i64>
    %115 = trunci %114 {handshake.bb = 4 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %116 = addi %113, %115 {handshake.bb = 4 : ui32, handshake.name = "addi14"} : <i10>
    %117 = buffer %116, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer25"} : <i10>
    %118 = buffer %117, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer26"} : <i10>
    %119 = addi %74, %118 {handshake.bb = 4 : ui32, handshake.name = "addi15"} : <i10>
    %120 = shli %76#2, %105#1 {handshake.bb = 4 : ui32, handshake.name = "shli2"} : <i64>
    %121 = buffer %120, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer27"} : <i64>
    %122 = trunci %121 {handshake.bb = 4 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %123 = shli %76#3, %100 {handshake.bb = 4 : ui32, handshake.name = "shli3"} : <i64>
    %124 = trunci %123 {handshake.bb = 4 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %125 = shli %76#4, %102 {handshake.bb = 4 : ui32, handshake.name = "shli4"} : <i64>
    %126 = trunci %125 {handshake.bb = 4 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %127 = addi %124, %126 {handshake.bb = 4 : ui32, handshake.name = "addi16"} : <i10>
    %128 = buffer %127, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer28"} : <i10>
    %129 = buffer %128, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer29"} : <i10>
    %130 = addi %122, %129 {handshake.bb = 4 : ui32, handshake.name = "addi17"} : <i10>
    %131 = addi %119, %130 {handshake.bb = 4 : ui32, handshake.name = "addi18"} : <i10>
    %132 = shli %90#0, %108#0 {handshake.bb = 4 : ui32, handshake.name = "shli5"} : <i64>
    %133 = trunci %132 {handshake.bb = 4 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %134 = shli %90#1, %105#0 {handshake.bb = 4 : ui32, handshake.name = "shli6"} : <i64>
    %135 = trunci %134 {handshake.bb = 4 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %136 = addi %133, %135 {handshake.bb = 4 : ui32, handshake.name = "addi19"} : <i10>
    %137 = buffer %136, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer30"} : <i10>
    %138 = buffer %137, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer31"} : <i10>
    %139 = addi %88, %138 {handshake.bb = 4 : ui32, handshake.name = "addi20"} : <i10>
    %140 = buffer %111#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer24"} : <i64>
    %141 = shli %97, %140 {handshake.bb = 4 : ui32, handshake.name = "shli7"} : <i64>
    %142 = trunci %141 {handshake.bb = 4 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %143 = addi %96, %142 {handshake.bb = 4 : ui32, handshake.name = "addi21"} : <i10>
    %144 = addi %131, %139 {handshake.bb = 4 : ui32, handshake.name = "addi0"} : <i10>
    %145 = addi %143, %60 {handshake.bb = 4 : ui32, handshake.name = "addi1"} : <i10>
    %146 = buffer %144, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer32"} : <i10>
    %147 = buffer %146, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer33"} : <i10>
    %148 = addi %147, %145 {handshake.bb = 4 : ui32, handshake.name = "addi2"} : <i10>
    %addressResult, %dataResult = load[%148] %outputs_0#0 {handshake.bb = 4 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %149 = buffer %dataResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer34"} : <i32>
    %150 = cmpi eq, %149, %66#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi0"} : <i32>
    %151 = buffer %150, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer35"} : <i1>
    %152 = buffer %151, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer36"} : <i1>
    %153:9 = fork [9] %152 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i1>
    %154 = buffer %68, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer6"} : <i3>
    %155 = buffer %154, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer7"} : <i3>
    %trueResult, %falseResult = cond_br %153#1, %155 {handshake.bb = 4 : ui32, handshake.name = "cond_br5"} : <i1>, <i3>
    %156 = buffer %79, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer12"} : <i3>
    %trueResult_8, %falseResult_9 = cond_br %153#3, %156 {handshake.bb = 4 : ui32, handshake.name = "cond_br6"} : <i1>, <i3>
    %157 = buffer %91, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer17"} : <i3>
    %trueResult_10, %falseResult_11 = cond_br %153#5, %157 {handshake.bb = 4 : ui32, handshake.name = "cond_br7"} : <i1>, <i3>
    %158 = buffer %59#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer2"} : <i3>
    %trueResult_12, %falseResult_13 = cond_br %153#6, %158 {handshake.bb = 4 : ui32, handshake.name = "cond_br8"} : <i1>, <i3>
    %159 = buffer %result_6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer21"} : <>
    %trueResult_14, %falseResult_15 = cond_br %153#8, %159 {handshake.bb = 4 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %160 = buffer %66#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer5"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %153#7, %160 {handshake.bb = 4 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    sink %trueResult_16 {handshake.name = "sink0"} : <i32>
    %161 = buffer %72#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer11"} : <i3>
    %trueResult_18, %falseResult_19 = cond_br %153#0, %161 {handshake.bb = 4 : ui32, handshake.name = "cond_br11"} : <i1>, <i3>
    sink %trueResult_18 {handshake.name = "sink1"} : <i3>
    %162 = buffer %86#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer16"} : <i3>
    %trueResult_20, %falseResult_21 = cond_br %153#2, %162 {handshake.bb = 4 : ui32, handshake.name = "cond_br12"} : <i1>, <i3>
    sink %trueResult_20 {handshake.name = "sink2"} : <i3>
    %163 = buffer %95#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer20"} : <i3>
    %trueResult_22, %falseResult_23 = cond_br %153#4, %163 {handshake.bb = 4 : ui32, handshake.name = "cond_br13"} : <i1>, <i3>
    sink %trueResult_22 {handshake.name = "sink3"} : <i3>
    %164:4 = fork [4] %trueResult {handshake.bb = 5 : ui32, handshake.name = "fork22"} : <i3>
    %165 = extui %164#0 {handshake.bb = 5 : ui32, handshake.name = "extui23"} : <i3> to <i10>
    %166 = extui %164#1 {handshake.bb = 5 : ui32, handshake.name = "extui24"} : <i3> to <i10>
    %167 = buffer %trueResult_8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer131"} : <i3>
    %168:4 = fork [4] %167 {handshake.bb = 5 : ui32, handshake.name = "fork23"} : <i3>
    %169 = extui %168#0 {handshake.bb = 5 : ui32, handshake.name = "extui25"} : <i3> to <i10>
    %170 = extui %168#1 {handshake.bb = 5 : ui32, handshake.name = "extui26"} : <i3> to <i10>
    %171 = buffer %trueResult_10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer132"} : <i3>
    %172:4 = fork [4] %171 {handshake.bb = 5 : ui32, handshake.name = "fork24"} : <i3>
    %173 = extui %172#0 {handshake.bb = 5 : ui32, handshake.name = "extui27"} : <i3> to <i10>
    %174 = extui %172#1 {handshake.bb = 5 : ui32, handshake.name = "extui28"} : <i3> to <i10>
    %175:2 = fork [2] %trueResult_12 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <i3>
    %176 = extui %175#0 {handshake.bb = 5 : ui32, handshake.name = "extui29"} : <i3> to <i10>
    %177 = extui %175#1 {handshake.bb = 5 : ui32, handshake.name = "extui30"} : <i3> to <i10>
    %178 = source {handshake.bb = 5 : ui32, handshake.name = "source5"} : <>
    %179 = constant %178 {handshake.bb = 5 : ui32, handshake.name = "constant19", value = 5 : i64} : <>, <i64>
    %180:2 = fork [2] %179 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i64>
    %181 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %182 = constant %181 {handshake.bb = 5 : ui32, handshake.name = "constant20", value = 6 : i64} : <>, <i64>
    %183:2 = fork [2] %182 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i64>
    %184 = source {handshake.bb = 5 : ui32, handshake.name = "source7"} : <>
    %185 = constant %184 {handshake.bb = 5 : ui32, handshake.name = "constant21", value = 4 : i64} : <>, <i64>
    %186:4 = fork [4] %185 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i64>
    %187 = source {handshake.bb = 5 : ui32, handshake.name = "source8"} : <>
    %188 = constant %187 {handshake.bb = 5 : ui32, handshake.name = "constant22", value = 3 : i64} : <>, <i64>
    %189:4 = fork [4] %188 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <i64>
    %190 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %191 = constant %190 {handshake.bb = 5 : ui32, handshake.name = "constant23", value = 2 : i64} : <>, <i64>
    %192:4 = fork [4] %191 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i64>
    %193 = extui %164#3 {handshake.bb = 5 : ui32, handshake.name = "extui4"} : <i3> to <i64>
    %194 = buffer %193, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer133"} : <i64>
    %195:5 = fork [5] %194 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i64>
    %196 = extui %168#3 {handshake.bb = 5 : ui32, handshake.name = "extui5"} : <i3> to <i64>
    %197:2 = fork [2] %196 {handshake.bb = 5 : ui32, handshake.name = "fork32"} : <i64>
    %198 = extui %172#3 {handshake.bb = 5 : ui32, handshake.name = "extui6"} : <i3> to <i64>
    %199 = shli %195#4, %192#3 {handshake.bb = 5 : ui32, handshake.name = "shli8"} : <i64>
    %200 = trunci %199 {handshake.bb = 5 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %201 = shli %195#3, %189#3 {handshake.bb = 5 : ui32, handshake.name = "shli9"} : <i64>
    %202 = trunci %201 {handshake.bb = 5 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %203 = addi %200, %202 {handshake.bb = 5 : ui32, handshake.name = "addi22"} : <i10>
    %204 = addi %165, %203 {handshake.bb = 5 : ui32, handshake.name = "addi23"} : <i10>
    %205 = shli %195#2, %186#3 {handshake.bb = 5 : ui32, handshake.name = "shli10"} : <i64>
    %206 = trunci %205 {handshake.bb = 5 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %207 = shli %195#1, %180#1 {handshake.bb = 5 : ui32, handshake.name = "shli11"} : <i64>
    %208 = trunci %207 {handshake.bb = 5 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %209 = shli %195#0, %183#1 {handshake.bb = 5 : ui32, handshake.name = "shli12"} : <i64>
    %210 = trunci %209 {handshake.bb = 5 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %211 = addi %208, %210 {handshake.bb = 5 : ui32, handshake.name = "addi24"} : <i10>
    %212 = addi %206, %211 {handshake.bb = 5 : ui32, handshake.name = "addi25"} : <i10>
    %213 = buffer %204, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer134"} : <i10>
    %214 = buffer %212, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer135"} : <i10>
    %215 = addi %213, %214 {handshake.bb = 5 : ui32, handshake.name = "addi26"} : <i10>
    %216 = shli %197#1, %189#2 {handshake.bb = 5 : ui32, handshake.name = "shli13"} : <i64>
    %217 = trunci %216 {handshake.bb = 5 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %218 = shli %197#0, %186#2 {handshake.bb = 5 : ui32, handshake.name = "shli14"} : <i64>
    %219 = trunci %218 {handshake.bb = 5 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %220 = addi %217, %219 {handshake.bb = 5 : ui32, handshake.name = "addi27"} : <i10>
    %221 = addi %169, %220 {handshake.bb = 5 : ui32, handshake.name = "addi28"} : <i10>
    %222 = shli %198, %192#2 {handshake.bb = 5 : ui32, handshake.name = "shli15"} : <i64>
    %223 = trunci %222 {handshake.bb = 5 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %224 = addi %173, %223 {handshake.bb = 5 : ui32, handshake.name = "addi29"} : <i10>
    %225 = buffer %221, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer136"} : <i10>
    %226 = addi %215, %225 {handshake.bb = 5 : ui32, handshake.name = "addi3"} : <i10>
    %227 = addi %224, %176 {handshake.bb = 5 : ui32, handshake.name = "addi4"} : <i10>
    %228 = buffer %226, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer137"} : <i10>
    %229 = buffer %227, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer138"} : <i10>
    %230 = addi %228, %229 {handshake.bb = 5 : ui32, handshake.name = "addi5"} : <i10>
    %231 = buffer %230, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer139"} : <i10>
    %addressResult_24, %dataResult_25 = load[%231] %outputs {handshake.bb = 5 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i10>, <i32>, <i10>, <i32>
    %232 = extui %164#2 {handshake.bb = 5 : ui32, handshake.name = "extui8"} : <i3> to <i64>
    %233 = buffer %232, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer140"} : <i64>
    %234:5 = fork [5] %233 {handshake.bb = 5 : ui32, handshake.name = "fork33"} : <i64>
    %235 = extui %168#2 {handshake.bb = 5 : ui32, handshake.name = "extui9"} : <i3> to <i64>
    %236:2 = fork [2] %235 {handshake.bb = 5 : ui32, handshake.name = "fork34"} : <i64>
    %237 = extui %172#2 {handshake.bb = 5 : ui32, handshake.name = "extui10"} : <i3> to <i64>
    %238 = shli %234#4, %192#1 {handshake.bb = 5 : ui32, handshake.name = "shli16"} : <i64>
    %239 = trunci %238 {handshake.bb = 5 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %240 = shli %234#3, %189#1 {handshake.bb = 5 : ui32, handshake.name = "shli17"} : <i64>
    %241 = trunci %240 {handshake.bb = 5 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %242 = addi %239, %241 {handshake.bb = 5 : ui32, handshake.name = "addi30"} : <i10>
    %243 = addi %166, %242 {handshake.bb = 5 : ui32, handshake.name = "addi31"} : <i10>
    %244 = shli %234#2, %186#1 {handshake.bb = 5 : ui32, handshake.name = "shli18"} : <i64>
    %245 = trunci %244 {handshake.bb = 5 : ui32, handshake.name = "trunci18"} : <i64> to <i10>
    %246 = shli %234#1, %180#0 {handshake.bb = 5 : ui32, handshake.name = "shli19"} : <i64>
    %247 = trunci %246 {handshake.bb = 5 : ui32, handshake.name = "trunci19"} : <i64> to <i10>
    %248 = shli %234#0, %183#0 {handshake.bb = 5 : ui32, handshake.name = "shli20"} : <i64>
    %249 = trunci %248 {handshake.bb = 5 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %250 = addi %247, %249 {handshake.bb = 5 : ui32, handshake.name = "addi32"} : <i10>
    %251 = addi %245, %250 {handshake.bb = 5 : ui32, handshake.name = "addi33"} : <i10>
    %252 = buffer %243, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer141"} : <i10>
    %253 = buffer %251, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer142"} : <i10>
    %254 = addi %252, %253 {handshake.bb = 5 : ui32, handshake.name = "addi34"} : <i10>
    %255 = shli %236#1, %189#0 {handshake.bb = 5 : ui32, handshake.name = "shli21"} : <i64>
    %256 = trunci %255 {handshake.bb = 5 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %257 = shli %236#0, %186#0 {handshake.bb = 5 : ui32, handshake.name = "shli22"} : <i64>
    %258 = trunci %257 {handshake.bb = 5 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %259 = addi %256, %258 {handshake.bb = 5 : ui32, handshake.name = "addi35"} : <i10>
    %260 = addi %170, %259 {handshake.bb = 5 : ui32, handshake.name = "addi36"} : <i10>
    %261 = shli %237, %192#0 {handshake.bb = 5 : ui32, handshake.name = "shli23"} : <i64>
    %262 = trunci %261 {handshake.bb = 5 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %263 = addi %174, %262 {handshake.bb = 5 : ui32, handshake.name = "addi37"} : <i10>
    %264 = buffer %260, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer143"} : <i10>
    %265 = addi %254, %264 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i10>
    %266 = addi %263, %177 {handshake.bb = 5 : ui32, handshake.name = "addi7"} : <i10>
    %267 = buffer %265, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer144"} : <i10>
    %268 = buffer %266, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer145"} : <i10>
    %269 = addi %267, %268 {handshake.bb = 5 : ui32, handshake.name = "addi8"} : <i10>
    %addressResult_26, %dataResult_27 = load[%269] %outputs_0#1 {handshake.bb = 5 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %270 = buffer %dataResult_27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer146"} : <i32>
    %271 = addi %dataResult_25, %270 {handshake.bb = 5 : ui32, handshake.name = "addi9"} : <i32>
    %272 = buffer %falseResult_17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer40"} : <i32>
    %273 = buffer %272, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer41"} : <i32>
    %274 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer42"} : <i3>
    %275 = buffer %274, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer43"} : <i3>
    %276 = buffer %falseResult_21, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer44"} : <i3>
    %277 = buffer %falseResult_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer37"} : <i3>
    %278 = buffer %277, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer38"} : <i3>
    %279 = extui %falseResult_13 {handshake.bb = 6 : ui32, handshake.name = "extui31"} : <i3> to <i4>
    %280 = constant %283 {handshake.bb = 6 : ui32, handshake.name = "constant5", value = 1 : i4} : <>, <i4>
    %281 = buffer %falseResult_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer39"} : <>
    %282 = source {handshake.bb = 6 : ui32, handshake.name = "source10"} : <>
    %283 = source {handshake.bb = 6 : ui32, handshake.name = "source11"} : <>
    %284 = addi %279, %280 {handshake.bb = 6 : ui32, handshake.name = "addi10"} : <i4>
    %285 = buffer %284, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer53"} : <i4>
    %286 = buffer %285, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer54"} : <i4>
    %287:2 = fork [2] %286 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i4>
    %288 = trunci %287#0 {handshake.bb = 6 : ui32, handshake.name = "trunci24"} : <i4> to <i3>
    %289 = constant %282 {handshake.bb = 6 : ui32, handshake.name = "constant6", value = 5 : i4} : <>, <i4>
    %290 = cmpi ult, %287#1, %289 {handshake.bb = 6 : ui32, handshake.name = "cmpi1"} : <i4>
    %291 = buffer %290, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer56"} : <i1>
    %292 = buffer %291, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer57"} : <i1>
    %293:9 = fork [9] %292 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i1>
    %294 = buffer %288, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer55"} : <i3>
    %trueResult_28, %falseResult_29 = cond_br %293#0, %294 {handshake.bb = 6 : ui32, handshake.name = "cond_br14"} : <i1>, <i3>
    sink %falseResult_29 {handshake.name = "sink6"} : <i3>
    %trueResult_30, %falseResult_31 = cond_br %293#7, %273 {handshake.bb = 6 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %295 = buffer %falseResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer45"} : <i3>
    %296 = buffer %295, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer46"} : <i3>
    %297 = buffer %293#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer58"} : <i1>
    %298 = buffer %297, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer59"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %298, %296 {handshake.bb = 6 : ui32, handshake.name = "cond_br16"} : <i1>, <i3>
    %trueResult_34, %falseResult_35 = cond_br %293#1, %275 {handshake.bb = 6 : ui32, handshake.name = "cond_br17"} : <i1>, <i3>
    %299 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer47"} : <i3>
    %300 = buffer %299, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer48"} : <i3>
    %trueResult_36, %falseResult_37 = cond_br %293#4, %300 {handshake.bb = 6 : ui32, handshake.name = "cond_br18"} : <i1>, <i3>
    %trueResult_38, %falseResult_39 = cond_br %293#3, %276 {handshake.bb = 6 : ui32, handshake.name = "cond_br19"} : <i1>, <i3>
    %trueResult_40, %falseResult_41 = cond_br %293#6, %278 {handshake.bb = 6 : ui32, handshake.name = "cond_br20"} : <i1>, <i3>
    %301 = buffer %falseResult_23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer49"} : <i3>
    %302 = buffer %301, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer50"} : <i3>
    %trueResult_42, %falseResult_43 = cond_br %293#5, %302 {handshake.bb = 6 : ui32, handshake.name = "cond_br21"} : <i1>, <i3>
    sink %falseResult_43 {handshake.name = "sink7"} : <i3>
    %303 = buffer %281, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer51"} : <>
    %304 = buffer %303, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer52"} : <>
    %trueResult_44, %falseResult_45 = cond_br %293#8, %304 {handshake.bb = 6 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %305 = buffer %falseResult_33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer75"} : <i3>
    %306 = buffer %305, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer76"} : <i3>
    %307 = buffer %falseResult_35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer77"} : <i3>
    %308 = buffer %307, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer78"} : <i3>
    %309 = buffer %falseResult_37, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer79"} : <i3>
    %310 = buffer %falseResult_39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer80"} : <i3>
    %311 = buffer %310, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer81"} : <i3>
    %312 = extui %falseResult_41 {handshake.bb = 7 : ui32, handshake.name = "extui32"} : <i3> to <i4>
    %313 = constant %315 {handshake.bb = 7 : ui32, handshake.name = "constant7", value = 1 : i4} : <>, <i4>
    %314 = source {handshake.bb = 7 : ui32, handshake.name = "source12"} : <>
    %315 = source {handshake.bb = 7 : ui32, handshake.name = "source13"} : <>
    %316 = buffer %312, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer84"} : <i4>
    %317 = buffer %316, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer85"} : <i4>
    %318 = addi %317, %313 {handshake.bb = 7 : ui32, handshake.name = "addi11"} : <i4>
    %319:2 = fork [2] %318 {handshake.bb = 7 : ui32, handshake.name = "fork37"} : <i4>
    %320 = buffer %319#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer87"} : <i4>
    %321 = trunci %320 {handshake.bb = 7 : ui32, handshake.name = "trunci25"} : <i4> to <i3>
    %322 = constant %314 {handshake.bb = 7 : ui32, handshake.name = "constant8", value = 5 : i4} : <>, <i4>
    %323 = buffer %319#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer88"} : <i4>
    %324 = buffer %323, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer89"} : <i4>
    %325 = cmpi ult, %324, %322 {handshake.bb = 7 : ui32, handshake.name = "cmpi2"} : <i4>
    %326:7 = fork [7] %325 {handshake.bb = 7 : ui32, handshake.name = "fork38"} : <i1>
    %trueResult_46, %falseResult_47 = cond_br %326#0, %321 {handshake.bb = 7 : ui32, handshake.name = "cond_br23"} : <i1>, <i3>
    sink %falseResult_47 {handshake.name = "sink9"} : <i3>
    %327 = buffer %falseResult_31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer82"} : <i32>
    %328 = buffer %327, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer83"} : <i32>
    %329 = buffer %326#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer93"} : <i1>
    %trueResult_48, %falseResult_49 = cond_br %329, %328 {handshake.bb = 7 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    %330 = buffer %326#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer91"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %330, %306 {handshake.bb = 7 : ui32, handshake.name = "cond_br25"} : <i1>, <i3>
    %331 = buffer %326#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer90"} : <i1>
    %trueResult_52, %falseResult_53 = cond_br %331, %308 {handshake.bb = 7 : ui32, handshake.name = "cond_br26"} : <i1>, <i3>
    %trueResult_54, %falseResult_55 = cond_br %326#4, %309 {handshake.bb = 7 : ui32, handshake.name = "cond_br27"} : <i1>, <i3>
    %332 = buffer %326#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer92"} : <i1>
    %trueResult_56, %falseResult_57 = cond_br %332, %311 {handshake.bb = 7 : ui32, handshake.name = "cond_br28"} : <i1>, <i3>
    sink %falseResult_57 {handshake.name = "sink10"} : <i3>
    %333 = buffer %falseResult_45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer86"} : <>
    %trueResult_58, %falseResult_59 = cond_br %326#6, %333 {handshake.bb = 7 : ui32, handshake.name = "cond_br29"} : <i1>, <>
    %334 = buffer %falseResult_55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer109"} : <i3>
    %335 = buffer %334, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer110"} : <i3>
    %336 = extui %335 {handshake.bb = 8 : ui32, handshake.name = "extui33"} : <i3> to <i4>
    %337 = constant %341 {handshake.bb = 8 : ui32, handshake.name = "constant9", value = 1 : i4} : <>, <i4>
    %338 = buffer %falseResult_59, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer103"} : <>
    %339 = buffer %338, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer104"} : <>
    %340 = source {handshake.bb = 8 : ui32, handshake.name = "source14"} : <>
    %341 = source {handshake.bb = 8 : ui32, handshake.name = "source15"} : <>
    %342 = addi %336, %337 {handshake.bb = 8 : ui32, handshake.name = "addi12"} : <i4>
    %343 = buffer %342, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer111"} : <i4>
    %344 = buffer %343, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer112"} : <i4>
    %345:2 = fork [2] %344 {handshake.bb = 8 : ui32, handshake.name = "fork39"} : <i4>
    %346 = trunci %345#0 {handshake.bb = 8 : ui32, handshake.name = "trunci26"} : <i4> to <i3>
    %347 = constant %340 {handshake.bb = 8 : ui32, handshake.name = "constant10", value = 5 : i4} : <>, <i4>
    %348 = cmpi ult, %345#1, %347 {handshake.bb = 8 : ui32, handshake.name = "cmpi3"} : <i4>
    %349 = buffer %348, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer113"} : <i1>
    %350 = buffer %349, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer114"} : <i1>
    %351:5 = fork [5] %350 {handshake.bb = 8 : ui32, handshake.name = "fork40"} : <i1>
    %trueResult_60, %falseResult_61 = cond_br %351#0, %346 {handshake.bb = 8 : ui32, handshake.name = "cond_br30"} : <i1>, <i3>
    sink %falseResult_61 {handshake.name = "sink12"} : <i3>
    %352 = buffer %falseResult_49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer105"} : <i32>
    %353 = buffer %352, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer106"} : <i32>
    %trueResult_62, %falseResult_63 = cond_br %351#3, %353 {handshake.bb = 8 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    %354 = buffer %falseResult_51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer107"} : <i3>
    %355 = buffer %354, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer108"} : <i3>
    %trueResult_64, %falseResult_65 = cond_br %351#2, %355 {handshake.bb = 8 : ui32, handshake.name = "cond_br32"} : <i1>, <i3>
    %trueResult_66, %falseResult_67 = cond_br %351#1, %falseResult_53 {handshake.bb = 8 : ui32, handshake.name = "cond_br33"} : <i1>, <i3>
    sink %falseResult_67 {handshake.name = "sink13"} : <i3>
    %trueResult_68, %falseResult_69 = cond_br %351#4, %339 {handshake.bb = 8 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %356 = buffer %falseResult_63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer123"} : <i32>
    %357 = buffer %356, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer124"} : <i32>
    %358 = extui %falseResult_65 {handshake.bb = 9 : ui32, handshake.name = "extui34"} : <i3> to <i4>
    %359 = constant %362 {handshake.bb = 9 : ui32, handshake.name = "constant33", value = 1 : i4} : <>, <i4>
    %360:2 = fork [2] %falseResult_69 {handshake.bb = 9 : ui32, handshake.name = "fork41"} : <>
    %361 = source {handshake.bb = 9 : ui32, handshake.name = "source16"} : <>
    %362 = source {handshake.bb = 9 : ui32, handshake.name = "source17"} : <>
    %363 = buffer %358, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer125"} : <i4>
    %364 = buffer %363, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer126"} : <i4>
    %365 = addi %364, %359 {handshake.bb = 9 : ui32, handshake.name = "addi13"} : <i4>
    %366:2 = fork [2] %365 {handshake.bb = 9 : ui32, handshake.name = "fork42"} : <i4>
    %367 = trunci %366#0 {handshake.bb = 9 : ui32, handshake.name = "trunci27"} : <i4> to <i3>
    %368 = constant %361 {handshake.bb = 9 : ui32, handshake.name = "constant34", value = 5 : i4} : <>, <i4>
    %369 = cmpi ult, %366#1, %368 {handshake.bb = 9 : ui32, handshake.name = "cmpi4"} : <i4>
    %370 = buffer %369, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer129"} : <i1>
    %371 = buffer %370, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer130"} : <i1>
    %372:4 = fork [4] %371 {handshake.bb = 9 : ui32, handshake.name = "fork43"} : <i1>
    %trueResult_70, %falseResult_71 = cond_br %372#0, %367 {handshake.bb = 9 : ui32, handshake.name = "cond_br35"} : <i1>, <i3>
    sink %falseResult_71 {handshake.name = "sink15"} : <i3>
    %trueResult_72, %falseResult_73 = cond_br %372#1, %357 {handshake.bb = 9 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    sink %falseResult_73 {handshake.name = "sink16"} : <i32>
    %373 = buffer %360#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer127"} : <>
    %374 = buffer %373, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer128"} : <>
    %trueResult_74, %falseResult_75 = cond_br %372#2, %374 {handshake.bb = 9 : ui32, handshake.name = "cond_br37"} : <i1>, <>
    %375 = constant %360#0 {handshake.bb = 9 : ui32, handshake.name = "constant35", value = true} : <>, <i1>
    %trueResult_76, %falseResult_77 = cond_br %372#3, %375 {handshake.bb = 9 : ui32, handshake.name = "cond_br38"} : <i1>, <i1>
    sink %trueResult_76 {handshake.name = "sink17"} : <i1>
    %376 = extsi %falseResult_77 {handshake.bb = 9 : ui32, handshake.name = "extsi0"} : <i1> to <i32>
    %377 = mux %index_79 [%271, %376] {handshake.bb = 10 : ui32, handshake.name = "mux20"} : <i1>, [<i32>, <i32>] to <i32>
    %result_78, %index_79 = control_merge [%trueResult_14, %falseResult_75]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %378:2 = fork [2] %result_78 {handshake.bb = 10 : ui32, handshake.name = "fork44"} : <>
    end {handshake.bb = 10 : ui32, handshake.name = "end0"} %377, %memEnd_1, %memEnd, %0#1 : <i32>, <>, <>, <>
  }
}

