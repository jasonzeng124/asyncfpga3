module {
  handshake.func @ns_search(%arg0: !handshake.channel<i32>, %arg1: memref<625xi32>, %arg2: memref<625xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["x", "keys", "answer", "keys_start", "answer_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [6 : ui32, 4 : ui32], "1" = [4 : ui32, 6 : ui32, 7 : ui32, 3 : ui32], "2" = [3 : ui32, 4 : ui32, 6 : ui32, 7 : ui32, 8 : ui32, 2 : ui32], "3" = [2 : ui32, 3 : ui32, 4 : ui32, 6 : ui32, 7 : ui32, 8 : ui32, 9 : ui32, 1 : ui32]}>, resNames = ["out0", "keys_end", "answer_end", "end"]} {
    %0:3 = fork [3] %arg5 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs, %memEnd = mem_controller[%arg2 : memref<625xi32>] %arg4 (%addressResult_24) %311#1 {connectedBlocks = [5 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller2"} :    (!handshake.channel<i10>) -> !handshake.channel<i32>
    %outputs_0:2, %memEnd_1 = mem_controller[%arg1 : memref<625xi32>] %arg3 (%addressResult, %addressResult_26) %311#0 {connectedBlocks = [4 : i32, 5 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i10>, !handshake.channel<i10>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui12"} : <i1> to <i3>
    %3 = mux %8#0 [%2, %trueResult_70] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i3>, <i3>] to <i3>
    %4:2 = fork [2] %3 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i3>
    %5 = mux %8#1 [%arg0, %trueResult_72] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %6 = buffer %trueResult_74, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer79"} : <>
    %result, %index = control_merge [%0#2, %6]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %7 = buffer %index, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer72"} : <i1>
    %8:2 = fork [2] %7 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %9:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <>
    %10 = constant %9#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %11 = extui %10 {handshake.bb = 2 : ui32, handshake.name = "extui13"} : <i1> to <i3>
    %12 = buffer %9#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer73"} : <>
    %13 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer65"} : <i3>
    %14 = mux %20#2 [%13, %trueResult_60] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %15:2 = fork [2] %14 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i3>
    %16 = mux %20#3 [%5, %trueResult_62] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %17 = mux %20#1 [%4#1, %trueResult_64] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i3>, <i3>] to <i3>
    %18 = mux %20#0 [%4#0, %trueResult_66] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i3>, <i3>] to <i3>
    %result_2, %index_3 = control_merge [%12, %trueResult_68]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %19 = buffer %index_3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer66"} : <i1>
    %20:4 = fork [4] %19 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i1>
    %21:2 = fork [2] %result_2 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <>
    %22 = constant %21#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %23 = extui %22 {handshake.bb = 3 : ui32, handshake.name = "extui14"} : <i1> to <i3>
    %24 = mux %34#4 [%23, %trueResult_46] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i3>, <i3>] to <i3>
    %25:2 = fork [2] %24 {handshake.bb = 3 : ui32, handshake.name = "fork7"} : <i3>
    %26 = mux %34#5 [%16, %trueResult_48] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %27 = mux %34#1 [%17, %trueResult_50] {handshake.bb = 3 : ui32, handshake.name = "mux8"} : <i1>, [<i3>, <i3>] to <i3>
    %28 = mux %34#0 [%18, %trueResult_52] {handshake.bb = 3 : ui32, handshake.name = "mux9"} : <i1>, [<i3>, <i3>] to <i3>
    %29 = buffer %34#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer52"} : <i1>
    %30 = mux %29 [%15#1, %trueResult_54] {handshake.bb = 3 : ui32, handshake.name = "mux10"} : <i1>, [<i3>, <i3>] to <i3>
    %31 = buffer %34#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer51"} : <i1>
    %32 = mux %31 [%15#0, %trueResult_56] {handshake.bb = 3 : ui32, handshake.name = "mux11"} : <i1>, [<i3>, <i3>] to <i3>
    %33 = buffer %21#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer67"} : <>
    %result_4, %index_5 = control_merge [%33, %trueResult_58]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %34:6 = fork [6] %index_5 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i1>
    %35 = buffer %result_4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer50"} : <>
    %36:2 = fork [2] %35 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <>
    %37 = constant %36#0 {handshake.bb = 3 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %38 = extui %37 {handshake.bb = 4 : ui32, handshake.name = "extui15"} : <i1> to <i3>
    %39 = buffer %27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer48"} : <i3>
    %40 = buffer %28, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer49"} : <i3>
    %41 = buffer %25#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer47"} : <i3>
    %42 = mux %77#6 [%38, %trueResult_28] {handshake.bb = 4 : ui32, handshake.name = "mux12"} : <i1>, [<i3>, <i3>] to <i3>
    %43:2 = fork [2] %42 {handshake.bb = 4 : ui32, handshake.name = "fork10"} : <i3>
    %44 = extui %43#0 {handshake.bb = 4 : ui32, handshake.name = "extui16"} : <i3> to <i10>
    %45 = buffer %26, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer53"} : <i32>
    %46 = mux %77#7 [%45, %trueResult_30] {handshake.bb = 4 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer2"} : <i32>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer3"} : <i32>
    %49:2 = fork [2] %48 {handshake.bb = 4 : ui32, handshake.name = "fork11"} : <i32>
    %50 = buffer %trueResult_32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer42"} : <i3>
    %51 = mux %77#1 [%39, %50] {handshake.bb = 4 : ui32, handshake.name = "mux14"} : <i1>, [<i3>, <i3>] to <i3>
    %52 = buffer %40, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer54"} : <i3>
    %53 = mux %77#0 [%52, %trueResult_34] {handshake.bb = 4 : ui32, handshake.name = "mux15"} : <i1>, [<i3>, <i3>] to <i3>
    %54:3 = fork [3] %53 {handshake.bb = 4 : ui32, handshake.name = "fork12"} : <i3>
    %55 = extui %54#0 {handshake.bb = 4 : ui32, handshake.name = "extui17"} : <i3> to <i10>
    %56 = buffer %54#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer8"} : <i3>
    %57 = extui %56 {handshake.bb = 4 : ui32, handshake.name = "extui18"} : <i3> to <i64>
    %58:5 = fork [5] %57 {handshake.bb = 4 : ui32, handshake.name = "fork13"} : <i64>
    %59 = buffer %77#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer17"} : <i1>
    %60 = buffer %trueResult_36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer43"} : <i3>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer44"} : <i3>
    %62 = mux %59 [%30, %61] {handshake.bb = 4 : ui32, handshake.name = "mux16"} : <i1>, [<i3>, <i3>] to <i3>
    %63 = mux %77#2 [%32, %trueResult_38] {handshake.bb = 4 : ui32, handshake.name = "mux17"} : <i1>, [<i3>, <i3>] to <i3>
    %64:3 = fork [3] %63 {handshake.bb = 4 : ui32, handshake.name = "fork14"} : <i3>
    %65 = extui %64#0 {handshake.bb = 4 : ui32, handshake.name = "extui19"} : <i3> to <i10>
    %66 = extui %64#2 {handshake.bb = 4 : ui32, handshake.name = "extui20"} : <i3> to <i64>
    %67:2 = fork [2] %66 {handshake.bb = 4 : ui32, handshake.name = "fork15"} : <i64>
    %68 = buffer %77#5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer18"} : <i1>
    %69 = mux %68 [%41, %trueResult_40] {handshake.bb = 4 : ui32, handshake.name = "mux18"} : <i1>, [<i3>, <i3>] to <i3>
    %70 = buffer %trueResult_42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer45"} : <i3>
    %71 = buffer %25#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer55"} : <i3>
    %72 = mux %77#4 [%71, %70] {handshake.bb = 4 : ui32, handshake.name = "mux19"} : <i1>, [<i3>, <i3>] to <i3>
    %73:3 = fork [3] %72 {handshake.bb = 4 : ui32, handshake.name = "fork16"} : <i3>
    %74 = extui %73#0 {handshake.bb = 4 : ui32, handshake.name = "extui21"} : <i3> to <i10>
    %75 = extui %73#2 {handshake.bb = 4 : ui32, handshake.name = "extui22"} : <i3> to <i64>
    %76 = buffer %trueResult_44, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer46"} : <>
    %result_6, %index_7 = control_merge [%36#1, %76]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %77:8 = fork [8] %index_7 {handshake.bb = 4 : ui32, handshake.name = "fork17"} : <i1>
    %78 = source {handshake.bb = 4 : ui32, handshake.name = "source0"} : <>
    %79 = constant %78 {handshake.bb = 4 : ui32, handshake.name = "constant14", value = 5 : i64} : <>, <i64>
    %80 = source {handshake.bb = 4 : ui32, handshake.name = "source1"} : <>
    %81 = constant %80 {handshake.bb = 4 : ui32, handshake.name = "constant15", value = 6 : i64} : <>, <i64>
    %82 = source {handshake.bb = 4 : ui32, handshake.name = "source2"} : <>
    %83 = constant %82 {handshake.bb = 4 : ui32, handshake.name = "constant16", value = 4 : i64} : <>, <i64>
    %84:2 = fork [2] %83 {handshake.bb = 4 : ui32, handshake.name = "fork18"} : <i64>
    %85 = source {handshake.bb = 4 : ui32, handshake.name = "source3"} : <>
    %86 = constant %85 {handshake.bb = 4 : ui32, handshake.name = "constant17", value = 3 : i64} : <>, <i64>
    %87:2 = fork [2] %86 {handshake.bb = 4 : ui32, handshake.name = "fork19"} : <i64>
    %88 = source {handshake.bb = 4 : ui32, handshake.name = "source4"} : <>
    %89 = constant %88 {handshake.bb = 4 : ui32, handshake.name = "constant18", value = 2 : i64} : <>, <i64>
    %90:2 = fork [2] %89 {handshake.bb = 4 : ui32, handshake.name = "fork20"} : <i64>
    %91 = shli %58#0, %90#1 {handshake.bb = 4 : ui32, handshake.name = "shli0"} : <i64>
    %92 = trunci %91 {handshake.bb = 4 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %93 = shli %58#1, %87#1 {handshake.bb = 4 : ui32, handshake.name = "shli1"} : <i64>
    %94 = trunci %93 {handshake.bb = 4 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %95 = addi %92, %94 {handshake.bb = 4 : ui32, handshake.name = "addi14"} : <i10>
    %96 = addi %55, %95 {handshake.bb = 4 : ui32, handshake.name = "addi15"} : <i10>
    %97 = shli %58#2, %84#1 {handshake.bb = 4 : ui32, handshake.name = "shli2"} : <i64>
    %98 = trunci %97 {handshake.bb = 4 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %99 = shli %58#3, %79 {handshake.bb = 4 : ui32, handshake.name = "shli3"} : <i64>
    %100 = trunci %99 {handshake.bb = 4 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %101 = shli %58#4, %81 {handshake.bb = 4 : ui32, handshake.name = "shli4"} : <i64>
    %102 = trunci %101 {handshake.bb = 4 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %103 = addi %100, %102 {handshake.bb = 4 : ui32, handshake.name = "addi16"} : <i10>
    %104 = addi %98, %103 {handshake.bb = 4 : ui32, handshake.name = "addi17"} : <i10>
    %105 = addi %96, %104 {handshake.bb = 4 : ui32, handshake.name = "addi18"} : <i10>
    %106 = shli %67#0, %87#0 {handshake.bb = 4 : ui32, handshake.name = "shli5"} : <i64>
    %107 = buffer %106, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer19"} : <i64>
    %108 = trunci %107 {handshake.bb = 4 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %109 = shli %67#1, %84#0 {handshake.bb = 4 : ui32, handshake.name = "shli6"} : <i64>
    %110 = trunci %109 {handshake.bb = 4 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %111 = addi %108, %110 {handshake.bb = 4 : ui32, handshake.name = "addi19"} : <i10>
    %112 = addi %65, %111 {handshake.bb = 4 : ui32, handshake.name = "addi20"} : <i10>
    %113 = shli %75, %90#0 {handshake.bb = 4 : ui32, handshake.name = "shli7"} : <i64>
    %114 = trunci %113 {handshake.bb = 4 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %115 = addi %74, %114 {handshake.bb = 4 : ui32, handshake.name = "addi21"} : <i10>
    %116 = addi %105, %112 {handshake.bb = 4 : ui32, handshake.name = "addi0"} : <i10>
    %117 = addi %115, %44 {handshake.bb = 4 : ui32, handshake.name = "addi1"} : <i10>
    %118 = buffer %116, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer20"} : <i10>
    %119 = addi %118, %117 {handshake.bb = 4 : ui32, handshake.name = "addi2"} : <i10>
    %120 = buffer %119, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer21"} : <i10>
    %addressResult, %dataResult = load[%120] %outputs_0#0 {handshake.bb = 4 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %121 = buffer %dataResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer22"} : <i32>
    %122 = buffer %121, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer23"} : <i32>
    %123 = cmpi eq, %122, %49#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi0"} : <i32>
    %124:9 = fork [9] %123 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i1>
    %125 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer5"} : <i3>
    %trueResult, %falseResult = cond_br %124#1, %125 {handshake.bb = 4 : ui32, handshake.name = "cond_br5"} : <i1>, <i3>
    %126 = buffer %124#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer24"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %126, %62 {handshake.bb = 4 : ui32, handshake.name = "cond_br6"} : <i1>, <i3>
    %127 = buffer %69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer11"} : <i3>
    %128 = buffer %127, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer12"} : <i3>
    %trueResult_10, %falseResult_11 = cond_br %124#5, %128 {handshake.bb = 4 : ui32, handshake.name = "cond_br7"} : <i1>, <i3>
    %129 = buffer %43#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer0"} : <i3>
    %130 = buffer %129, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer1"} : <i3>
    %131 = buffer %124#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer25"} : <i1>
    %trueResult_12, %falseResult_13 = cond_br %131, %130 {handshake.bb = 4 : ui32, handshake.name = "cond_br8"} : <i1>, <i3>
    %132 = buffer %result_6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer15"} : <>
    %133 = buffer %132, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer16"} : <>
    %134 = buffer %124#8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer27"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %134, %133 {handshake.bb = 4 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %135 = buffer %49#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer4"} : <i32>
    %136 = buffer %124#7, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer26"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %136, %135 {handshake.bb = 4 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    sink %trueResult_16 {handshake.name = "sink0"} : <i32>
    %137 = buffer %54#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer6"} : <i3>
    %138 = buffer %137, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer7"} : <i3>
    %trueResult_18, %falseResult_19 = cond_br %124#0, %138 {handshake.bb = 4 : ui32, handshake.name = "cond_br11"} : <i1>, <i3>
    sink %trueResult_18 {handshake.name = "sink1"} : <i3>
    %139 = buffer %64#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer9"} : <i3>
    %140 = buffer %139, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer10"} : <i3>
    %trueResult_20, %falseResult_21 = cond_br %124#2, %140 {handshake.bb = 4 : ui32, handshake.name = "cond_br12"} : <i1>, <i3>
    sink %trueResult_20 {handshake.name = "sink2"} : <i3>
    %141 = buffer %73#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer13"} : <i3>
    %142 = buffer %141, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer14"} : <i3>
    %trueResult_22, %falseResult_23 = cond_br %124#4, %142 {handshake.bb = 4 : ui32, handshake.name = "cond_br13"} : <i1>, <i3>
    sink %trueResult_22 {handshake.name = "sink3"} : <i3>
    %143:4 = fork [4] %trueResult {handshake.bb = 5 : ui32, handshake.name = "fork22"} : <i3>
    %144 = extui %143#0 {handshake.bb = 5 : ui32, handshake.name = "extui23"} : <i3> to <i10>
    %145 = extui %143#1 {handshake.bb = 5 : ui32, handshake.name = "extui24"} : <i3> to <i10>
    %146:4 = fork [4] %trueResult_8 {handshake.bb = 5 : ui32, handshake.name = "fork23"} : <i3>
    %147 = extui %146#0 {handshake.bb = 5 : ui32, handshake.name = "extui25"} : <i3> to <i10>
    %148 = extui %146#1 {handshake.bb = 5 : ui32, handshake.name = "extui26"} : <i3> to <i10>
    %149:4 = fork [4] %trueResult_10 {handshake.bb = 5 : ui32, handshake.name = "fork24"} : <i3>
    %150 = extui %149#0 {handshake.bb = 5 : ui32, handshake.name = "extui27"} : <i3> to <i10>
    %151 = extui %149#1 {handshake.bb = 5 : ui32, handshake.name = "extui28"} : <i3> to <i10>
    %152:2 = fork [2] %trueResult_12 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <i3>
    %153 = extui %152#0 {handshake.bb = 5 : ui32, handshake.name = "extui29"} : <i3> to <i10>
    %154 = extui %152#1 {handshake.bb = 5 : ui32, handshake.name = "extui30"} : <i3> to <i10>
    %155 = source {handshake.bb = 5 : ui32, handshake.name = "source5"} : <>
    %156 = constant %155 {handshake.bb = 5 : ui32, handshake.name = "constant19", value = 5 : i64} : <>, <i64>
    %157:2 = fork [2] %156 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i64>
    %158 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %159 = constant %158 {handshake.bb = 5 : ui32, handshake.name = "constant20", value = 6 : i64} : <>, <i64>
    %160:2 = fork [2] %159 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i64>
    %161 = source {handshake.bb = 5 : ui32, handshake.name = "source7"} : <>
    %162 = constant %161 {handshake.bb = 5 : ui32, handshake.name = "constant21", value = 4 : i64} : <>, <i64>
    %163:4 = fork [4] %162 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i64>
    %164 = source {handshake.bb = 5 : ui32, handshake.name = "source8"} : <>
    %165 = constant %164 {handshake.bb = 5 : ui32, handshake.name = "constant22", value = 3 : i64} : <>, <i64>
    %166:4 = fork [4] %165 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <i64>
    %167 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %168 = constant %167 {handshake.bb = 5 : ui32, handshake.name = "constant23", value = 2 : i64} : <>, <i64>
    %169:4 = fork [4] %168 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i64>
    %170 = extui %143#3 {handshake.bb = 5 : ui32, handshake.name = "extui4"} : <i3> to <i64>
    %171:5 = fork [5] %170 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i64>
    %172 = extui %146#3 {handshake.bb = 5 : ui32, handshake.name = "extui5"} : <i3> to <i64>
    %173:2 = fork [2] %172 {handshake.bb = 5 : ui32, handshake.name = "fork32"} : <i64>
    %174 = extui %149#3 {handshake.bb = 5 : ui32, handshake.name = "extui6"} : <i3> to <i64>
    %175 = shli %171#4, %169#3 {handshake.bb = 5 : ui32, handshake.name = "shli8"} : <i64>
    %176 = trunci %175 {handshake.bb = 5 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %177 = shli %171#3, %166#3 {handshake.bb = 5 : ui32, handshake.name = "shli9"} : <i64>
    %178 = trunci %177 {handshake.bb = 5 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %179 = addi %176, %178 {handshake.bb = 5 : ui32, handshake.name = "addi22"} : <i10>
    %180 = addi %144, %179 {handshake.bb = 5 : ui32, handshake.name = "addi23"} : <i10>
    %181 = shli %171#2, %163#3 {handshake.bb = 5 : ui32, handshake.name = "shli10"} : <i64>
    %182 = trunci %181 {handshake.bb = 5 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %183 = shli %171#1, %157#1 {handshake.bb = 5 : ui32, handshake.name = "shli11"} : <i64>
    %184 = trunci %183 {handshake.bb = 5 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %185 = shli %171#0, %160#1 {handshake.bb = 5 : ui32, handshake.name = "shli12"} : <i64>
    %186 = trunci %185 {handshake.bb = 5 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %187 = addi %184, %186 {handshake.bb = 5 : ui32, handshake.name = "addi24"} : <i10>
    %188 = addi %182, %187 {handshake.bb = 5 : ui32, handshake.name = "addi25"} : <i10>
    %189 = addi %180, %188 {handshake.bb = 5 : ui32, handshake.name = "addi26"} : <i10>
    %190 = shli %173#1, %166#2 {handshake.bb = 5 : ui32, handshake.name = "shli13"} : <i64>
    %191 = trunci %190 {handshake.bb = 5 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %192 = shli %173#0, %163#2 {handshake.bb = 5 : ui32, handshake.name = "shli14"} : <i64>
    %193 = trunci %192 {handshake.bb = 5 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %194 = addi %191, %193 {handshake.bb = 5 : ui32, handshake.name = "addi27"} : <i10>
    %195 = addi %147, %194 {handshake.bb = 5 : ui32, handshake.name = "addi28"} : <i10>
    %196 = shli %174, %169#2 {handshake.bb = 5 : ui32, handshake.name = "shli15"} : <i64>
    %197 = trunci %196 {handshake.bb = 5 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %198 = addi %150, %197 {handshake.bb = 5 : ui32, handshake.name = "addi29"} : <i10>
    %199 = addi %189, %195 {handshake.bb = 5 : ui32, handshake.name = "addi3"} : <i10>
    %200 = addi %198, %153 {handshake.bb = 5 : ui32, handshake.name = "addi4"} : <i10>
    %201 = addi %199, %200 {handshake.bb = 5 : ui32, handshake.name = "addi5"} : <i10>
    %addressResult_24, %dataResult_25 = load[%201] %outputs {handshake.bb = 5 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i10>, <i32>, <i10>, <i32>
    %202 = extui %143#2 {handshake.bb = 5 : ui32, handshake.name = "extui8"} : <i3> to <i64>
    %203:5 = fork [5] %202 {handshake.bb = 5 : ui32, handshake.name = "fork33"} : <i64>
    %204 = extui %146#2 {handshake.bb = 5 : ui32, handshake.name = "extui9"} : <i3> to <i64>
    %205:2 = fork [2] %204 {handshake.bb = 5 : ui32, handshake.name = "fork34"} : <i64>
    %206 = extui %149#2 {handshake.bb = 5 : ui32, handshake.name = "extui10"} : <i3> to <i64>
    %207 = shli %203#4, %169#1 {handshake.bb = 5 : ui32, handshake.name = "shli16"} : <i64>
    %208 = trunci %207 {handshake.bb = 5 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %209 = shli %203#3, %166#1 {handshake.bb = 5 : ui32, handshake.name = "shli17"} : <i64>
    %210 = trunci %209 {handshake.bb = 5 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %211 = addi %208, %210 {handshake.bb = 5 : ui32, handshake.name = "addi30"} : <i10>
    %212 = addi %145, %211 {handshake.bb = 5 : ui32, handshake.name = "addi31"} : <i10>
    %213 = shli %203#2, %163#1 {handshake.bb = 5 : ui32, handshake.name = "shli18"} : <i64>
    %214 = trunci %213 {handshake.bb = 5 : ui32, handshake.name = "trunci18"} : <i64> to <i10>
    %215 = shli %203#1, %157#0 {handshake.bb = 5 : ui32, handshake.name = "shli19"} : <i64>
    %216 = trunci %215 {handshake.bb = 5 : ui32, handshake.name = "trunci19"} : <i64> to <i10>
    %217 = shli %203#0, %160#0 {handshake.bb = 5 : ui32, handshake.name = "shli20"} : <i64>
    %218 = trunci %217 {handshake.bb = 5 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %219 = addi %216, %218 {handshake.bb = 5 : ui32, handshake.name = "addi32"} : <i10>
    %220 = addi %214, %219 {handshake.bb = 5 : ui32, handshake.name = "addi33"} : <i10>
    %221 = addi %212, %220 {handshake.bb = 5 : ui32, handshake.name = "addi34"} : <i10>
    %222 = shli %205#1, %166#0 {handshake.bb = 5 : ui32, handshake.name = "shli21"} : <i64>
    %223 = trunci %222 {handshake.bb = 5 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %224 = shli %205#0, %163#0 {handshake.bb = 5 : ui32, handshake.name = "shli22"} : <i64>
    %225 = trunci %224 {handshake.bb = 5 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %226 = addi %223, %225 {handshake.bb = 5 : ui32, handshake.name = "addi35"} : <i10>
    %227 = addi %148, %226 {handshake.bb = 5 : ui32, handshake.name = "addi36"} : <i10>
    %228 = shli %206, %169#0 {handshake.bb = 5 : ui32, handshake.name = "shli23"} : <i64>
    %229 = trunci %228 {handshake.bb = 5 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %230 = addi %151, %229 {handshake.bb = 5 : ui32, handshake.name = "addi37"} : <i10>
    %231 = addi %221, %227 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i10>
    %232 = addi %230, %154 {handshake.bb = 5 : ui32, handshake.name = "addi7"} : <i10>
    %233 = addi %231, %232 {handshake.bb = 5 : ui32, handshake.name = "addi8"} : <i10>
    %addressResult_26, %dataResult_27 = load[%233] %outputs_0#1 {handshake.bb = 5 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %234 = addi %dataResult_25, %dataResult_27 {handshake.bb = 5 : ui32, handshake.name = "addi9"} : <i32>
    %235 = buffer %falseResult_11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer28"} : <i3>
    %236 = buffer %falseResult_23, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer29"} : <i3>
    %237 = extui %falseResult_13 {handshake.bb = 6 : ui32, handshake.name = "extui31"} : <i3> to <i4>
    %238 = constant %240 {handshake.bb = 6 : ui32, handshake.name = "constant5", value = 1 : i4} : <>, <i4>
    %239 = source {handshake.bb = 6 : ui32, handshake.name = "source10"} : <>
    %240 = source {handshake.bb = 6 : ui32, handshake.name = "source11"} : <>
    %241 = addi %237, %238 {handshake.bb = 6 : ui32, handshake.name = "addi10"} : <i4>
    %242:2 = fork [2] %241 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i4>
    %243 = buffer %242#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer34"} : <i4>
    %244 = trunci %243 {handshake.bb = 6 : ui32, handshake.name = "trunci24"} : <i4> to <i3>
    %245 = constant %239 {handshake.bb = 6 : ui32, handshake.name = "constant6", value = 5 : i4} : <>, <i4>
    %246 = cmpi ult, %242#1, %245 {handshake.bb = 6 : ui32, handshake.name = "cmpi1"} : <i4>
    %247 = buffer %246, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer35"} : <i1>
    %248:9 = fork [9] %247 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i1>
    %249 = buffer %248#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer36"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %249, %244 {handshake.bb = 6 : ui32, handshake.name = "cond_br14"} : <i1>, <i3>
    sink %falseResult_29 {handshake.name = "sink6"} : <i3>
    %250 = buffer %248#7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer41"} : <i1>
    %trueResult_30, %falseResult_31 = cond_br %250, %falseResult_17 {handshake.bb = 6 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %251 = buffer %falseResult, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer30"} : <i3>
    %252 = buffer %248#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer38"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %252, %251 {handshake.bb = 6 : ui32, handshake.name = "cond_br16"} : <i1>, <i3>
    %253 = buffer %falseResult_19, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer31"} : <i3>
    %254 = buffer %248#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer37"} : <i1>
    %trueResult_34, %falseResult_35 = cond_br %254, %253 {handshake.bb = 6 : ui32, handshake.name = "cond_br17"} : <i1>, <i3>
    %trueResult_36, %falseResult_37 = cond_br %248#4, %falseResult_9 {handshake.bb = 6 : ui32, handshake.name = "cond_br18"} : <i1>, <i3>
    %255 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer32"} : <i3>
    %256 = buffer %248#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer39"} : <i1>
    %trueResult_38, %falseResult_39 = cond_br %256, %255 {handshake.bb = 6 : ui32, handshake.name = "cond_br19"} : <i1>, <i3>
    %257 = buffer %248#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer40"} : <i1>
    %trueResult_40, %falseResult_41 = cond_br %257, %235 {handshake.bb = 6 : ui32, handshake.name = "cond_br20"} : <i1>, <i3>
    %trueResult_42, %falseResult_43 = cond_br %248#5, %236 {handshake.bb = 6 : ui32, handshake.name = "cond_br21"} : <i1>, <i3>
    sink %falseResult_43 {handshake.name = "sink7"} : <i3>
    %258 = buffer %falseResult_15, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer33"} : <>
    %trueResult_44, %falseResult_45 = cond_br %248#8, %258 {handshake.bb = 6 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %259 = buffer %falseResult_31, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer56"} : <i32>
    %260 = buffer %falseResult_41, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer57"} : <i3>
    %261 = extui %260 {handshake.bb = 7 : ui32, handshake.name = "extui32"} : <i3> to <i4>
    %262 = constant %264 {handshake.bb = 7 : ui32, handshake.name = "constant7", value = 1 : i4} : <>, <i4>
    %263 = source {handshake.bb = 7 : ui32, handshake.name = "source12"} : <>
    %264 = source {handshake.bb = 7 : ui32, handshake.name = "source13"} : <>
    %265 = buffer %261, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer60"} : <i4>
    %266 = addi %265, %262 {handshake.bb = 7 : ui32, handshake.name = "addi11"} : <i4>
    %267:2 = fork [2] %266 {handshake.bb = 7 : ui32, handshake.name = "fork37"} : <i4>
    %268 = trunci %267#0 {handshake.bb = 7 : ui32, handshake.name = "trunci25"} : <i4> to <i3>
    %269 = constant %263 {handshake.bb = 7 : ui32, handshake.name = "constant8", value = 5 : i4} : <>, <i4>
    %270 = cmpi ult, %267#1, %269 {handshake.bb = 7 : ui32, handshake.name = "cmpi2"} : <i4>
    %271:7 = fork [7] %270 {handshake.bb = 7 : ui32, handshake.name = "fork38"} : <i1>
    %trueResult_46, %falseResult_47 = cond_br %271#0, %268 {handshake.bb = 7 : ui32, handshake.name = "cond_br23"} : <i1>, <i3>
    sink %falseResult_47 {handshake.name = "sink9"} : <i3>
    %trueResult_48, %falseResult_49 = cond_br %271#5, %259 {handshake.bb = 7 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    %trueResult_50, %falseResult_51 = cond_br %271#2, %falseResult_33 {handshake.bb = 7 : ui32, handshake.name = "cond_br25"} : <i1>, <i3>
    %trueResult_52, %falseResult_53 = cond_br %271#1, %falseResult_35 {handshake.bb = 7 : ui32, handshake.name = "cond_br26"} : <i1>, <i3>
    %272 = buffer %falseResult_37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer58"} : <i3>
    %273 = buffer %272, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer59"} : <i3>
    %274 = buffer %271#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer63"} : <i1>
    %trueResult_54, %falseResult_55 = cond_br %274, %273 {handshake.bb = 7 : ui32, handshake.name = "cond_br27"} : <i1>, <i3>
    %275 = buffer %271#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer62"} : <i1>
    %trueResult_56, %falseResult_57 = cond_br %275, %falseResult_39 {handshake.bb = 7 : ui32, handshake.name = "cond_br28"} : <i1>, <i3>
    sink %falseResult_57 {handshake.name = "sink10"} : <i3>
    %276 = buffer %falseResult_45, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer61"} : <>
    %277 = buffer %271#6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer64"} : <i1>
    %trueResult_58, %falseResult_59 = cond_br %277, %276 {handshake.bb = 7 : ui32, handshake.name = "cond_br29"} : <i1>, <>
    %278 = buffer %falseResult_53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer68"} : <i3>
    %279 = buffer %falseResult_55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer69"} : <i3>
    %280 = buffer %279, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer70"} : <i3>
    %281 = extui %280 {handshake.bb = 8 : ui32, handshake.name = "extui33"} : <i3> to <i4>
    %282 = constant %284 {handshake.bb = 8 : ui32, handshake.name = "constant9", value = 1 : i4} : <>, <i4>
    %283 = source {handshake.bb = 8 : ui32, handshake.name = "source14"} : <>
    %284 = source {handshake.bb = 8 : ui32, handshake.name = "source15"} : <>
    %285 = addi %281, %282 {handshake.bb = 8 : ui32, handshake.name = "addi12"} : <i4>
    %286:2 = fork [2] %285 {handshake.bb = 8 : ui32, handshake.name = "fork39"} : <i4>
    %287 = trunci %286#0 {handshake.bb = 8 : ui32, handshake.name = "trunci26"} : <i4> to <i3>
    %288 = constant %283 {handshake.bb = 8 : ui32, handshake.name = "constant10", value = 5 : i4} : <>, <i4>
    %289 = cmpi ult, %286#1, %288 {handshake.bb = 8 : ui32, handshake.name = "cmpi3"} : <i4>
    %290:5 = fork [5] %289 {handshake.bb = 8 : ui32, handshake.name = "fork40"} : <i1>
    %trueResult_60, %falseResult_61 = cond_br %290#0, %287 {handshake.bb = 8 : ui32, handshake.name = "cond_br30"} : <i1>, <i3>
    sink %falseResult_61 {handshake.name = "sink12"} : <i3>
    %trueResult_62, %falseResult_63 = cond_br %290#3, %falseResult_49 {handshake.bb = 8 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    %291 = buffer %falseResult_51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer71"} : <i3>
    %trueResult_64, %falseResult_65 = cond_br %290#2, %291 {handshake.bb = 8 : ui32, handshake.name = "cond_br32"} : <i1>, <i3>
    %trueResult_66, %falseResult_67 = cond_br %290#1, %278 {handshake.bb = 8 : ui32, handshake.name = "cond_br33"} : <i1>, <i3>
    sink %falseResult_67 {handshake.name = "sink13"} : <i3>
    %trueResult_68, %falseResult_69 = cond_br %290#4, %falseResult_59 {handshake.bb = 8 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %292 = buffer %falseResult_65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer74"} : <i3>
    %293 = buffer %292, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer75"} : <i3>
    %294 = extui %293 {handshake.bb = 9 : ui32, handshake.name = "extui34"} : <i3> to <i4>
    %295 = constant %299 {handshake.bb = 9 : ui32, handshake.name = "constant33", value = 1 : i4} : <>, <i4>
    %296 = buffer %falseResult_69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer76"} : <>
    %297:2 = fork [2] %296 {handshake.bb = 9 : ui32, handshake.name = "fork41"} : <>
    %298 = source {handshake.bb = 9 : ui32, handshake.name = "source16"} : <>
    %299 = source {handshake.bb = 9 : ui32, handshake.name = "source17"} : <>
    %300 = addi %294, %295 {handshake.bb = 9 : ui32, handshake.name = "addi13"} : <i4>
    %301:2 = fork [2] %300 {handshake.bb = 9 : ui32, handshake.name = "fork42"} : <i4>
    %302 = trunci %301#0 {handshake.bb = 9 : ui32, handshake.name = "trunci27"} : <i4> to <i3>
    %303 = constant %298 {handshake.bb = 9 : ui32, handshake.name = "constant34", value = 5 : i4} : <>, <i4>
    %304 = cmpi ult, %301#1, %303 {handshake.bb = 9 : ui32, handshake.name = "cmpi4"} : <i4>
    %305 = buffer %304, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer78"} : <i1>
    %306:4 = fork [4] %305 {handshake.bb = 9 : ui32, handshake.name = "fork43"} : <i1>
    %307 = buffer %302, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer77"} : <i3>
    %trueResult_70, %falseResult_71 = cond_br %306#0, %307 {handshake.bb = 9 : ui32, handshake.name = "cond_br35"} : <i1>, <i3>
    sink %falseResult_71 {handshake.name = "sink15"} : <i3>
    %trueResult_72, %falseResult_73 = cond_br %306#1, %falseResult_63 {handshake.bb = 9 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    sink %falseResult_73 {handshake.name = "sink16"} : <i32>
    %trueResult_74, %falseResult_75 = cond_br %306#2, %297#1 {handshake.bb = 9 : ui32, handshake.name = "cond_br37"} : <i1>, <>
    %308 = constant %297#0 {handshake.bb = 9 : ui32, handshake.name = "constant35", value = true} : <>, <i1>
    %trueResult_76, %falseResult_77 = cond_br %306#3, %308 {handshake.bb = 9 : ui32, handshake.name = "cond_br38"} : <i1>, <i1>
    sink %trueResult_76 {handshake.name = "sink17"} : <i1>
    %309 = extsi %falseResult_77 {handshake.bb = 9 : ui32, handshake.name = "extsi0"} : <i1> to <i32>
    %310 = mux %index_79 [%234, %309] {handshake.bb = 10 : ui32, handshake.name = "mux20"} : <i1>, [<i32>, <i32>] to <i32>
    %result_78, %index_79 = control_merge [%trueResult_14, %falseResult_75]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %311:2 = fork [2] %result_78 {handshake.bb = 10 : ui32, handshake.name = "fork44"} : <>
    end {handshake.bb = 10 : ui32, handshake.name = "end0"} %310, %memEnd_1, %memEnd, %0#1 : <i32>, <>, <>, <>
  }
}

