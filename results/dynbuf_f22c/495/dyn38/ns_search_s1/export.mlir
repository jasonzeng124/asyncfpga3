module {
  handshake.func @ns_search(%arg0: !handshake.channel<i32>, %arg1: memref<625xi32>, %arg2: memref<625xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["x", "keys", "answer", "keys_start", "answer_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [6 : ui32, 4 : ui32], "1" = [4 : ui32, 6 : ui32, 7 : ui32, 3 : ui32], "2" = [3 : ui32, 4 : ui32, 6 : ui32, 7 : ui32, 8 : ui32, 2 : ui32], "3" = [2 : ui32, 3 : ui32, 4 : ui32, 6 : ui32, 7 : ui32, 8 : ui32, 9 : ui32, 1 : ui32]}>, resNames = ["out0", "keys_end", "answer_end", "end"]} {
    %0:3 = fork [3] %arg5 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs, %memEnd = mem_controller[%arg2 : memref<625xi32>] %arg4 (%addressResult_24) %340#1 {connectedBlocks = [5 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller2"} :    (!handshake.channel<i10>) -> !handshake.channel<i32>
    %outputs_0:2, %memEnd_1 = mem_controller[%arg1 : memref<625xi32>] %arg3 (%addressResult, %addressResult_26) %340#0 {connectedBlocks = [4 : i32, 5 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i10>, !handshake.channel<i10>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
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
    %10 = buffer %4#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer102"} : <i3>
    %11 = mux %21#2 [%9, %trueResult_60] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %12:2 = fork [2] %11 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i3>
    %13 = buffer %trueResult_62, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer100"} : <i32>
    %14 = buffer %5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer103"} : <i32>
    %15 = buffer %14, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer104"} : <i32>
    %16 = mux %21#3 [%15, %13] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %17 = mux %21#1 [%10, %trueResult_64] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i3>, <i3>] to <i3>
    %18 = buffer %trueResult_66, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer101"} : <i3>
    %19 = mux %21#0 [%4#0, %18] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i3>, <i3>] to <i3>
    %result_2, %index_3 = control_merge [%7#1, %trueResult_68]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %20 = buffer %index_3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer87"} : <i1>
    %21:4 = fork [4] %20 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i1>
    %22:2 = fork [2] %result_2 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <>
    %23 = buffer %22#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer88"} : <>
    %24 = constant %23 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %25 = extui %24 {handshake.bb = 3 : ui32, handshake.name = "extui14"} : <i1> to <i3>
    %26 = buffer %19, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer86"} : <i3>
    %27 = buffer %25, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer60"} : <i3>
    %28 = buffer %47#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer66"} : <i1>
    %29 = buffer %28, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer67"} : <i1>
    %30 = buffer %trueResult_46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer84"} : <i3>
    %31 = mux %29 [%27, %30] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i3>, <i3>] to <i3>
    %32:2 = fork [2] %31 {handshake.bb = 3 : ui32, handshake.name = "fork7"} : <i3>
    %33 = buffer %47#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer68"} : <i1>
    %34 = buffer %16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer89"} : <i32>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer90"} : <i32>
    %36 = mux %33 [%35, %trueResult_48] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %37 = mux %47#1 [%17, %trueResult_50] {handshake.bb = 3 : ui32, handshake.name = "mux8"} : <i1>, [<i3>, <i3>] to <i3>
    %38 = buffer %47#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer65"} : <i1>
    %39 = buffer %trueResult_52, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer85"} : <i3>
    %40 = mux %38 [%26, %39] {handshake.bb = 3 : ui32, handshake.name = "mux9"} : <i1>, [<i3>, <i3>] to <i3>
    %41 = buffer %12#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer91"} : <i3>
    %42 = mux %47#3 [%41, %trueResult_54] {handshake.bb = 3 : ui32, handshake.name = "mux10"} : <i1>, [<i3>, <i3>] to <i3>
    %43 = mux %47#2 [%12#0, %trueResult_56] {handshake.bb = 3 : ui32, handshake.name = "mux11"} : <i1>, [<i3>, <i3>] to <i3>
    %44 = buffer %22#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer92"} : <>
    %45 = buffer %44, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer93"} : <>
    %result_4, %index_5 = control_merge [%45, %trueResult_58]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %46 = buffer %index_5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer64"} : <i1>
    %47:6 = fork [6] %46 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i1>
    %48 = buffer %result_4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer63"} : <>
    %49:2 = fork [2] %48 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <>
    %50 = constant %49#0 {handshake.bb = 3 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %51 = extui %50 {handshake.bb = 4 : ui32, handshake.name = "extui15"} : <i1> to <i3>
    %52 = buffer %37, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer61"} : <i3>
    %53 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer62"} : <i3>
    %54 = buffer %trueResult_28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer52"} : <i3>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer53"} : <i3>
    %56 = mux %94#6 [%51, %55] {handshake.bb = 4 : ui32, handshake.name = "mux12"} : <i1>, [<i3>, <i3>] to <i3>
    %57:2 = fork [2] %56 {handshake.bb = 4 : ui32, handshake.name = "fork10"} : <i3>
    %58 = extui %57#0 {handshake.bb = 4 : ui32, handshake.name = "extui16"} : <i3> to <i10>
    %59 = buffer %94#7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer19"} : <i1>
    %60 = mux %59 [%36, %trueResult_30] {handshake.bb = 4 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %61:2 = fork [2] %60 {handshake.bb = 4 : ui32, handshake.name = "fork11"} : <i32>
    %62 = buffer %trueResult_32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer54"} : <i3>
    %63 = mux %94#1 [%52, %62] {handshake.bb = 4 : ui32, handshake.name = "mux14"} : <i1>, [<i3>, <i3>] to <i3>
    %64 = buffer %94#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer16"} : <i1>
    %65 = buffer %40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer69"} : <i3>
    %66 = mux %64 [%65, %trueResult_34] {handshake.bb = 4 : ui32, handshake.name = "mux15"} : <i1>, [<i3>, <i3>] to <i3>
    %67:3 = fork [3] %66 {handshake.bb = 4 : ui32, handshake.name = "fork12"} : <i3>
    %68 = extui %67#0 {handshake.bb = 4 : ui32, handshake.name = "extui17"} : <i3> to <i10>
    %69 = extui %67#2 {handshake.bb = 4 : ui32, handshake.name = "extui18"} : <i3> to <i64>
    %70:5 = fork [5] %69 {handshake.bb = 4 : ui32, handshake.name = "fork13"} : <i64>
    %71 = buffer %trueResult_36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer55"} : <i3>
    %72 = buffer %71, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer56"} : <i3>
    %73 = buffer %42, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer70"} : <i3>
    %74 = mux %94#3 [%73, %72] {handshake.bb = 4 : ui32, handshake.name = "mux16"} : <i1>, [<i3>, <i3>] to <i3>
    %75 = buffer %trueResult_38, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer57"} : <i3>
    %76 = mux %94#2 [%53, %75] {handshake.bb = 4 : ui32, handshake.name = "mux17"} : <i1>, [<i3>, <i3>] to <i3>
    %77:3 = fork [3] %76 {handshake.bb = 4 : ui32, handshake.name = "fork14"} : <i3>
    %78 = buffer %77#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer7"} : <i3>
    %79 = extui %78 {handshake.bb = 4 : ui32, handshake.name = "extui19"} : <i3> to <i10>
    %80 = extui %77#2 {handshake.bb = 4 : ui32, handshake.name = "extui20"} : <i3> to <i64>
    %81 = buffer %80, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer10"} : <i64>
    %82:2 = fork [2] %81 {handshake.bb = 4 : ui32, handshake.name = "fork15"} : <i64>
    %83 = buffer %94#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer18"} : <i1>
    %84 = buffer %32#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer71"} : <i3>
    %85 = mux %83 [%84, %trueResult_40] {handshake.bb = 4 : ui32, handshake.name = "mux18"} : <i1>, [<i3>, <i3>] to <i3>
    %86 = buffer %94#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer17"} : <i1>
    %87 = buffer %trueResult_42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer58"} : <i3>
    %88 = mux %86 [%32#0, %87] {handshake.bb = 4 : ui32, handshake.name = "mux19"} : <i1>, [<i3>, <i3>] to <i3>
    %89:3 = fork [3] %88 {handshake.bb = 4 : ui32, handshake.name = "fork16"} : <i3>
    %90 = buffer %89#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer12"} : <i3>
    %91 = extui %90 {handshake.bb = 4 : ui32, handshake.name = "extui21"} : <i3> to <i10>
    %92 = extui %89#2 {handshake.bb = 4 : ui32, handshake.name = "extui22"} : <i3> to <i64>
    %93 = buffer %trueResult_44, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer59"} : <>
    %result_6, %index_7 = control_merge [%49#1, %93]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %94:8 = fork [8] %index_7 {handshake.bb = 4 : ui32, handshake.name = "fork17"} : <i1>
    %95 = source {handshake.bb = 4 : ui32, handshake.name = "source0"} : <>
    %96 = constant %95 {handshake.bb = 4 : ui32, handshake.name = "constant14", value = 5 : i64} : <>, <i64>
    %97 = source {handshake.bb = 4 : ui32, handshake.name = "source1"} : <>
    %98 = constant %97 {handshake.bb = 4 : ui32, handshake.name = "constant15", value = 6 : i64} : <>, <i64>
    %99 = source {handshake.bb = 4 : ui32, handshake.name = "source2"} : <>
    %100 = constant %99 {handshake.bb = 4 : ui32, handshake.name = "constant16", value = 4 : i64} : <>, <i64>
    %101:2 = fork [2] %100 {handshake.bb = 4 : ui32, handshake.name = "fork18"} : <i64>
    %102 = source {handshake.bb = 4 : ui32, handshake.name = "source3"} : <>
    %103 = constant %102 {handshake.bb = 4 : ui32, handshake.name = "constant17", value = 3 : i64} : <>, <i64>
    %104:2 = fork [2] %103 {handshake.bb = 4 : ui32, handshake.name = "fork19"} : <i64>
    %105 = source {handshake.bb = 4 : ui32, handshake.name = "source4"} : <>
    %106 = constant %105 {handshake.bb = 4 : ui32, handshake.name = "constant18", value = 2 : i64} : <>, <i64>
    %107:2 = fork [2] %106 {handshake.bb = 4 : ui32, handshake.name = "fork20"} : <i64>
    %108 = shli %70#0, %107#1 {handshake.bb = 4 : ui32, handshake.name = "shli0"} : <i64>
    %109 = trunci %108 {handshake.bb = 4 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %110 = shli %70#1, %104#1 {handshake.bb = 4 : ui32, handshake.name = "shli1"} : <i64>
    %111 = trunci %110 {handshake.bb = 4 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %112 = buffer %109, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer20"} : <i10>
    %113 = buffer %111, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer21"} : <i10>
    %114 = addi %112, %113 {handshake.bb = 4 : ui32, handshake.name = "addi14"} : <i10>
    %115 = buffer %68, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer5"} : <i10>
    %116 = addi %115, %114 {handshake.bb = 4 : ui32, handshake.name = "addi15"} : <i10>
    %117 = shli %70#2, %101#1 {handshake.bb = 4 : ui32, handshake.name = "shli2"} : <i64>
    %118 = buffer %117, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer22"} : <i64>
    %119 = trunci %118 {handshake.bb = 4 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %120 = shli %70#3, %96 {handshake.bb = 4 : ui32, handshake.name = "shli3"} : <i64>
    %121 = trunci %120 {handshake.bb = 4 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %122 = shli %70#4, %98 {handshake.bb = 4 : ui32, handshake.name = "shli4"} : <i64>
    %123 = trunci %122 {handshake.bb = 4 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %124 = buffer %121, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer23"} : <i10>
    %125 = buffer %123, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer24"} : <i10>
    %126 = addi %124, %125 {handshake.bb = 4 : ui32, handshake.name = "addi16"} : <i10>
    %127 = addi %119, %126 {handshake.bb = 4 : ui32, handshake.name = "addi17"} : <i10>
    %128 = addi %116, %127 {handshake.bb = 4 : ui32, handshake.name = "addi18"} : <i10>
    %129 = shli %82#0, %104#0 {handshake.bb = 4 : ui32, handshake.name = "shli5"} : <i64>
    %130 = trunci %129 {handshake.bb = 4 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %131 = shli %82#1, %101#0 {handshake.bb = 4 : ui32, handshake.name = "shli6"} : <i64>
    %132 = buffer %131, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer26"} : <i64>
    %133 = trunci %132 {handshake.bb = 4 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %134 = buffer %130, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer25"} : <i10>
    %135 = addi %134, %133 {handshake.bb = 4 : ui32, handshake.name = "addi19"} : <i10>
    %136 = addi %79, %135 {handshake.bb = 4 : ui32, handshake.name = "addi20"} : <i10>
    %137 = shli %92, %107#0 {handshake.bb = 4 : ui32, handshake.name = "shli7"} : <i64>
    %138 = buffer %137, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer27"} : <i64>
    %139 = trunci %138 {handshake.bb = 4 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %140 = addi %91, %139 {handshake.bb = 4 : ui32, handshake.name = "addi21"} : <i10>
    %141 = addi %128, %136 {handshake.bb = 4 : ui32, handshake.name = "addi0"} : <i10>
    %142 = buffer %58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer2"} : <i10>
    %143 = addi %140, %142 {handshake.bb = 4 : ui32, handshake.name = "addi1"} : <i10>
    %144 = buffer %141, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer28"} : <i10>
    %145 = addi %144, %143 {handshake.bb = 4 : ui32, handshake.name = "addi2"} : <i10>
    %146 = buffer %145, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer29"} : <i10>
    %addressResult, %dataResult = load[%146] %outputs_0#0 {handshake.bb = 4 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %147 = cmpi eq, %dataResult, %61#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi0"} : <i32>
    %148 = buffer %147, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer30"} : <i1>
    %149:9 = fork [9] %148 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i1>
    %150 = buffer %63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer3"} : <i3>
    %trueResult, %falseResult = cond_br %149#1, %150 {handshake.bb = 4 : ui32, handshake.name = "cond_br5"} : <i1>, <i3>
    %151 = buffer %74, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer6"} : <i3>
    %trueResult_8, %falseResult_9 = cond_br %149#3, %151 {handshake.bb = 4 : ui32, handshake.name = "cond_br6"} : <i1>, <i3>
    %152 = buffer %85, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer11"} : <i3>
    %trueResult_10, %falseResult_11 = cond_br %149#5, %152 {handshake.bb = 4 : ui32, handshake.name = "cond_br7"} : <i1>, <i3>
    %153 = buffer %57#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer0"} : <i3>
    %154 = buffer %153, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer1"} : <i3>
    %trueResult_12, %falseResult_13 = cond_br %149#6, %154 {handshake.bb = 4 : ui32, handshake.name = "cond_br8"} : <i1>, <i3>
    %155 = buffer %result_6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer14"} : <>
    %156 = buffer %155, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer15"} : <>
    %157 = buffer %149#8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer31"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %157, %156 {handshake.bb = 4 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %trueResult_16, %falseResult_17 = cond_br %149#7, %61#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    sink %trueResult_16 {handshake.name = "sink0"} : <i32>
    %158 = buffer %67#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer4"} : <i3>
    %trueResult_18, %falseResult_19 = cond_br %149#0, %158 {handshake.bb = 4 : ui32, handshake.name = "cond_br11"} : <i1>, <i3>
    sink %trueResult_18 {handshake.name = "sink1"} : <i3>
    %159 = buffer %77#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer8"} : <i3>
    %160 = buffer %159, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer9"} : <i3>
    %trueResult_20, %falseResult_21 = cond_br %149#2, %160 {handshake.bb = 4 : ui32, handshake.name = "cond_br12"} : <i1>, <i3>
    sink %trueResult_20 {handshake.name = "sink2"} : <i3>
    %161 = buffer %89#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer13"} : <i3>
    %trueResult_22, %falseResult_23 = cond_br %149#4, %161 {handshake.bb = 4 : ui32, handshake.name = "cond_br13"} : <i1>, <i3>
    sink %trueResult_22 {handshake.name = "sink3"} : <i3>
    %162:4 = fork [4] %trueResult {handshake.bb = 5 : ui32, handshake.name = "fork22"} : <i3>
    %163 = extui %162#0 {handshake.bb = 5 : ui32, handshake.name = "extui23"} : <i3> to <i10>
    %164 = extui %162#1 {handshake.bb = 5 : ui32, handshake.name = "extui24"} : <i3> to <i10>
    %165:4 = fork [4] %trueResult_8 {handshake.bb = 5 : ui32, handshake.name = "fork23"} : <i3>
    %166 = extui %165#0 {handshake.bb = 5 : ui32, handshake.name = "extui25"} : <i3> to <i10>
    %167 = extui %165#1 {handshake.bb = 5 : ui32, handshake.name = "extui26"} : <i3> to <i10>
    %168:4 = fork [4] %trueResult_10 {handshake.bb = 5 : ui32, handshake.name = "fork24"} : <i3>
    %169 = extui %168#0 {handshake.bb = 5 : ui32, handshake.name = "extui27"} : <i3> to <i10>
    %170 = extui %168#1 {handshake.bb = 5 : ui32, handshake.name = "extui28"} : <i3> to <i10>
    %171:2 = fork [2] %trueResult_12 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <i3>
    %172 = extui %171#0 {handshake.bb = 5 : ui32, handshake.name = "extui29"} : <i3> to <i10>
    %173 = extui %171#1 {handshake.bb = 5 : ui32, handshake.name = "extui30"} : <i3> to <i10>
    %174 = source {handshake.bb = 5 : ui32, handshake.name = "source5"} : <>
    %175 = constant %174 {handshake.bb = 5 : ui32, handshake.name = "constant19", value = 5 : i64} : <>, <i64>
    %176:2 = fork [2] %175 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i64>
    %177 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %178 = constant %177 {handshake.bb = 5 : ui32, handshake.name = "constant20", value = 6 : i64} : <>, <i64>
    %179:2 = fork [2] %178 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i64>
    %180 = source {handshake.bb = 5 : ui32, handshake.name = "source7"} : <>
    %181 = constant %180 {handshake.bb = 5 : ui32, handshake.name = "constant21", value = 4 : i64} : <>, <i64>
    %182:4 = fork [4] %181 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i64>
    %183 = source {handshake.bb = 5 : ui32, handshake.name = "source8"} : <>
    %184 = constant %183 {handshake.bb = 5 : ui32, handshake.name = "constant22", value = 3 : i64} : <>, <i64>
    %185:4 = fork [4] %184 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <i64>
    %186 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %187 = constant %186 {handshake.bb = 5 : ui32, handshake.name = "constant23", value = 2 : i64} : <>, <i64>
    %188:4 = fork [4] %187 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i64>
    %189 = extui %162#3 {handshake.bb = 5 : ui32, handshake.name = "extui4"} : <i3> to <i64>
    %190:5 = fork [5] %189 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i64>
    %191 = extui %165#3 {handshake.bb = 5 : ui32, handshake.name = "extui5"} : <i3> to <i64>
    %192:2 = fork [2] %191 {handshake.bb = 5 : ui32, handshake.name = "fork32"} : <i64>
    %193 = extui %168#3 {handshake.bb = 5 : ui32, handshake.name = "extui6"} : <i3> to <i64>
    %194 = shli %190#4, %188#3 {handshake.bb = 5 : ui32, handshake.name = "shli8"} : <i64>
    %195 = trunci %194 {handshake.bb = 5 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %196 = shli %190#3, %185#3 {handshake.bb = 5 : ui32, handshake.name = "shli9"} : <i64>
    %197 = trunci %196 {handshake.bb = 5 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %198 = addi %195, %197 {handshake.bb = 5 : ui32, handshake.name = "addi22"} : <i10>
    %199 = addi %163, %198 {handshake.bb = 5 : ui32, handshake.name = "addi23"} : <i10>
    %200 = shli %190#2, %182#3 {handshake.bb = 5 : ui32, handshake.name = "shli10"} : <i64>
    %201 = trunci %200 {handshake.bb = 5 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %202 = shli %190#1, %176#1 {handshake.bb = 5 : ui32, handshake.name = "shli11"} : <i64>
    %203 = trunci %202 {handshake.bb = 5 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %204 = shli %190#0, %179#1 {handshake.bb = 5 : ui32, handshake.name = "shli12"} : <i64>
    %205 = trunci %204 {handshake.bb = 5 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %206 = addi %203, %205 {handshake.bb = 5 : ui32, handshake.name = "addi24"} : <i10>
    %207 = addi %201, %206 {handshake.bb = 5 : ui32, handshake.name = "addi25"} : <i10>
    %208 = addi %199, %207 {handshake.bb = 5 : ui32, handshake.name = "addi26"} : <i10>
    %209 = shli %192#1, %185#2 {handshake.bb = 5 : ui32, handshake.name = "shli13"} : <i64>
    %210 = trunci %209 {handshake.bb = 5 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %211 = shli %192#0, %182#2 {handshake.bb = 5 : ui32, handshake.name = "shli14"} : <i64>
    %212 = trunci %211 {handshake.bb = 5 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %213 = addi %210, %212 {handshake.bb = 5 : ui32, handshake.name = "addi27"} : <i10>
    %214 = addi %166, %213 {handshake.bb = 5 : ui32, handshake.name = "addi28"} : <i10>
    %215 = shli %193, %188#2 {handshake.bb = 5 : ui32, handshake.name = "shli15"} : <i64>
    %216 = trunci %215 {handshake.bb = 5 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %217 = addi %169, %216 {handshake.bb = 5 : ui32, handshake.name = "addi29"} : <i10>
    %218 = addi %208, %214 {handshake.bb = 5 : ui32, handshake.name = "addi3"} : <i10>
    %219 = addi %217, %172 {handshake.bb = 5 : ui32, handshake.name = "addi4"} : <i10>
    %220 = addi %218, %219 {handshake.bb = 5 : ui32, handshake.name = "addi5"} : <i10>
    %addressResult_24, %dataResult_25 = load[%220] %outputs {handshake.bb = 5 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i10>, <i32>, <i10>, <i32>
    %221 = extui %162#2 {handshake.bb = 5 : ui32, handshake.name = "extui8"} : <i3> to <i64>
    %222:5 = fork [5] %221 {handshake.bb = 5 : ui32, handshake.name = "fork33"} : <i64>
    %223 = extui %165#2 {handshake.bb = 5 : ui32, handshake.name = "extui9"} : <i3> to <i64>
    %224:2 = fork [2] %223 {handshake.bb = 5 : ui32, handshake.name = "fork34"} : <i64>
    %225 = extui %168#2 {handshake.bb = 5 : ui32, handshake.name = "extui10"} : <i3> to <i64>
    %226 = shli %222#4, %188#1 {handshake.bb = 5 : ui32, handshake.name = "shli16"} : <i64>
    %227 = trunci %226 {handshake.bb = 5 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %228 = shli %222#3, %185#1 {handshake.bb = 5 : ui32, handshake.name = "shli17"} : <i64>
    %229 = trunci %228 {handshake.bb = 5 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %230 = addi %227, %229 {handshake.bb = 5 : ui32, handshake.name = "addi30"} : <i10>
    %231 = addi %164, %230 {handshake.bb = 5 : ui32, handshake.name = "addi31"} : <i10>
    %232 = shli %222#2, %182#1 {handshake.bb = 5 : ui32, handshake.name = "shli18"} : <i64>
    %233 = trunci %232 {handshake.bb = 5 : ui32, handshake.name = "trunci18"} : <i64> to <i10>
    %234 = shli %222#1, %176#0 {handshake.bb = 5 : ui32, handshake.name = "shli19"} : <i64>
    %235 = trunci %234 {handshake.bb = 5 : ui32, handshake.name = "trunci19"} : <i64> to <i10>
    %236 = shli %222#0, %179#0 {handshake.bb = 5 : ui32, handshake.name = "shli20"} : <i64>
    %237 = trunci %236 {handshake.bb = 5 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %238 = addi %235, %237 {handshake.bb = 5 : ui32, handshake.name = "addi32"} : <i10>
    %239 = addi %233, %238 {handshake.bb = 5 : ui32, handshake.name = "addi33"} : <i10>
    %240 = addi %231, %239 {handshake.bb = 5 : ui32, handshake.name = "addi34"} : <i10>
    %241 = shli %224#1, %185#0 {handshake.bb = 5 : ui32, handshake.name = "shli21"} : <i64>
    %242 = trunci %241 {handshake.bb = 5 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %243 = shli %224#0, %182#0 {handshake.bb = 5 : ui32, handshake.name = "shli22"} : <i64>
    %244 = trunci %243 {handshake.bb = 5 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %245 = addi %242, %244 {handshake.bb = 5 : ui32, handshake.name = "addi35"} : <i10>
    %246 = addi %167, %245 {handshake.bb = 5 : ui32, handshake.name = "addi36"} : <i10>
    %247 = shli %225, %188#0 {handshake.bb = 5 : ui32, handshake.name = "shli23"} : <i64>
    %248 = trunci %247 {handshake.bb = 5 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %249 = addi %170, %248 {handshake.bb = 5 : ui32, handshake.name = "addi37"} : <i10>
    %250 = addi %240, %246 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i10>
    %251 = addi %249, %173 {handshake.bb = 5 : ui32, handshake.name = "addi7"} : <i10>
    %252 = addi %250, %251 {handshake.bb = 5 : ui32, handshake.name = "addi8"} : <i10>
    %addressResult_26, %dataResult_27 = load[%252] %outputs_0#1 {handshake.bb = 5 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %253 = buffer %dataResult_25, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer107"} : <i32>
    %254 = buffer %dataResult_27, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer108"} : <i32>
    %255 = addi %253, %254 {handshake.bb = 5 : ui32, handshake.name = "addi9"} : <i32>
    %256 = buffer %falseResult_17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer34"} : <i32>
    %257 = buffer %256, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer35"} : <i32>
    %258 = buffer %falseResult, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer32"} : <i3>
    %259 = buffer %258, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer33"} : <i3>
    %260 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer36"} : <i3>
    %261 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer37"} : <i3>
    %262 = extui %falseResult_13 {handshake.bb = 6 : ui32, handshake.name = "extui31"} : <i3> to <i4>
    %263 = constant %265 {handshake.bb = 6 : ui32, handshake.name = "constant5", value = 1 : i4} : <>, <i4>
    %264 = source {handshake.bb = 6 : ui32, handshake.name = "source10"} : <>
    %265 = source {handshake.bb = 6 : ui32, handshake.name = "source11"} : <>
    %266 = addi %262, %263 {handshake.bb = 6 : ui32, handshake.name = "addi10"} : <i4>
    %267 = buffer %266, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer42"} : <i4>
    %268:2 = fork [2] %267 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i4>
    %269 = trunci %268#0 {handshake.bb = 6 : ui32, handshake.name = "trunci24"} : <i4> to <i3>
    %270 = constant %264 {handshake.bb = 6 : ui32, handshake.name = "constant6", value = 5 : i4} : <>, <i4>
    %271 = cmpi ult, %268#1, %270 {handshake.bb = 6 : ui32, handshake.name = "cmpi1"} : <i4>
    %272:9 = fork [9] %271 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %272#0, %269 {handshake.bb = 6 : ui32, handshake.name = "cond_br14"} : <i1>, <i3>
    sink %falseResult_29 {handshake.name = "sink6"} : <i3>
    %273 = buffer %272#7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer49"} : <i1>
    %274 = buffer %273, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer50"} : <i1>
    %trueResult_30, %falseResult_31 = cond_br %274, %257 {handshake.bb = 6 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %275 = buffer %259, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer38"} : <i3>
    %276 = buffer %272#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer45"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %276, %275 {handshake.bb = 6 : ui32, handshake.name = "cond_br16"} : <i1>, <i3>
    %277 = buffer %272#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer43"} : <i1>
    %278 = buffer %277, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer44"} : <i1>
    %trueResult_34, %falseResult_35 = cond_br %278, %260 {handshake.bb = 6 : ui32, handshake.name = "cond_br17"} : <i1>, <i3>
    %279 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer39"} : <i3>
    %trueResult_36, %falseResult_37 = cond_br %272#4, %279 {handshake.bb = 6 : ui32, handshake.name = "cond_br18"} : <i1>, <i3>
    %280 = buffer %272#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer46"} : <i1>
    %trueResult_38, %falseResult_39 = cond_br %280, %261 {handshake.bb = 6 : ui32, handshake.name = "cond_br19"} : <i1>, <i3>
    %281 = buffer %falseResult_11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer40"} : <i3>
    %282 = buffer %272#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer47"} : <i1>
    %283 = buffer %282, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer48"} : <i1>
    %trueResult_40, %falseResult_41 = cond_br %283, %281 {handshake.bb = 6 : ui32, handshake.name = "cond_br20"} : <i1>, <i3>
    %284 = buffer %falseResult_23, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer41"} : <i3>
    %trueResult_42, %falseResult_43 = cond_br %272#5, %284 {handshake.bb = 6 : ui32, handshake.name = "cond_br21"} : <i1>, <i3>
    sink %falseResult_43 {handshake.name = "sink7"} : <i3>
    %285 = buffer %272#8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer51"} : <i1>
    %trueResult_44, %falseResult_45 = cond_br %285, %falseResult_15 {handshake.bb = 6 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %286 = buffer %falseResult_31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer72"} : <i32>
    %287 = buffer %falseResult_37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer73"} : <i3>
    %288 = buffer %falseResult_39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer74"} : <i3>
    %289 = buffer %falseResult_41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer76"} : <i3>
    %290 = extui %289 {handshake.bb = 7 : ui32, handshake.name = "extui32"} : <i3> to <i4>
    %291 = constant %294 {handshake.bb = 7 : ui32, handshake.name = "constant7", value = 1 : i4} : <>, <i4>
    %292 = buffer %falseResult_45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer75"} : <>
    %293 = source {handshake.bb = 7 : ui32, handshake.name = "source12"} : <>
    %294 = source {handshake.bb = 7 : ui32, handshake.name = "source13"} : <>
    %295 = buffer %290, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer77"} : <i4>
    %296 = addi %295, %291 {handshake.bb = 7 : ui32, handshake.name = "addi11"} : <i4>
    %297:2 = fork [2] %296 {handshake.bb = 7 : ui32, handshake.name = "fork37"} : <i4>
    %298 = buffer %297#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer79"} : <i4>
    %299 = trunci %298 {handshake.bb = 7 : ui32, handshake.name = "trunci25"} : <i4> to <i3>
    %300 = constant %293 {handshake.bb = 7 : ui32, handshake.name = "constant8", value = 5 : i4} : <>, <i4>
    %301 = cmpi ult, %297#1, %300 {handshake.bb = 7 : ui32, handshake.name = "cmpi2"} : <i4>
    %302 = buffer %301, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer80"} : <i1>
    %303:7 = fork [7] %302 {handshake.bb = 7 : ui32, handshake.name = "fork38"} : <i1>
    %trueResult_46, %falseResult_47 = cond_br %303#0, %299 {handshake.bb = 7 : ui32, handshake.name = "cond_br23"} : <i1>, <i3>
    sink %falseResult_47 {handshake.name = "sink9"} : <i3>
    %304 = buffer %303#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer82"} : <i1>
    %trueResult_48, %falseResult_49 = cond_br %304, %286 {handshake.bb = 7 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    %305 = buffer %303#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer81"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %305, %falseResult_33 {handshake.bb = 7 : ui32, handshake.name = "cond_br25"} : <i1>, <i3>
    %trueResult_52, %falseResult_53 = cond_br %303#1, %falseResult_35 {handshake.bb = 7 : ui32, handshake.name = "cond_br26"} : <i1>, <i3>
    %trueResult_54, %falseResult_55 = cond_br %303#4, %287 {handshake.bb = 7 : ui32, handshake.name = "cond_br27"} : <i1>, <i3>
    %trueResult_56, %falseResult_57 = cond_br %303#3, %288 {handshake.bb = 7 : ui32, handshake.name = "cond_br28"} : <i1>, <i3>
    sink %falseResult_57 {handshake.name = "sink10"} : <i3>
    %306 = buffer %292, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer78"} : <>
    %307 = buffer %303#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer83"} : <i1>
    %trueResult_58, %falseResult_59 = cond_br %307, %306 {handshake.bb = 7 : ui32, handshake.name = "cond_br29"} : <i1>, <>
    %308 = buffer %falseResult_55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer94"} : <i3>
    %309 = buffer %308, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer95"} : <i3>
    %310 = buffer %309, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer97"} : <i3>
    %311 = extui %310 {handshake.bb = 8 : ui32, handshake.name = "extui33"} : <i3> to <i4>
    %312 = constant %314 {handshake.bb = 8 : ui32, handshake.name = "constant9", value = 1 : i4} : <>, <i4>
    %313 = source {handshake.bb = 8 : ui32, handshake.name = "source14"} : <>
    %314 = source {handshake.bb = 8 : ui32, handshake.name = "source15"} : <>
    %315 = addi %311, %312 {handshake.bb = 8 : ui32, handshake.name = "addi12"} : <i4>
    %316:2 = fork [2] %315 {handshake.bb = 8 : ui32, handshake.name = "fork39"} : <i4>
    %317 = trunci %316#0 {handshake.bb = 8 : ui32, handshake.name = "trunci26"} : <i4> to <i3>
    %318 = constant %313 {handshake.bb = 8 : ui32, handshake.name = "constant10", value = 5 : i4} : <>, <i4>
    %319 = cmpi ult, %316#1, %318 {handshake.bb = 8 : ui32, handshake.name = "cmpi3"} : <i4>
    %320:5 = fork [5] %319 {handshake.bb = 8 : ui32, handshake.name = "fork40"} : <i1>
    %trueResult_60, %falseResult_61 = cond_br %320#0, %317 {handshake.bb = 8 : ui32, handshake.name = "cond_br30"} : <i1>, <i3>
    sink %falseResult_61 {handshake.name = "sink12"} : <i3>
    %321 = buffer %320#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer98"} : <i1>
    %trueResult_62, %falseResult_63 = cond_br %321, %falseResult_49 {handshake.bb = 8 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    %trueResult_64, %falseResult_65 = cond_br %320#2, %falseResult_51 {handshake.bb = 8 : ui32, handshake.name = "cond_br32"} : <i1>, <i3>
    %322 = buffer %falseResult_53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer96"} : <i3>
    %trueResult_66, %falseResult_67 = cond_br %320#1, %322 {handshake.bb = 8 : ui32, handshake.name = "cond_br33"} : <i1>, <i3>
    sink %falseResult_67 {handshake.name = "sink13"} : <i3>
    %323 = buffer %320#4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer99"} : <i1>
    %trueResult_68, %falseResult_69 = cond_br %323, %falseResult_59 {handshake.bb = 8 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %324 = buffer %falseResult_65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer105"} : <i3>
    %325 = extui %324 {handshake.bb = 9 : ui32, handshake.name = "extui34"} : <i3> to <i4>
    %326 = constant %329 {handshake.bb = 9 : ui32, handshake.name = "constant33", value = 1 : i4} : <>, <i4>
    %327:2 = fork [2] %falseResult_69 {handshake.bb = 9 : ui32, handshake.name = "fork41"} : <>
    %328 = source {handshake.bb = 9 : ui32, handshake.name = "source16"} : <>
    %329 = source {handshake.bb = 9 : ui32, handshake.name = "source17"} : <>
    %330 = buffer %325, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer106"} : <i4>
    %331 = addi %330, %326 {handshake.bb = 9 : ui32, handshake.name = "addi13"} : <i4>
    %332:2 = fork [2] %331 {handshake.bb = 9 : ui32, handshake.name = "fork42"} : <i4>
    %333 = trunci %332#0 {handshake.bb = 9 : ui32, handshake.name = "trunci27"} : <i4> to <i3>
    %334 = constant %328 {handshake.bb = 9 : ui32, handshake.name = "constant34", value = 5 : i4} : <>, <i4>
    %335 = cmpi ult, %332#1, %334 {handshake.bb = 9 : ui32, handshake.name = "cmpi4"} : <i4>
    %336:4 = fork [4] %335 {handshake.bb = 9 : ui32, handshake.name = "fork43"} : <i1>
    %trueResult_70, %falseResult_71 = cond_br %336#0, %333 {handshake.bb = 9 : ui32, handshake.name = "cond_br35"} : <i1>, <i3>
    sink %falseResult_71 {handshake.name = "sink15"} : <i3>
    %trueResult_72, %falseResult_73 = cond_br %336#1, %falseResult_63 {handshake.bb = 9 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    sink %falseResult_73 {handshake.name = "sink16"} : <i32>
    %trueResult_74, %falseResult_75 = cond_br %336#2, %327#1 {handshake.bb = 9 : ui32, handshake.name = "cond_br37"} : <i1>, <>
    %337 = constant %327#0 {handshake.bb = 9 : ui32, handshake.name = "constant35", value = true} : <>, <i1>
    %trueResult_76, %falseResult_77 = cond_br %336#3, %337 {handshake.bb = 9 : ui32, handshake.name = "cond_br38"} : <i1>, <i1>
    sink %trueResult_76 {handshake.name = "sink17"} : <i1>
    %338 = extsi %falseResult_77 {handshake.bb = 9 : ui32, handshake.name = "extsi0"} : <i1> to <i32>
    %339 = mux %index_79 [%255, %338] {handshake.bb = 10 : ui32, handshake.name = "mux20"} : <i1>, [<i32>, <i32>] to <i32>
    %result_78, %index_79 = control_merge [%trueResult_14, %falseResult_75]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %340:2 = fork [2] %result_78 {handshake.bb = 10 : ui32, handshake.name = "fork44"} : <>
    end {handshake.bb = 10 : ui32, handshake.name = "end0"} %339, %memEnd_1, %memEnd, %0#1 : <i32>, <>, <>, <>
  }
}

