module {
  handshake.func @ns_search(%arg0: !handshake.channel<i32>, %arg1: memref<625xi32>, %arg2: memref<625xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["x", "keys", "answer", "keys_start", "answer_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.11111111 : f64, "1" = 0.083333332999999996 : f64, "2" = 0.000000e+00 : f64, "3" = 0.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [6 : ui32, 4 : ui32], "1" = [4 : ui32, 6 : ui32, 7 : ui32, 3 : ui32], "2" = [3 : ui32, 4 : ui32, 6 : ui32, 7 : ui32, 8 : ui32, 2 : ui32], "3" = [2 : ui32, 3 : ui32, 4 : ui32, 6 : ui32, 7 : ui32, 8 : ui32, 9 : ui32, 1 : ui32]}>, resNames = ["out0", "keys_end", "answer_end", "end"]} {
    %0:3 = fork [3] %arg5 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs, %memEnd = mem_controller[%arg2 : memref<625xi32>] %arg4 (%addressResult_24) %357#1 {connectedBlocks = [5 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller2"} :    (!handshake.channel<i10>) -> !handshake.channel<i32>
    %outputs_0:2, %memEnd_1 = mem_controller[%arg1 : memref<625xi32>] %arg3 (%addressResult, %addressResult_26) %357#0 {connectedBlocks = [4 : i32, 5 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i10>, !handshake.channel<i10>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui12"} : <i1> to <i3>
    %3 = mux %9#0 [%2, %trueResult_70] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i3>, <i3>] to <i3>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i3>
    %5:2 = fork [2] %4 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i3>
    %6 = buffer %trueResult_72, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer125"} : <i32>
    %7 = mux %9#1 [%arg0, %6] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%0#2, %trueResult_74]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %8 = buffer %index, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i1>
    %9:2 = fork [2] %8 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %10:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <>
    %11 = constant %10#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %12 = extui %11 {handshake.bb = 2 : ui32, handshake.name = "extui13"} : <i1> to <i3>
    %13 = buffer %7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %14 = buffer %5#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i3>
    %15 = buffer %5#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i3>
    %16 = buffer %10#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %17 = mux %26#2 [%12, %trueResult_60] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i3>
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i3>
    %20:2 = fork [2] %19 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i3>
    %21 = mux %26#3 [%13, %trueResult_62] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %22 = mux %26#1 [%14, %trueResult_64] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i3>, <i3>] to <i3>
    %23 = buffer %trueResult_66, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer121"} : <i3>
    %24 = mux %26#0 [%15, %23] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i3>, <i3>] to <i3>
    %25 = buffer %trueResult_68, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer122"} : <>
    %result_2, %index_3 = control_merge [%16, %25]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %26:4 = fork [4] %index_3 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i1>
    %27:2 = fork [2] %result_2 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <>
    %28 = constant %27#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %29 = extui %28 {handshake.bb = 3 : ui32, handshake.name = "extui14"} : <i1> to <i3>
    %30 = buffer %21, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %31 = buffer %22, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i3>
    %32 = buffer %24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i3>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i3>
    %34 = mux %49#4 [%29, %trueResult_46] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i3>, <i3>] to <i3>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i3>
    %36:2 = fork [2] %35 {handshake.bb = 3 : ui32, handshake.name = "fork7"} : <i3>
    %37 = buffer %30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %38 = buffer %trueResult_48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer112"} : <i32>
    %39 = mux %49#5 [%37, %38] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %40 = buffer %31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i3>
    %41 = buffer %trueResult_50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer114"} : <i3>
    %42 = mux %49#1 [%40, %41] {handshake.bb = 3 : ui32, handshake.name = "mux8"} : <i1>, [<i3>, <i3>] to <i3>
    %43 = buffer %trueResult_52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer116"} : <i3>
    %44 = mux %49#0 [%33, %43] {handshake.bb = 3 : ui32, handshake.name = "mux9"} : <i1>, [<i3>, <i3>] to <i3>
    %45 = buffer %trueResult_54, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer117"} : <i3>
    %46 = mux %49#3 [%20#1, %45] {handshake.bb = 3 : ui32, handshake.name = "mux10"} : <i1>, [<i3>, <i3>] to <i3>
    %47 = buffer %trueResult_56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer118"} : <i3>
    %48 = mux %49#2 [%20#0, %47] {handshake.bb = 3 : ui32, handshake.name = "mux11"} : <i1>, [<i3>, <i3>] to <i3>
    %result_4, %index_5 = control_merge [%27#1, %trueResult_58]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %49:6 = fork [6] %index_5 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i1>
    %50:2 = fork [2] %result_4 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <>
    %51 = constant %50#0 {handshake.bb = 3 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %52 = extui %51 {handshake.bb = 4 : ui32, handshake.name = "extui15"} : <i1> to <i3>
    %53 = buffer %39, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %54 = buffer %42, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i3>
    %55 = buffer %44, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i3>
    %56 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i3>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i3>
    %58 = buffer %48, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i3>
    %59 = mux %92#6 [%52, %trueResult_28] {handshake.bb = 4 : ui32, handshake.name = "mux12"} : <i1>, [<i3>, <i3>] to <i3>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer21"} : <i3>
    %61:2 = fork [2] %60 {handshake.bb = 4 : ui32, handshake.name = "fork10"} : <i3>
    %62 = extui %61#0 {handshake.bb = 4 : ui32, handshake.name = "extui16"} : <i3> to <i10>
    %63 = mux %92#7 [%53, %trueResult_30] {handshake.bb = 4 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %64 = buffer %63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer24"} : <i32>
    %65 = buffer %64, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer25"} : <i32>
    %66:2 = fork [2] %65 {handshake.bb = 4 : ui32, handshake.name = "fork11"} : <i32>
    %67 = mux %92#1 [%54, %trueResult_32] {handshake.bb = 4 : ui32, handshake.name = "mux14"} : <i1>, [<i3>, <i3>] to <i3>
    %68 = mux %92#0 [%55, %trueResult_34] {handshake.bb = 4 : ui32, handshake.name = "mux15"} : <i1>, [<i3>, <i3>] to <i3>
    %69 = buffer %68, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer29"} : <i3>
    %70:3 = fork [3] %69 {handshake.bb = 4 : ui32, handshake.name = "fork12"} : <i3>
    %71 = buffer %70#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer30"} : <i3>
    %72 = extui %71 {handshake.bb = 4 : ui32, handshake.name = "extui17"} : <i3> to <i10>
    %73 = extui %70#2 {handshake.bb = 4 : ui32, handshake.name = "extui18"} : <i3> to <i64>
    %74:5 = fork [5] %73 {handshake.bb = 4 : ui32, handshake.name = "fork13"} : <i64>
    %75 = buffer %92#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer46"} : <i1>
    %76 = buffer %trueResult_36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer103"} : <i3>
    %77 = mux %75 [%57, %76] {handshake.bb = 4 : ui32, handshake.name = "mux16"} : <i1>, [<i3>, <i3>] to <i3>
    %78 = mux %92#2 [%58, %trueResult_38] {handshake.bb = 4 : ui32, handshake.name = "mux17"} : <i1>, [<i3>, <i3>] to <i3>
    %79 = buffer %78, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer35"} : <i3>
    %80:3 = fork [3] %79 {handshake.bb = 4 : ui32, handshake.name = "fork14"} : <i3>
    %81 = buffer %80#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer36"} : <i3>
    %82 = extui %81 {handshake.bb = 4 : ui32, handshake.name = "extui19"} : <i3> to <i10>
    %83 = extui %80#2 {handshake.bb = 4 : ui32, handshake.name = "extui20"} : <i3> to <i64>
    %84:2 = fork [2] %83 {handshake.bb = 4 : ui32, handshake.name = "fork15"} : <i64>
    %85 = mux %92#5 [%36#1, %trueResult_40] {handshake.bb = 4 : ui32, handshake.name = "mux18"} : <i1>, [<i3>, <i3>] to <i3>
    %86 = mux %92#4 [%36#0, %trueResult_42] {handshake.bb = 4 : ui32, handshake.name = "mux19"} : <i1>, [<i3>, <i3>] to <i3>
    %87 = buffer %86, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer42"} : <i3>
    %88:3 = fork [3] %87 {handshake.bb = 4 : ui32, handshake.name = "fork16"} : <i3>
    %89 = buffer %88#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer43"} : <i3>
    %90 = extui %89 {handshake.bb = 4 : ui32, handshake.name = "extui21"} : <i3> to <i10>
    %91 = extui %88#2 {handshake.bb = 4 : ui32, handshake.name = "extui22"} : <i3> to <i64>
    %result_6, %index_7 = control_merge [%50#1, %trueResult_44]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %92:8 = fork [8] %index_7 {handshake.bb = 4 : ui32, handshake.name = "fork17"} : <i1>
    %93 = source {handshake.bb = 4 : ui32, handshake.name = "source0"} : <>
    %94 = constant %93 {handshake.bb = 4 : ui32, handshake.name = "constant14", value = 5 : i64} : <>, <i64>
    %95 = source {handshake.bb = 4 : ui32, handshake.name = "source1"} : <>
    %96 = constant %95 {handshake.bb = 4 : ui32, handshake.name = "constant15", value = 6 : i64} : <>, <i64>
    %97 = source {handshake.bb = 4 : ui32, handshake.name = "source2"} : <>
    %98 = constant %97 {handshake.bb = 4 : ui32, handshake.name = "constant16", value = 4 : i64} : <>, <i64>
    %99:2 = fork [2] %98 {handshake.bb = 4 : ui32, handshake.name = "fork18"} : <i64>
    %100 = source {handshake.bb = 4 : ui32, handshake.name = "source3"} : <>
    %101 = constant %100 {handshake.bb = 4 : ui32, handshake.name = "constant17", value = 3 : i64} : <>, <i64>
    %102:2 = fork [2] %101 {handshake.bb = 4 : ui32, handshake.name = "fork19"} : <i64>
    %103 = source {handshake.bb = 4 : ui32, handshake.name = "source4"} : <>
    %104 = constant %103 {handshake.bb = 4 : ui32, handshake.name = "constant18", value = 2 : i64} : <>, <i64>
    %105:2 = fork [2] %104 {handshake.bb = 4 : ui32, handshake.name = "fork20"} : <i64>
    %106 = shli %74#0, %105#1 {handshake.bb = 4 : ui32, handshake.name = "shli0"} : <i64>
    %107 = trunci %106 {handshake.bb = 4 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %108 = shli %74#1, %102#1 {handshake.bb = 4 : ui32, handshake.name = "shli1"} : <i64>
    %109 = trunci %108 {handshake.bb = 4 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %110 = buffer %107, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer48"} : <i10>
    %111 = buffer %109, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer49"} : <i10>
    %112 = addi %110, %111 {handshake.bb = 4 : ui32, handshake.name = "addi14"} : <i10>
    %113 = buffer %112, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer50"} : <i10>
    %114 = addi %72, %113 {handshake.bb = 4 : ui32, handshake.name = "addi15"} : <i10>
    %115 = buffer %74#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer33"} : <i64>
    %116 = shli %115, %99#1 {handshake.bb = 4 : ui32, handshake.name = "shli2"} : <i64>
    %117 = trunci %116 {handshake.bb = 4 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %118 = shli %74#3, %94 {handshake.bb = 4 : ui32, handshake.name = "shli3"} : <i64>
    %119 = trunci %118 {handshake.bb = 4 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %120 = shli %74#4, %96 {handshake.bb = 4 : ui32, handshake.name = "shli4"} : <i64>
    %121 = trunci %120 {handshake.bb = 4 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %122 = buffer %119, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer52"} : <i10>
    %123 = buffer %121, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer53"} : <i10>
    %124 = addi %122, %123 {handshake.bb = 4 : ui32, handshake.name = "addi16"} : <i10>
    %125 = buffer %124, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer54"} : <i10>
    %126 = addi %117, %125 {handshake.bb = 4 : ui32, handshake.name = "addi17"} : <i10>
    %127 = buffer %114, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer51"} : <i10>
    %128 = buffer %126, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer55"} : <i10>
    %129 = addi %127, %128 {handshake.bb = 4 : ui32, handshake.name = "addi18"} : <i10>
    %130 = buffer %84#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer38"} : <i64>
    %131 = buffer %102#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer47"} : <i64>
    %132 = shli %130, %131 {handshake.bb = 4 : ui32, handshake.name = "shli5"} : <i64>
    %133 = trunci %132 {handshake.bb = 4 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %134 = buffer %84#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer39"} : <i64>
    %135 = shli %134, %99#0 {handshake.bb = 4 : ui32, handshake.name = "shli6"} : <i64>
    %136 = trunci %135 {handshake.bb = 4 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %137 = addi %133, %136 {handshake.bb = 4 : ui32, handshake.name = "addi19"} : <i10>
    %138 = buffer %137, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer57"} : <i10>
    %139 = addi %82, %138 {handshake.bb = 4 : ui32, handshake.name = "addi20"} : <i10>
    %140 = shli %91, %105#0 {handshake.bb = 4 : ui32, handshake.name = "shli7"} : <i64>
    %141 = buffer %140, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer59"} : <i64>
    %142 = trunci %141 {handshake.bb = 4 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %143 = addi %90, %142 {handshake.bb = 4 : ui32, handshake.name = "addi21"} : <i10>
    %144 = buffer %129, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer56"} : <i10>
    %145 = buffer %139, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer58"} : <i10>
    %146 = addi %144, %145 {handshake.bb = 4 : ui32, handshake.name = "addi0"} : <i10>
    %147 = buffer %62, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer23"} : <i10>
    %148 = buffer %143, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer60"} : <i10>
    %149 = addi %148, %147 {handshake.bb = 4 : ui32, handshake.name = "addi1"} : <i10>
    %150 = buffer %146, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer61"} : <i10>
    %151 = buffer %149, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer62"} : <i10>
    %152 = addi %150, %151 {handshake.bb = 4 : ui32, handshake.name = "addi2"} : <i10>
    %addressResult, %dataResult = load[%152] %outputs_0#0 {handshake.bb = 4 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %153 = cmpi eq, %dataResult, %66#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi0"} : <i32>
    %154 = buffer %153, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer63"} : <i1>
    %155:9 = fork [9] %154 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i1>
    %156 = buffer %67, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer27"} : <i3>
    %157 = buffer %156, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer28"} : <i3>
    %trueResult, %falseResult = cond_br %155#1, %157 {handshake.bb = 4 : ui32, handshake.name = "cond_br5"} : <i1>, <i3>
    %158 = buffer %77, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer34"} : <i3>
    %159 = buffer %155#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer65"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %159, %158 {handshake.bb = 4 : ui32, handshake.name = "cond_br6"} : <i1>, <i3>
    %160 = buffer %85, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer40"} : <i3>
    %161 = buffer %160, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer41"} : <i3>
    %trueResult_10, %falseResult_11 = cond_br %155#5, %161 {handshake.bb = 4 : ui32, handshake.name = "cond_br7"} : <i1>, <i3>
    %162 = buffer %61#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer22"} : <i3>
    %trueResult_12, %falseResult_13 = cond_br %155#6, %162 {handshake.bb = 4 : ui32, handshake.name = "cond_br8"} : <i1>, <i3>
    %163 = buffer %result_6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer45"} : <>
    %trueResult_14, %falseResult_15 = cond_br %155#8, %163 {handshake.bb = 4 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %164 = buffer %66#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer26"} : <i32>
    %165 = buffer %155#7, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer67"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %165, %164 {handshake.bb = 4 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    sink %trueResult_16 {handshake.name = "sink0"} : <i32>
    %166 = buffer %70#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer31"} : <i3>
    %167 = buffer %166, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer32"} : <i3>
    %trueResult_18, %falseResult_19 = cond_br %155#0, %167 {handshake.bb = 4 : ui32, handshake.name = "cond_br11"} : <i1>, <i3>
    sink %trueResult_18 {handshake.name = "sink1"} : <i3>
    %168 = buffer %80#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer37"} : <i3>
    %169 = buffer %155#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer64"} : <i1>
    %trueResult_20, %falseResult_21 = cond_br %169, %168 {handshake.bb = 4 : ui32, handshake.name = "cond_br12"} : <i1>, <i3>
    sink %trueResult_20 {handshake.name = "sink2"} : <i3>
    %170 = buffer %88#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer44"} : <i3>
    %171 = buffer %155#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer66"} : <i1>
    %trueResult_22, %falseResult_23 = cond_br %171, %170 {handshake.bb = 4 : ui32, handshake.name = "cond_br13"} : <i1>, <i3>
    sink %trueResult_22 {handshake.name = "sink3"} : <i3>
    %172 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer68"} : <i3>
    %173:4 = fork [4] %172 {handshake.bb = 5 : ui32, handshake.name = "fork22"} : <i3>
    %174 = extui %173#0 {handshake.bb = 5 : ui32, handshake.name = "extui23"} : <i3> to <i10>
    %175 = extui %173#1 {handshake.bb = 5 : ui32, handshake.name = "extui24"} : <i3> to <i10>
    %176 = buffer %trueResult_8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer69"} : <i3>
    %177:4 = fork [4] %176 {handshake.bb = 5 : ui32, handshake.name = "fork23"} : <i3>
    %178 = extui %177#0 {handshake.bb = 5 : ui32, handshake.name = "extui25"} : <i3> to <i10>
    %179 = extui %177#1 {handshake.bb = 5 : ui32, handshake.name = "extui26"} : <i3> to <i10>
    %180 = buffer %trueResult_10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer70"} : <i3>
    %181:4 = fork [4] %180 {handshake.bb = 5 : ui32, handshake.name = "fork24"} : <i3>
    %182 = extui %181#0 {handshake.bb = 5 : ui32, handshake.name = "extui27"} : <i3> to <i10>
    %183 = extui %181#1 {handshake.bb = 5 : ui32, handshake.name = "extui28"} : <i3> to <i10>
    %184 = buffer %trueResult_12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer71"} : <i3>
    %185:2 = fork [2] %184 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <i3>
    %186 = extui %185#0 {handshake.bb = 5 : ui32, handshake.name = "extui29"} : <i3> to <i10>
    %187 = extui %185#1 {handshake.bb = 5 : ui32, handshake.name = "extui30"} : <i3> to <i10>
    %188 = source {handshake.bb = 5 : ui32, handshake.name = "source5"} : <>
    %189 = constant %188 {handshake.bb = 5 : ui32, handshake.name = "constant19", value = 5 : i64} : <>, <i64>
    %190:2 = fork [2] %189 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i64>
    %191 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %192 = constant %191 {handshake.bb = 5 : ui32, handshake.name = "constant20", value = 6 : i64} : <>, <i64>
    %193:2 = fork [2] %192 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i64>
    %194 = source {handshake.bb = 5 : ui32, handshake.name = "source7"} : <>
    %195 = constant %194 {handshake.bb = 5 : ui32, handshake.name = "constant21", value = 4 : i64} : <>, <i64>
    %196:4 = fork [4] %195 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i64>
    %197 = source {handshake.bb = 5 : ui32, handshake.name = "source8"} : <>
    %198 = constant %197 {handshake.bb = 5 : ui32, handshake.name = "constant22", value = 3 : i64} : <>, <i64>
    %199:4 = fork [4] %198 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <i64>
    %200 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %201 = constant %200 {handshake.bb = 5 : ui32, handshake.name = "constant23", value = 2 : i64} : <>, <i64>
    %202:4 = fork [4] %201 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i64>
    %203 = extui %173#3 {handshake.bb = 5 : ui32, handshake.name = "extui4"} : <i3> to <i64>
    %204:5 = fork [5] %203 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i64>
    %205 = extui %177#3 {handshake.bb = 5 : ui32, handshake.name = "extui5"} : <i3> to <i64>
    %206:2 = fork [2] %205 {handshake.bb = 5 : ui32, handshake.name = "fork32"} : <i64>
    %207 = extui %181#3 {handshake.bb = 5 : ui32, handshake.name = "extui6"} : <i3> to <i64>
    %208 = shli %204#4, %202#3 {handshake.bb = 5 : ui32, handshake.name = "shli8"} : <i64>
    %209 = trunci %208 {handshake.bb = 5 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %210 = shli %204#3, %199#3 {handshake.bb = 5 : ui32, handshake.name = "shli9"} : <i64>
    %211 = trunci %210 {handshake.bb = 5 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %212 = addi %209, %211 {handshake.bb = 5 : ui32, handshake.name = "addi22"} : <i10>
    %213 = buffer %212, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer72"} : <i10>
    %214 = addi %174, %213 {handshake.bb = 5 : ui32, handshake.name = "addi23"} : <i10>
    %215 = shli %204#2, %196#3 {handshake.bb = 5 : ui32, handshake.name = "shli10"} : <i64>
    %216 = trunci %215 {handshake.bb = 5 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %217 = shli %204#1, %190#1 {handshake.bb = 5 : ui32, handshake.name = "shli11"} : <i64>
    %218 = trunci %217 {handshake.bb = 5 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %219 = shli %204#0, %193#1 {handshake.bb = 5 : ui32, handshake.name = "shli12"} : <i64>
    %220 = trunci %219 {handshake.bb = 5 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %221 = addi %218, %220 {handshake.bb = 5 : ui32, handshake.name = "addi24"} : <i10>
    %222 = buffer %221, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer74"} : <i10>
    %223 = addi %216, %222 {handshake.bb = 5 : ui32, handshake.name = "addi25"} : <i10>
    %224 = buffer %214, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer73"} : <i10>
    %225 = buffer %223, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer75"} : <i10>
    %226 = addi %224, %225 {handshake.bb = 5 : ui32, handshake.name = "addi26"} : <i10>
    %227 = shli %206#1, %199#2 {handshake.bb = 5 : ui32, handshake.name = "shli13"} : <i64>
    %228 = trunci %227 {handshake.bb = 5 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %229 = shli %206#0, %196#2 {handshake.bb = 5 : ui32, handshake.name = "shli14"} : <i64>
    %230 = trunci %229 {handshake.bb = 5 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %231 = addi %228, %230 {handshake.bb = 5 : ui32, handshake.name = "addi27"} : <i10>
    %232 = buffer %231, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer77"} : <i10>
    %233 = addi %178, %232 {handshake.bb = 5 : ui32, handshake.name = "addi28"} : <i10>
    %234 = shli %207, %202#2 {handshake.bb = 5 : ui32, handshake.name = "shli15"} : <i64>
    %235 = trunci %234 {handshake.bb = 5 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %236 = addi %182, %235 {handshake.bb = 5 : ui32, handshake.name = "addi29"} : <i10>
    %237 = buffer %226, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer76"} : <i10>
    %238 = buffer %233, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer78"} : <i10>
    %239 = addi %237, %238 {handshake.bb = 5 : ui32, handshake.name = "addi3"} : <i10>
    %240 = buffer %236, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer79"} : <i10>
    %241 = addi %240, %186 {handshake.bb = 5 : ui32, handshake.name = "addi4"} : <i10>
    %242 = buffer %239, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer80"} : <i10>
    %243 = buffer %241, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer81"} : <i10>
    %244 = addi %242, %243 {handshake.bb = 5 : ui32, handshake.name = "addi5"} : <i10>
    %addressResult_24, %dataResult_25 = load[%244] %outputs {handshake.bb = 5 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i10>, <i32>, <i10>, <i32>
    %245 = extui %173#2 {handshake.bb = 5 : ui32, handshake.name = "extui8"} : <i3> to <i64>
    %246:5 = fork [5] %245 {handshake.bb = 5 : ui32, handshake.name = "fork33"} : <i64>
    %247 = extui %177#2 {handshake.bb = 5 : ui32, handshake.name = "extui9"} : <i3> to <i64>
    %248:2 = fork [2] %247 {handshake.bb = 5 : ui32, handshake.name = "fork34"} : <i64>
    %249 = extui %181#2 {handshake.bb = 5 : ui32, handshake.name = "extui10"} : <i3> to <i64>
    %250 = shli %246#4, %202#1 {handshake.bb = 5 : ui32, handshake.name = "shli16"} : <i64>
    %251 = trunci %250 {handshake.bb = 5 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %252 = shli %246#3, %199#1 {handshake.bb = 5 : ui32, handshake.name = "shli17"} : <i64>
    %253 = trunci %252 {handshake.bb = 5 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %254 = addi %251, %253 {handshake.bb = 5 : ui32, handshake.name = "addi30"} : <i10>
    %255 = buffer %254, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer82"} : <i10>
    %256 = addi %175, %255 {handshake.bb = 5 : ui32, handshake.name = "addi31"} : <i10>
    %257 = shli %246#2, %196#1 {handshake.bb = 5 : ui32, handshake.name = "shli18"} : <i64>
    %258 = trunci %257 {handshake.bb = 5 : ui32, handshake.name = "trunci18"} : <i64> to <i10>
    %259 = shli %246#1, %190#0 {handshake.bb = 5 : ui32, handshake.name = "shli19"} : <i64>
    %260 = trunci %259 {handshake.bb = 5 : ui32, handshake.name = "trunci19"} : <i64> to <i10>
    %261 = shli %246#0, %193#0 {handshake.bb = 5 : ui32, handshake.name = "shli20"} : <i64>
    %262 = trunci %261 {handshake.bb = 5 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %263 = addi %260, %262 {handshake.bb = 5 : ui32, handshake.name = "addi32"} : <i10>
    %264 = buffer %263, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer84"} : <i10>
    %265 = addi %258, %264 {handshake.bb = 5 : ui32, handshake.name = "addi33"} : <i10>
    %266 = buffer %256, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer83"} : <i10>
    %267 = buffer %265, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer85"} : <i10>
    %268 = addi %266, %267 {handshake.bb = 5 : ui32, handshake.name = "addi34"} : <i10>
    %269 = shli %248#1, %199#0 {handshake.bb = 5 : ui32, handshake.name = "shli21"} : <i64>
    %270 = trunci %269 {handshake.bb = 5 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %271 = shli %248#0, %196#0 {handshake.bb = 5 : ui32, handshake.name = "shli22"} : <i64>
    %272 = trunci %271 {handshake.bb = 5 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %273 = addi %270, %272 {handshake.bb = 5 : ui32, handshake.name = "addi35"} : <i10>
    %274 = buffer %273, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer87"} : <i10>
    %275 = addi %179, %274 {handshake.bb = 5 : ui32, handshake.name = "addi36"} : <i10>
    %276 = shli %249, %202#0 {handshake.bb = 5 : ui32, handshake.name = "shli23"} : <i64>
    %277 = trunci %276 {handshake.bb = 5 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %278 = addi %183, %277 {handshake.bb = 5 : ui32, handshake.name = "addi37"} : <i10>
    %279 = buffer %268, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer86"} : <i10>
    %280 = buffer %275, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer88"} : <i10>
    %281 = addi %279, %280 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i10>
    %282 = buffer %278, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer89"} : <i10>
    %283 = addi %282, %187 {handshake.bb = 5 : ui32, handshake.name = "addi7"} : <i10>
    %284 = buffer %281, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer90"} : <i10>
    %285 = buffer %283, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer91"} : <i10>
    %286 = addi %284, %285 {handshake.bb = 5 : ui32, handshake.name = "addi8"} : <i10>
    %addressResult_26, %dataResult_27 = load[%286] %outputs_0#1 {handshake.bb = 5 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %287 = addi %dataResult_25, %dataResult_27 {handshake.bb = 5 : ui32, handshake.name = "addi9"} : <i32>
    %288 = buffer %287, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer92"} : <i32>
    %289 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer96"} : <i3>
    %290 = extui %289 {handshake.bb = 6 : ui32, handshake.name = "extui31"} : <i3> to <i4>
    %291 = constant %293 {handshake.bb = 6 : ui32, handshake.name = "constant5", value = 1 : i4} : <>, <i4>
    %292 = source {handshake.bb = 6 : ui32, handshake.name = "source10"} : <>
    %293 = source {handshake.bb = 6 : ui32, handshake.name = "source11"} : <>
    %294 = addi %290, %291 {handshake.bb = 6 : ui32, handshake.name = "addi10"} : <i4>
    %295:2 = fork [2] %294 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i4>
    %296 = buffer %295#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer98"} : <i4>
    %297 = trunci %296 {handshake.bb = 6 : ui32, handshake.name = "trunci24"} : <i4> to <i3>
    %298 = constant %292 {handshake.bb = 6 : ui32, handshake.name = "constant6", value = 5 : i4} : <>, <i4>
    %299 = buffer %295#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer99"} : <i4>
    %300 = cmpi ult, %299, %298 {handshake.bb = 6 : ui32, handshake.name = "cmpi1"} : <i4>
    %301:9 = fork [9] %300 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %301#0, %297 {handshake.bb = 6 : ui32, handshake.name = "cond_br14"} : <i1>, <i3>
    sink %falseResult_29 {handshake.name = "sink6"} : <i3>
    %302 = buffer %301#7, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer100"} : <i1>
    %trueResult_30, %falseResult_31 = cond_br %302, %falseResult_17 {handshake.bb = 6 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %303 = buffer %falseResult, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer93"} : <i3>
    %trueResult_32, %falseResult_33 = cond_br %301#2, %303 {handshake.bb = 6 : ui32, handshake.name = "cond_br16"} : <i1>, <i3>
    %304 = buffer %falseResult_19, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer94"} : <i3>
    %trueResult_34, %falseResult_35 = cond_br %301#1, %304 {handshake.bb = 6 : ui32, handshake.name = "cond_br17"} : <i1>, <i3>
    %trueResult_36, %falseResult_37 = cond_br %301#4, %falseResult_9 {handshake.bb = 6 : ui32, handshake.name = "cond_br18"} : <i1>, <i3>
    %trueResult_38, %falseResult_39 = cond_br %301#3, %falseResult_21 {handshake.bb = 6 : ui32, handshake.name = "cond_br19"} : <i1>, <i3>
    %305 = buffer %falseResult_11, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer95"} : <i3>
    %trueResult_40, %falseResult_41 = cond_br %301#6, %305 {handshake.bb = 6 : ui32, handshake.name = "cond_br20"} : <i1>, <i3>
    %trueResult_42, %falseResult_43 = cond_br %301#5, %falseResult_23 {handshake.bb = 6 : ui32, handshake.name = "cond_br21"} : <i1>, <i3>
    sink %falseResult_43 {handshake.name = "sink7"} : <i3>
    %306 = buffer %falseResult_15, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer97"} : <>
    %trueResult_44, %falseResult_45 = cond_br %301#8, %306 {handshake.bb = 6 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %307 = buffer %falseResult_33, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer101"} : <i3>
    %308 = buffer %falseResult_35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer102"} : <i3>
    %309 = buffer %falseResult_37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer104"} : <i3>
    %310 = extui %falseResult_41 {handshake.bb = 7 : ui32, handshake.name = "extui32"} : <i3> to <i4>
    %311 = constant %313 {handshake.bb = 7 : ui32, handshake.name = "constant7", value = 1 : i4} : <>, <i4>
    %312 = source {handshake.bb = 7 : ui32, handshake.name = "source12"} : <>
    %313 = source {handshake.bb = 7 : ui32, handshake.name = "source13"} : <>
    %314 = buffer %310, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer106"} : <i4>
    %315 = addi %314, %311 {handshake.bb = 7 : ui32, handshake.name = "addi11"} : <i4>
    %316 = buffer %315, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer108"} : <i4>
    %317:2 = fork [2] %316 {handshake.bb = 7 : ui32, handshake.name = "fork37"} : <i4>
    %318 = trunci %317#0 {handshake.bb = 7 : ui32, handshake.name = "trunci25"} : <i4> to <i3>
    %319 = constant %312 {handshake.bb = 7 : ui32, handshake.name = "constant8", value = 5 : i4} : <>, <i4>
    %320 = cmpi ult, %317#1, %319 {handshake.bb = 7 : ui32, handshake.name = "cmpi2"} : <i4>
    %321:7 = fork [7] %320 {handshake.bb = 7 : ui32, handshake.name = "fork38"} : <i1>
    %322 = buffer %318, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer109"} : <i3>
    %323 = buffer %321#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer110"} : <i1>
    %trueResult_46, %falseResult_47 = cond_br %323, %322 {handshake.bb = 7 : ui32, handshake.name = "cond_br23"} : <i1>, <i3>
    sink %falseResult_47 {handshake.name = "sink9"} : <i3>
    %trueResult_48, %falseResult_49 = cond_br %321#5, %falseResult_31 {handshake.bb = 7 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    %trueResult_50, %falseResult_51 = cond_br %321#2, %307 {handshake.bb = 7 : ui32, handshake.name = "cond_br25"} : <i1>, <i3>
    %trueResult_52, %falseResult_53 = cond_br %321#1, %308 {handshake.bb = 7 : ui32, handshake.name = "cond_br26"} : <i1>, <i3>
    %trueResult_54, %falseResult_55 = cond_br %321#4, %309 {handshake.bb = 7 : ui32, handshake.name = "cond_br27"} : <i1>, <i3>
    %324 = buffer %falseResult_39, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer105"} : <i3>
    %trueResult_56, %falseResult_57 = cond_br %321#3, %324 {handshake.bb = 7 : ui32, handshake.name = "cond_br28"} : <i1>, <i3>
    sink %falseResult_57 {handshake.name = "sink10"} : <i3>
    %325 = buffer %falseResult_45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer107"} : <>
    %326 = buffer %321#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer111"} : <i1>
    %trueResult_58, %falseResult_59 = cond_br %326, %325 {handshake.bb = 7 : ui32, handshake.name = "cond_br29"} : <i1>, <>
    %327 = buffer %falseResult_49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer113"} : <i32>
    %328 = buffer %falseResult_51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer115"} : <i3>
    %329 = buffer %falseResult_55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer119"} : <i3>
    %330 = extui %329 {handshake.bb = 8 : ui32, handshake.name = "extui33"} : <i3> to <i4>
    %331 = constant %333 {handshake.bb = 8 : ui32, handshake.name = "constant9", value = 1 : i4} : <>, <i4>
    %332 = source {handshake.bb = 8 : ui32, handshake.name = "source14"} : <>
    %333 = source {handshake.bb = 8 : ui32, handshake.name = "source15"} : <>
    %334 = addi %330, %331 {handshake.bb = 8 : ui32, handshake.name = "addi12"} : <i4>
    %335 = buffer %334, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer120"} : <i4>
    %336:2 = fork [2] %335 {handshake.bb = 8 : ui32, handshake.name = "fork39"} : <i4>
    %337 = trunci %336#0 {handshake.bb = 8 : ui32, handshake.name = "trunci26"} : <i4> to <i3>
    %338 = constant %332 {handshake.bb = 8 : ui32, handshake.name = "constant10", value = 5 : i4} : <>, <i4>
    %339 = cmpi ult, %336#1, %338 {handshake.bb = 8 : ui32, handshake.name = "cmpi3"} : <i4>
    %340:5 = fork [5] %339 {handshake.bb = 8 : ui32, handshake.name = "fork40"} : <i1>
    %trueResult_60, %falseResult_61 = cond_br %340#0, %337 {handshake.bb = 8 : ui32, handshake.name = "cond_br30"} : <i1>, <i3>
    sink %falseResult_61 {handshake.name = "sink12"} : <i3>
    %trueResult_62, %falseResult_63 = cond_br %340#3, %327 {handshake.bb = 8 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    %trueResult_64, %falseResult_65 = cond_br %340#2, %328 {handshake.bb = 8 : ui32, handshake.name = "cond_br32"} : <i1>, <i3>
    %trueResult_66, %falseResult_67 = cond_br %340#1, %falseResult_53 {handshake.bb = 8 : ui32, handshake.name = "cond_br33"} : <i1>, <i3>
    sink %falseResult_67 {handshake.name = "sink13"} : <i3>
    %trueResult_68, %falseResult_69 = cond_br %340#4, %falseResult_59 {handshake.bb = 8 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %341 = extui %falseResult_65 {handshake.bb = 9 : ui32, handshake.name = "extui34"} : <i3> to <i4>
    %342 = constant %345 {handshake.bb = 9 : ui32, handshake.name = "constant33", value = 1 : i4} : <>, <i4>
    %343:2 = fork [2] %falseResult_69 {handshake.bb = 9 : ui32, handshake.name = "fork41"} : <>
    %344 = source {handshake.bb = 9 : ui32, handshake.name = "source16"} : <>
    %345 = source {handshake.bb = 9 : ui32, handshake.name = "source17"} : <>
    %346 = buffer %341, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer123"} : <i4>
    %347 = addi %346, %342 {handshake.bb = 9 : ui32, handshake.name = "addi13"} : <i4>
    %348 = buffer %347, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer124"} : <i4>
    %349:2 = fork [2] %348 {handshake.bb = 9 : ui32, handshake.name = "fork42"} : <i4>
    %350 = trunci %349#0 {handshake.bb = 9 : ui32, handshake.name = "trunci27"} : <i4> to <i3>
    %351 = constant %344 {handshake.bb = 9 : ui32, handshake.name = "constant34", value = 5 : i4} : <>, <i4>
    %352 = cmpi ult, %349#1, %351 {handshake.bb = 9 : ui32, handshake.name = "cmpi4"} : <i4>
    %353:4 = fork [4] %352 {handshake.bb = 9 : ui32, handshake.name = "fork43"} : <i1>
    %trueResult_70, %falseResult_71 = cond_br %353#0, %350 {handshake.bb = 9 : ui32, handshake.name = "cond_br35"} : <i1>, <i3>
    sink %falseResult_71 {handshake.name = "sink15"} : <i3>
    %trueResult_72, %falseResult_73 = cond_br %353#1, %falseResult_63 {handshake.bb = 9 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    sink %falseResult_73 {handshake.name = "sink16"} : <i32>
    %trueResult_74, %falseResult_75 = cond_br %353#2, %343#1 {handshake.bb = 9 : ui32, handshake.name = "cond_br37"} : <i1>, <>
    %354 = constant %343#0 {handshake.bb = 9 : ui32, handshake.name = "constant35", value = true} : <>, <i1>
    %trueResult_76, %falseResult_77 = cond_br %353#3, %354 {handshake.bb = 9 : ui32, handshake.name = "cond_br38"} : <i1>, <i1>
    sink %trueResult_76 {handshake.name = "sink17"} : <i1>
    %355 = extsi %falseResult_77 {handshake.bb = 9 : ui32, handshake.name = "extsi0"} : <i1> to <i32>
    %356 = mux %index_79 [%288, %355] {handshake.bb = 10 : ui32, handshake.name = "mux20"} : <i1>, [<i32>, <i32>] to <i32>
    %result_78, %index_79 = control_merge [%trueResult_14, %falseResult_75]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %357:2 = fork [2] %result_78 {handshake.bb = 10 : ui32, handshake.name = "fork44"} : <>
    end {handshake.bb = 10 : ui32, handshake.name = "end0"} %356, %memEnd_1, %memEnd, %0#1 : <i32>, <>, <>, <>
  }
}

