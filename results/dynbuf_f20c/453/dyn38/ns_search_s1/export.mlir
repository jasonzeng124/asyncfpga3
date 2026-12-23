module {
  handshake.func @ns_search(%arg0: !handshake.channel<i32>, %arg1: memref<625xi32>, %arg2: memref<625xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["x", "keys", "answer", "keys_start", "answer_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.14285713999999999 : f64, "1" = 0.11111111 : f64, "2" = 0.000000e+00 : f64, "3" = 0.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [6 : ui32, 4 : ui32], "1" = [4 : ui32, 6 : ui32, 7 : ui32, 3 : ui32], "2" = [3 : ui32, 4 : ui32, 6 : ui32, 7 : ui32, 8 : ui32, 2 : ui32], "3" = [2 : ui32, 3 : ui32, 4 : ui32, 6 : ui32, 7 : ui32, 8 : ui32, 9 : ui32, 1 : ui32]}>, resNames = ["out0", "keys_end", "answer_end", "end"]} {
    %0:3 = fork [3] %arg5 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs, %memEnd = mem_controller[%arg2 : memref<625xi32>] %arg4 (%addressResult_24) %338#1 {connectedBlocks = [5 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller2"} :    (!handshake.channel<i10>) -> !handshake.channel<i32>
    %outputs_0:2, %memEnd_1 = mem_controller[%arg1 : memref<625xi32>] %arg3 (%addressResult, %addressResult_26) %338#0 {connectedBlocks = [4 : i32, 5 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i10>, !handshake.channel<i10>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui12"} : <i1> to <i3>
    %3 = mux %7#0 [%2, %trueResult_70] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i3>, <i3>] to <i3>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i3>
    %5:2 = fork [2] %4 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i3>
    %6 = mux %7#1 [%arg0, %trueResult_72] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%0#2, %trueResult_74]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %7:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %8:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <>
    %9 = constant %8#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %10 = extui %9 {handshake.bb = 2 : ui32, handshake.name = "extui13"} : <i1> to <i3>
    %11 = buffer %6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %12 = buffer %5#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i3>
    %13 = mux %23#2 [%10, %trueResult_60] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i3>
    %15:2 = fork [2] %14 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i3>
    %16 = buffer %23#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i1>
    %17 = mux %16 [%11, %trueResult_62] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %18 = buffer %5#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i3>
    %19 = mux %23#1 [%18, %trueResult_64] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i3>, <i3>] to <i3>
    %20 = mux %23#0 [%12, %trueResult_66] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i3>, <i3>] to <i3>
    %21 = buffer %8#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <>
    %22 = buffer %trueResult_68, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer104"} : <>
    %result_2, %index_3 = control_merge [%21, %22]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %23:4 = fork [4] %index_3 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i1>
    %24:2 = fork [2] %result_2 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <>
    %25 = constant %24#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %26 = extui %25 {handshake.bb = 3 : ui32, handshake.name = "extui14"} : <i1> to <i3>
    %27 = buffer %17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i32>
    %28 = buffer %27, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %29 = buffer %19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i3>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i3>
    %31 = buffer %20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i3>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i3>
    %33 = buffer %15#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i3>
    %34 = mux %43#4 [%26, %trueResult_46] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i3>, <i3>] to <i3>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i3>
    %36:2 = fork [2] %35 {handshake.bb = 3 : ui32, handshake.name = "fork7"} : <i3>
    %37 = mux %43#5 [%28, %trueResult_48] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %38 = mux %43#1 [%30, %trueResult_50] {handshake.bb = 3 : ui32, handshake.name = "mux8"} : <i1>, [<i3>, <i3>] to <i3>
    %39 = mux %43#0 [%32, %trueResult_52] {handshake.bb = 3 : ui32, handshake.name = "mux9"} : <i1>, [<i3>, <i3>] to <i3>
    %40 = buffer %15#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i3>
    %41 = mux %43#3 [%40, %trueResult_54] {handshake.bb = 3 : ui32, handshake.name = "mux10"} : <i1>, [<i3>, <i3>] to <i3>
    %42 = mux %43#2 [%33, %trueResult_56] {handshake.bb = 3 : ui32, handshake.name = "mux11"} : <i1>, [<i3>, <i3>] to <i3>
    %result_4, %index_5 = control_merge [%24#1, %trueResult_58]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %43:6 = fork [6] %index_5 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i1>
    %44:2 = fork [2] %result_4 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <>
    %45 = constant %44#0 {handshake.bb = 3 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %46 = extui %45 {handshake.bb = 4 : ui32, handshake.name = "extui15"} : <i1> to <i3>
    %47 = buffer %37, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %48 = buffer %38, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i3>
    %49 = buffer %39, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i3>
    %50 = buffer %41, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i3>
    %51 = buffer %42, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i3>
    %52 = buffer %trueResult_28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer83"} : <i3>
    %53 = mux %89#6 [%46, %52] {handshake.bb = 4 : ui32, handshake.name = "mux12"} : <i1>, [<i3>, <i3>] to <i3>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer21"} : <i3>
    %55:2 = fork [2] %54 {handshake.bb = 4 : ui32, handshake.name = "fork10"} : <i3>
    %56 = buffer %55#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer22"} : <i3>
    %57 = extui %56 {handshake.bb = 4 : ui32, handshake.name = "extui16"} : <i3> to <i10>
    %58 = mux %89#7 [%47, %trueResult_30] {handshake.bb = 4 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer24"} : <i32>
    %60:2 = fork [2] %59 {handshake.bb = 4 : ui32, handshake.name = "fork11"} : <i32>
    %61 = buffer %89#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer48"} : <i1>
    %62 = mux %61 [%48, %trueResult_32] {handshake.bb = 4 : ui32, handshake.name = "mux14"} : <i1>, [<i3>, <i3>] to <i3>
    %63 = buffer %trueResult_34, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer85"} : <i3>
    %64 = mux %89#0 [%49, %63] {handshake.bb = 4 : ui32, handshake.name = "mux15"} : <i1>, [<i3>, <i3>] to <i3>
    %65 = buffer %64, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer29"} : <i3>
    %66:3 = fork [3] %65 {handshake.bb = 4 : ui32, handshake.name = "fork12"} : <i3>
    %67 = buffer %66#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer30"} : <i3>
    %68 = extui %67 {handshake.bb = 4 : ui32, handshake.name = "extui17"} : <i3> to <i10>
    %69 = extui %66#2 {handshake.bb = 4 : ui32, handshake.name = "extui18"} : <i3> to <i64>
    %70:5 = fork [5] %69 {handshake.bb = 4 : ui32, handshake.name = "fork13"} : <i64>
    %71 = buffer %trueResult_36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer87"} : <i3>
    %72 = mux %89#3 [%50, %71] {handshake.bb = 4 : ui32, handshake.name = "mux16"} : <i1>, [<i3>, <i3>] to <i3>
    %73 = mux %89#2 [%51, %trueResult_38] {handshake.bb = 4 : ui32, handshake.name = "mux17"} : <i1>, [<i3>, <i3>] to <i3>
    %74 = buffer %73, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer37"} : <i3>
    %75:3 = fork [3] %74 {handshake.bb = 4 : ui32, handshake.name = "fork14"} : <i3>
    %76 = extui %75#0 {handshake.bb = 4 : ui32, handshake.name = "extui19"} : <i3> to <i10>
    %77 = extui %75#2 {handshake.bb = 4 : ui32, handshake.name = "extui20"} : <i3> to <i64>
    %78 = buffer %77, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer40"} : <i64>
    %79:2 = fork [2] %78 {handshake.bb = 4 : ui32, handshake.name = "fork15"} : <i64>
    %80 = buffer %89#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer49"} : <i1>
    %81 = mux %80 [%36#1, %trueResult_40] {handshake.bb = 4 : ui32, handshake.name = "mux18"} : <i1>, [<i3>, <i3>] to <i3>
    %82 = buffer %trueResult_42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer90"} : <i3>
    %83 = mux %89#4 [%36#0, %82] {handshake.bb = 4 : ui32, handshake.name = "mux19"} : <i1>, [<i3>, <i3>] to <i3>
    %84 = buffer %83, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer43"} : <i3>
    %85:3 = fork [3] %84 {handshake.bb = 4 : ui32, handshake.name = "fork16"} : <i3>
    %86 = extui %85#0 {handshake.bb = 4 : ui32, handshake.name = "extui21"} : <i3> to <i10>
    %87 = buffer %85#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer45"} : <i3>
    %88 = extui %87 {handshake.bb = 4 : ui32, handshake.name = "extui22"} : <i3> to <i64>
    %result_6, %index_7 = control_merge [%44#1, %trueResult_44]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %89:8 = fork [8] %index_7 {handshake.bb = 4 : ui32, handshake.name = "fork17"} : <i1>
    %90 = source {handshake.bb = 4 : ui32, handshake.name = "source0"} : <>
    %91 = constant %90 {handshake.bb = 4 : ui32, handshake.name = "constant14", value = 5 : i64} : <>, <i64>
    %92 = source {handshake.bb = 4 : ui32, handshake.name = "source1"} : <>
    %93 = constant %92 {handshake.bb = 4 : ui32, handshake.name = "constant15", value = 6 : i64} : <>, <i64>
    %94 = source {handshake.bb = 4 : ui32, handshake.name = "source2"} : <>
    %95 = constant %94 {handshake.bb = 4 : ui32, handshake.name = "constant16", value = 4 : i64} : <>, <i64>
    %96:2 = fork [2] %95 {handshake.bb = 4 : ui32, handshake.name = "fork18"} : <i64>
    %97 = source {handshake.bb = 4 : ui32, handshake.name = "source3"} : <>
    %98 = constant %97 {handshake.bb = 4 : ui32, handshake.name = "constant17", value = 3 : i64} : <>, <i64>
    %99:2 = fork [2] %98 {handshake.bb = 4 : ui32, handshake.name = "fork19"} : <i64>
    %100 = source {handshake.bb = 4 : ui32, handshake.name = "source4"} : <>
    %101 = constant %100 {handshake.bb = 4 : ui32, handshake.name = "constant18", value = 2 : i64} : <>, <i64>
    %102:2 = fork [2] %101 {handshake.bb = 4 : ui32, handshake.name = "fork20"} : <i64>
    %103 = buffer %70#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer32"} : <i64>
    %104 = shli %103, %102#1 {handshake.bb = 4 : ui32, handshake.name = "shli0"} : <i64>
    %105 = trunci %104 {handshake.bb = 4 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %106 = buffer %70#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer33"} : <i64>
    %107 = shli %106, %99#1 {handshake.bb = 4 : ui32, handshake.name = "shli1"} : <i64>
    %108 = trunci %107 {handshake.bb = 4 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %109 = addi %105, %108 {handshake.bb = 4 : ui32, handshake.name = "addi14"} : <i10>
    %110 = buffer %109, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer51"} : <i10>
    %111 = addi %68, %110 {handshake.bb = 4 : ui32, handshake.name = "addi15"} : <i10>
    %112 = buffer %70#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer34"} : <i64>
    %113 = shli %112, %96#1 {handshake.bb = 4 : ui32, handshake.name = "shli2"} : <i64>
    %114 = trunci %113 {handshake.bb = 4 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %115 = shli %70#3, %91 {handshake.bb = 4 : ui32, handshake.name = "shli3"} : <i64>
    %116 = trunci %115 {handshake.bb = 4 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %117 = shli %70#4, %93 {handshake.bb = 4 : ui32, handshake.name = "shli4"} : <i64>
    %118 = trunci %117 {handshake.bb = 4 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %119 = addi %116, %118 {handshake.bb = 4 : ui32, handshake.name = "addi16"} : <i10>
    %120 = buffer %119, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer53"} : <i10>
    %121 = buffer %120, bufferType = FIFO_BREAK_NONE, numSlots = 8, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer54"} : <i10>
    %122 = addi %114, %121 {handshake.bb = 4 : ui32, handshake.name = "addi17"} : <i10>
    %123 = buffer %111, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer52"} : <i10>
    %124 = buffer %122, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer55"} : <i10>
    %125 = addi %123, %124 {handshake.bb = 4 : ui32, handshake.name = "addi18"} : <i10>
    %126 = shli %79#0, %99#0 {handshake.bb = 4 : ui32, handshake.name = "shli5"} : <i64>
    %127 = trunci %126 {handshake.bb = 4 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %128 = shli %79#1, %96#0 {handshake.bb = 4 : ui32, handshake.name = "shli6"} : <i64>
    %129 = trunci %128 {handshake.bb = 4 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %130 = addi %127, %129 {handshake.bb = 4 : ui32, handshake.name = "addi19"} : <i10>
    %131 = buffer %76, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer39"} : <i10>
    %132 = addi %131, %130 {handshake.bb = 4 : ui32, handshake.name = "addi20"} : <i10>
    %133 = buffer %102#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer50"} : <i64>
    %134 = shli %88, %133 {handshake.bb = 4 : ui32, handshake.name = "shli7"} : <i64>
    %135 = trunci %134 {handshake.bb = 4 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %136 = buffer %86, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer46"} : <i10>
    %137 = addi %136, %135 {handshake.bb = 4 : ui32, handshake.name = "addi21"} : <i10>
    %138 = buffer %125, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer56"} : <i10>
    %139 = buffer %132, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer57"} : <i10>
    %140 = addi %138, %139 {handshake.bb = 4 : ui32, handshake.name = "addi0"} : <i10>
    %141 = buffer %137, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer58"} : <i10>
    %142 = addi %141, %57 {handshake.bb = 4 : ui32, handshake.name = "addi1"} : <i10>
    %143 = addi %140, %142 {handshake.bb = 4 : ui32, handshake.name = "addi2"} : <i10>
    %addressResult, %dataResult = load[%143] %outputs_0#0 {handshake.bb = 4 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %144 = buffer %60#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer26"} : <i32>
    %145 = cmpi eq, %dataResult, %144 {handshake.bb = 4 : ui32, handshake.name = "cmpi0"} : <i32>
    %146 = buffer %145, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer59"} : <i1>
    %147:9 = fork [9] %146 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i1>
    %148 = buffer %62, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer27"} : <i3>
    %149 = buffer %148, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer28"} : <i3>
    %trueResult, %falseResult = cond_br %147#1, %149 {handshake.bb = 4 : ui32, handshake.name = "cond_br5"} : <i1>, <i3>
    %150 = buffer %72, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer35"} : <i3>
    %151 = buffer %150, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer36"} : <i3>
    %trueResult_8, %falseResult_9 = cond_br %147#3, %151 {handshake.bb = 4 : ui32, handshake.name = "cond_br6"} : <i1>, <i3>
    %152 = buffer %81, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer41"} : <i3>
    %153 = buffer %152, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer42"} : <i3>
    %trueResult_10, %falseResult_11 = cond_br %147#5, %153 {handshake.bb = 4 : ui32, handshake.name = "cond_br7"} : <i1>, <i3>
    %154 = buffer %55#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer23"} : <i3>
    %trueResult_12, %falseResult_13 = cond_br %147#6, %154 {handshake.bb = 4 : ui32, handshake.name = "cond_br8"} : <i1>, <i3>
    %155 = buffer %result_6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer47"} : <>
    %trueResult_14, %falseResult_15 = cond_br %147#8, %155 {handshake.bb = 4 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %156 = buffer %60#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer25"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %147#7, %156 {handshake.bb = 4 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    sink %trueResult_16 {handshake.name = "sink0"} : <i32>
    %157 = buffer %66#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer31"} : <i3>
    %trueResult_18, %falseResult_19 = cond_br %147#0, %157 {handshake.bb = 4 : ui32, handshake.name = "cond_br11"} : <i1>, <i3>
    sink %trueResult_18 {handshake.name = "sink1"} : <i3>
    %158 = buffer %75#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer38"} : <i3>
    %trueResult_20, %falseResult_21 = cond_br %147#2, %158 {handshake.bb = 4 : ui32, handshake.name = "cond_br12"} : <i1>, <i3>
    sink %trueResult_20 {handshake.name = "sink2"} : <i3>
    %159 = buffer %85#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer44"} : <i3>
    %trueResult_22, %falseResult_23 = cond_br %147#4, %159 {handshake.bb = 4 : ui32, handshake.name = "cond_br13"} : <i1>, <i3>
    sink %trueResult_22 {handshake.name = "sink3"} : <i3>
    %160 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer64"} : <i3>
    %161:4 = fork [4] %160 {handshake.bb = 5 : ui32, handshake.name = "fork22"} : <i3>
    %162 = extui %161#0 {handshake.bb = 5 : ui32, handshake.name = "extui23"} : <i3> to <i10>
    %163 = extui %161#1 {handshake.bb = 5 : ui32, handshake.name = "extui24"} : <i3> to <i10>
    %164 = buffer %trueResult_8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer65"} : <i3>
    %165:4 = fork [4] %164 {handshake.bb = 5 : ui32, handshake.name = "fork23"} : <i3>
    %166 = extui %165#0 {handshake.bb = 5 : ui32, handshake.name = "extui25"} : <i3> to <i10>
    %167 = extui %165#1 {handshake.bb = 5 : ui32, handshake.name = "extui26"} : <i3> to <i10>
    %168 = buffer %trueResult_10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer66"} : <i3>
    %169:4 = fork [4] %168 {handshake.bb = 5 : ui32, handshake.name = "fork24"} : <i3>
    %170 = extui %169#0 {handshake.bb = 5 : ui32, handshake.name = "extui27"} : <i3> to <i10>
    %171 = extui %169#1 {handshake.bb = 5 : ui32, handshake.name = "extui28"} : <i3> to <i10>
    %172:2 = fork [2] %trueResult_12 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <i3>
    %173 = extui %172#0 {handshake.bb = 5 : ui32, handshake.name = "extui29"} : <i3> to <i10>
    %174 = extui %172#1 {handshake.bb = 5 : ui32, handshake.name = "extui30"} : <i3> to <i10>
    %175 = source {handshake.bb = 5 : ui32, handshake.name = "source5"} : <>
    %176 = constant %175 {handshake.bb = 5 : ui32, handshake.name = "constant19", value = 5 : i64} : <>, <i64>
    %177:2 = fork [2] %176 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i64>
    %178 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %179 = constant %178 {handshake.bb = 5 : ui32, handshake.name = "constant20", value = 6 : i64} : <>, <i64>
    %180:2 = fork [2] %179 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i64>
    %181 = source {handshake.bb = 5 : ui32, handshake.name = "source7"} : <>
    %182 = constant %181 {handshake.bb = 5 : ui32, handshake.name = "constant21", value = 4 : i64} : <>, <i64>
    %183:4 = fork [4] %182 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i64>
    %184 = source {handshake.bb = 5 : ui32, handshake.name = "source8"} : <>
    %185 = constant %184 {handshake.bb = 5 : ui32, handshake.name = "constant22", value = 3 : i64} : <>, <i64>
    %186:4 = fork [4] %185 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <i64>
    %187 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %188 = constant %187 {handshake.bb = 5 : ui32, handshake.name = "constant23", value = 2 : i64} : <>, <i64>
    %189:4 = fork [4] %188 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i64>
    %190 = extui %161#3 {handshake.bb = 5 : ui32, handshake.name = "extui4"} : <i3> to <i64>
    %191:5 = fork [5] %190 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i64>
    %192 = extui %165#3 {handshake.bb = 5 : ui32, handshake.name = "extui5"} : <i3> to <i64>
    %193:2 = fork [2] %192 {handshake.bb = 5 : ui32, handshake.name = "fork32"} : <i64>
    %194 = extui %169#3 {handshake.bb = 5 : ui32, handshake.name = "extui6"} : <i3> to <i64>
    %195 = shli %191#4, %189#3 {handshake.bb = 5 : ui32, handshake.name = "shli8"} : <i64>
    %196 = trunci %195 {handshake.bb = 5 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %197 = shli %191#3, %186#3 {handshake.bb = 5 : ui32, handshake.name = "shli9"} : <i64>
    %198 = trunci %197 {handshake.bb = 5 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %199 = addi %196, %198 {handshake.bb = 5 : ui32, handshake.name = "addi22"} : <i10>
    %200 = addi %162, %199 {handshake.bb = 5 : ui32, handshake.name = "addi23"} : <i10>
    %201 = shli %191#2, %183#3 {handshake.bb = 5 : ui32, handshake.name = "shli10"} : <i64>
    %202 = trunci %201 {handshake.bb = 5 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %203 = shli %191#1, %177#1 {handshake.bb = 5 : ui32, handshake.name = "shli11"} : <i64>
    %204 = trunci %203 {handshake.bb = 5 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %205 = shli %191#0, %180#1 {handshake.bb = 5 : ui32, handshake.name = "shli12"} : <i64>
    %206 = trunci %205 {handshake.bb = 5 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %207 = addi %204, %206 {handshake.bb = 5 : ui32, handshake.name = "addi24"} : <i10>
    %208 = addi %202, %207 {handshake.bb = 5 : ui32, handshake.name = "addi25"} : <i10>
    %209 = buffer %200, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer67"} : <i10>
    %210 = buffer %208, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer68"} : <i10>
    %211 = addi %209, %210 {handshake.bb = 5 : ui32, handshake.name = "addi26"} : <i10>
    %212 = shli %193#1, %186#2 {handshake.bb = 5 : ui32, handshake.name = "shli13"} : <i64>
    %213 = trunci %212 {handshake.bb = 5 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %214 = shli %193#0, %183#2 {handshake.bb = 5 : ui32, handshake.name = "shli14"} : <i64>
    %215 = trunci %214 {handshake.bb = 5 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %216 = addi %213, %215 {handshake.bb = 5 : ui32, handshake.name = "addi27"} : <i10>
    %217 = buffer %216, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer69"} : <i10>
    %218 = addi %166, %217 {handshake.bb = 5 : ui32, handshake.name = "addi28"} : <i10>
    %219 = shli %194, %189#2 {handshake.bb = 5 : ui32, handshake.name = "shli15"} : <i64>
    %220 = trunci %219 {handshake.bb = 5 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %221 = addi %170, %220 {handshake.bb = 5 : ui32, handshake.name = "addi29"} : <i10>
    %222 = addi %211, %218 {handshake.bb = 5 : ui32, handshake.name = "addi3"} : <i10>
    %223 = addi %221, %173 {handshake.bb = 5 : ui32, handshake.name = "addi4"} : <i10>
    %224 = buffer %222, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer70"} : <i10>
    %225 = buffer %223, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer71"} : <i10>
    %226 = addi %224, %225 {handshake.bb = 5 : ui32, handshake.name = "addi5"} : <i10>
    %addressResult_24, %dataResult_25 = load[%226] %outputs {handshake.bb = 5 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i10>, <i32>, <i10>, <i32>
    %227 = extui %161#2 {handshake.bb = 5 : ui32, handshake.name = "extui8"} : <i3> to <i64>
    %228:5 = fork [5] %227 {handshake.bb = 5 : ui32, handshake.name = "fork33"} : <i64>
    %229 = extui %165#2 {handshake.bb = 5 : ui32, handshake.name = "extui9"} : <i3> to <i64>
    %230:2 = fork [2] %229 {handshake.bb = 5 : ui32, handshake.name = "fork34"} : <i64>
    %231 = extui %169#2 {handshake.bb = 5 : ui32, handshake.name = "extui10"} : <i3> to <i64>
    %232 = shli %228#4, %189#1 {handshake.bb = 5 : ui32, handshake.name = "shli16"} : <i64>
    %233 = trunci %232 {handshake.bb = 5 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %234 = shli %228#3, %186#1 {handshake.bb = 5 : ui32, handshake.name = "shli17"} : <i64>
    %235 = trunci %234 {handshake.bb = 5 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %236 = addi %233, %235 {handshake.bb = 5 : ui32, handshake.name = "addi30"} : <i10>
    %237 = addi %163, %236 {handshake.bb = 5 : ui32, handshake.name = "addi31"} : <i10>
    %238 = shli %228#2, %183#1 {handshake.bb = 5 : ui32, handshake.name = "shli18"} : <i64>
    %239 = trunci %238 {handshake.bb = 5 : ui32, handshake.name = "trunci18"} : <i64> to <i10>
    %240 = shli %228#1, %177#0 {handshake.bb = 5 : ui32, handshake.name = "shli19"} : <i64>
    %241 = trunci %240 {handshake.bb = 5 : ui32, handshake.name = "trunci19"} : <i64> to <i10>
    %242 = shli %228#0, %180#0 {handshake.bb = 5 : ui32, handshake.name = "shli20"} : <i64>
    %243 = trunci %242 {handshake.bb = 5 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %244 = addi %241, %243 {handshake.bb = 5 : ui32, handshake.name = "addi32"} : <i10>
    %245 = addi %239, %244 {handshake.bb = 5 : ui32, handshake.name = "addi33"} : <i10>
    %246 = buffer %237, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer72"} : <i10>
    %247 = buffer %245, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer73"} : <i10>
    %248 = addi %246, %247 {handshake.bb = 5 : ui32, handshake.name = "addi34"} : <i10>
    %249 = shli %230#1, %186#0 {handshake.bb = 5 : ui32, handshake.name = "shli21"} : <i64>
    %250 = trunci %249 {handshake.bb = 5 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %251 = shli %230#0, %183#0 {handshake.bb = 5 : ui32, handshake.name = "shli22"} : <i64>
    %252 = trunci %251 {handshake.bb = 5 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %253 = addi %250, %252 {handshake.bb = 5 : ui32, handshake.name = "addi35"} : <i10>
    %254 = addi %167, %253 {handshake.bb = 5 : ui32, handshake.name = "addi36"} : <i10>
    %255 = shli %231, %189#0 {handshake.bb = 5 : ui32, handshake.name = "shli23"} : <i64>
    %256 = trunci %255 {handshake.bb = 5 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %257 = addi %171, %256 {handshake.bb = 5 : ui32, handshake.name = "addi37"} : <i10>
    %258 = buffer %254, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer74"} : <i10>
    %259 = addi %248, %258 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i10>
    %260 = addi %257, %174 {handshake.bb = 5 : ui32, handshake.name = "addi7"} : <i10>
    %261 = buffer %259, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer75"} : <i10>
    %262 = buffer %260, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer76"} : <i10>
    %263 = addi %261, %262 {handshake.bb = 5 : ui32, handshake.name = "addi8"} : <i10>
    %addressResult_26, %dataResult_27 = load[%263] %outputs_0#1 {handshake.bb = 5 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %264 = addi %dataResult_25, %dataResult_27 {handshake.bb = 5 : ui32, handshake.name = "addi9"} : <i32>
    %265 = buffer %falseResult_17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer62"} : <i32>
    %266 = buffer %falseResult_21, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer63"} : <i3>
    %267 = buffer %falseResult_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer60"} : <i3>
    %268 = extui %falseResult_13 {handshake.bb = 6 : ui32, handshake.name = "extui31"} : <i3> to <i4>
    %269 = constant %272 {handshake.bb = 6 : ui32, handshake.name = "constant5", value = 1 : i4} : <>, <i4>
    %270 = buffer %falseResult_15, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer61"} : <>
    %271 = source {handshake.bb = 6 : ui32, handshake.name = "source10"} : <>
    %272 = source {handshake.bb = 6 : ui32, handshake.name = "source11"} : <>
    %273 = addi %268, %269 {handshake.bb = 6 : ui32, handshake.name = "addi10"} : <i4>
    %274:2 = fork [2] %273 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i4>
    %275 = trunci %274#0 {handshake.bb = 6 : ui32, handshake.name = "trunci24"} : <i4> to <i3>
    %276 = constant %271 {handshake.bb = 6 : ui32, handshake.name = "constant6", value = 5 : i4} : <>, <i4>
    %277 = cmpi ult, %274#1, %276 {handshake.bb = 6 : ui32, handshake.name = "cmpi1"} : <i4>
    %278:9 = fork [9] %277 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %278#0, %275 {handshake.bb = 6 : ui32, handshake.name = "cond_br14"} : <i1>, <i3>
    sink %falseResult_29 {handshake.name = "sink6"} : <i3>
    %279 = buffer %278#7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer81"} : <i1>
    %trueResult_30, %falseResult_31 = cond_br %279, %265 {handshake.bb = 6 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %280 = buffer %falseResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer77"} : <i3>
    %281 = buffer %278#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer78"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %281, %280 {handshake.bb = 6 : ui32, handshake.name = "cond_br16"} : <i1>, <i3>
    %trueResult_34, %falseResult_35 = cond_br %278#1, %falseResult_19 {handshake.bb = 6 : ui32, handshake.name = "cond_br17"} : <i1>, <i3>
    %trueResult_36, %falseResult_37 = cond_br %278#4, %falseResult_9 {handshake.bb = 6 : ui32, handshake.name = "cond_br18"} : <i1>, <i3>
    %282 = buffer %278#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer79"} : <i1>
    %trueResult_38, %falseResult_39 = cond_br %282, %266 {handshake.bb = 6 : ui32, handshake.name = "cond_br19"} : <i1>, <i3>
    %283 = buffer %278#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer80"} : <i1>
    %trueResult_40, %falseResult_41 = cond_br %283, %267 {handshake.bb = 6 : ui32, handshake.name = "cond_br20"} : <i1>, <i3>
    %trueResult_42, %falseResult_43 = cond_br %278#5, %falseResult_23 {handshake.bb = 6 : ui32, handshake.name = "cond_br21"} : <i1>, <i3>
    sink %falseResult_43 {handshake.name = "sink7"} : <i3>
    %284 = buffer %278#8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer82"} : <i1>
    %trueResult_44, %falseResult_45 = cond_br %284, %270 {handshake.bb = 6 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %285 = buffer %falseResult_31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer84"} : <i32>
    %286 = buffer %falseResult_35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer86"} : <i3>
    %287 = buffer %falseResult_37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer88"} : <i3>
    %288 = buffer %falseResult_39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer89"} : <i3>
    %289 = extui %falseResult_41 {handshake.bb = 7 : ui32, handshake.name = "extui32"} : <i3> to <i4>
    %290 = constant %292 {handshake.bb = 7 : ui32, handshake.name = "constant7", value = 1 : i4} : <>, <i4>
    %291 = source {handshake.bb = 7 : ui32, handshake.name = "source12"} : <>
    %292 = source {handshake.bb = 7 : ui32, handshake.name = "source13"} : <>
    %293 = buffer %289, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer93"} : <i4>
    %294 = addi %293, %290 {handshake.bb = 7 : ui32, handshake.name = "addi11"} : <i4>
    %295:2 = fork [2] %294 {handshake.bb = 7 : ui32, handshake.name = "fork37"} : <i4>
    %296 = buffer %295#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer94"} : <i4>
    %297 = trunci %296 {handshake.bb = 7 : ui32, handshake.name = "trunci25"} : <i4> to <i3>
    %298 = constant %291 {handshake.bb = 7 : ui32, handshake.name = "constant8", value = 5 : i4} : <>, <i4>
    %299 = cmpi ult, %295#1, %298 {handshake.bb = 7 : ui32, handshake.name = "cmpi2"} : <i4>
    %300 = buffer %299, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer95"} : <i1>
    %301:7 = fork [7] %300 {handshake.bb = 7 : ui32, handshake.name = "fork38"} : <i1>
    %trueResult_46, %falseResult_47 = cond_br %301#0, %297 {handshake.bb = 7 : ui32, handshake.name = "cond_br23"} : <i1>, <i3>
    sink %falseResult_47 {handshake.name = "sink9"} : <i3>
    %trueResult_48, %falseResult_49 = cond_br %301#5, %285 {handshake.bb = 7 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    %302 = buffer %falseResult_33, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer91"} : <i3>
    %trueResult_50, %falseResult_51 = cond_br %301#2, %302 {handshake.bb = 7 : ui32, handshake.name = "cond_br25"} : <i1>, <i3>
    %303 = buffer %286, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer92"} : <i3>
    %trueResult_52, %falseResult_53 = cond_br %301#1, %303 {handshake.bb = 7 : ui32, handshake.name = "cond_br26"} : <i1>, <i3>
    %trueResult_54, %falseResult_55 = cond_br %301#4, %287 {handshake.bb = 7 : ui32, handshake.name = "cond_br27"} : <i1>, <i3>
    %trueResult_56, %falseResult_57 = cond_br %301#3, %288 {handshake.bb = 7 : ui32, handshake.name = "cond_br28"} : <i1>, <i3>
    sink %falseResult_57 {handshake.name = "sink10"} : <i3>
    %304 = buffer %301#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer96"} : <i1>
    %trueResult_58, %falseResult_59 = cond_br %304, %falseResult_45 {handshake.bb = 7 : ui32, handshake.name = "cond_br29"} : <i1>, <>
    %305 = extui %falseResult_55 {handshake.bb = 8 : ui32, handshake.name = "extui33"} : <i3> to <i4>
    %306 = constant %308 {handshake.bb = 8 : ui32, handshake.name = "constant9", value = 1 : i4} : <>, <i4>
    %307 = source {handshake.bb = 8 : ui32, handshake.name = "source14"} : <>
    %308 = source {handshake.bb = 8 : ui32, handshake.name = "source15"} : <>
    %309 = addi %305, %306 {handshake.bb = 8 : ui32, handshake.name = "addi12"} : <i4>
    %310 = buffer %309, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer98"} : <i4>
    %311:2 = fork [2] %310 {handshake.bb = 8 : ui32, handshake.name = "fork39"} : <i4>
    %312 = buffer %311#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer99"} : <i4>
    %313 = trunci %312 {handshake.bb = 8 : ui32, handshake.name = "trunci26"} : <i4> to <i3>
    %314 = constant %307 {handshake.bb = 8 : ui32, handshake.name = "constant10", value = 5 : i4} : <>, <i4>
    %315 = buffer %311#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer100"} : <i4>
    %316 = cmpi ult, %315, %314 {handshake.bb = 8 : ui32, handshake.name = "cmpi3"} : <i4>
    %317:5 = fork [5] %316 {handshake.bb = 8 : ui32, handshake.name = "fork40"} : <i1>
    %trueResult_60, %falseResult_61 = cond_br %317#0, %313 {handshake.bb = 8 : ui32, handshake.name = "cond_br30"} : <i1>, <i3>
    sink %falseResult_61 {handshake.name = "sink12"} : <i3>
    %318 = buffer %falseResult_49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer97"} : <i32>
    %319 = buffer %317#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer101"} : <i1>
    %trueResult_62, %falseResult_63 = cond_br %319, %318 {handshake.bb = 8 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    %trueResult_64, %falseResult_65 = cond_br %317#2, %falseResult_51 {handshake.bb = 8 : ui32, handshake.name = "cond_br32"} : <i1>, <i3>
    %trueResult_66, %falseResult_67 = cond_br %317#1, %falseResult_53 {handshake.bb = 8 : ui32, handshake.name = "cond_br33"} : <i1>, <i3>
    sink %falseResult_67 {handshake.name = "sink13"} : <i3>
    %320 = buffer %317#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer102"} : <i1>
    %trueResult_68, %falseResult_69 = cond_br %320, %falseResult_59 {handshake.bb = 8 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %321 = buffer %falseResult_65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer103"} : <i3>
    %322 = extui %321 {handshake.bb = 9 : ui32, handshake.name = "extui34"} : <i3> to <i4>
    %323 = constant %326 {handshake.bb = 9 : ui32, handshake.name = "constant33", value = 1 : i4} : <>, <i4>
    %324:2 = fork [2] %falseResult_69 {handshake.bb = 9 : ui32, handshake.name = "fork41"} : <>
    %325 = source {handshake.bb = 9 : ui32, handshake.name = "source16"} : <>
    %326 = source {handshake.bb = 9 : ui32, handshake.name = "source17"} : <>
    %327 = addi %322, %323 {handshake.bb = 9 : ui32, handshake.name = "addi13"} : <i4>
    %328:2 = fork [2] %327 {handshake.bb = 9 : ui32, handshake.name = "fork42"} : <i4>
    %329 = trunci %328#0 {handshake.bb = 9 : ui32, handshake.name = "trunci27"} : <i4> to <i3>
    %330 = constant %325 {handshake.bb = 9 : ui32, handshake.name = "constant34", value = 5 : i4} : <>, <i4>
    %331 = cmpi ult, %328#1, %330 {handshake.bb = 9 : ui32, handshake.name = "cmpi4"} : <i4>
    %332 = buffer %331, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer106"} : <i1>
    %333:4 = fork [4] %332 {handshake.bb = 9 : ui32, handshake.name = "fork43"} : <i1>
    %334 = buffer %329, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer105"} : <i3>
    %trueResult_70, %falseResult_71 = cond_br %333#0, %334 {handshake.bb = 9 : ui32, handshake.name = "cond_br35"} : <i1>, <i3>
    sink %falseResult_71 {handshake.name = "sink15"} : <i3>
    %trueResult_72, %falseResult_73 = cond_br %333#1, %falseResult_63 {handshake.bb = 9 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    sink %falseResult_73 {handshake.name = "sink16"} : <i32>
    %trueResult_74, %falseResult_75 = cond_br %333#2, %324#1 {handshake.bb = 9 : ui32, handshake.name = "cond_br37"} : <i1>, <>
    %335 = constant %324#0 {handshake.bb = 9 : ui32, handshake.name = "constant35", value = true} : <>, <i1>
    %trueResult_76, %falseResult_77 = cond_br %333#3, %335 {handshake.bb = 9 : ui32, handshake.name = "cond_br38"} : <i1>, <i1>
    sink %trueResult_76 {handshake.name = "sink17"} : <i1>
    %336 = extsi %falseResult_77 {handshake.bb = 9 : ui32, handshake.name = "extsi0"} : <i1> to <i32>
    %337 = mux %index_79 [%264, %336] {handshake.bb = 10 : ui32, handshake.name = "mux20"} : <i1>, [<i32>, <i32>] to <i32>
    %result_78, %index_79 = control_merge [%trueResult_14, %falseResult_75]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %338:2 = fork [2] %result_78 {handshake.bb = 10 : ui32, handshake.name = "fork44"} : <>
    end {handshake.bb = 10 : ui32, handshake.name = "end0"} %337, %memEnd_1, %memEnd, %0#1 : <i32>, <>, <>, <>
  }
}

