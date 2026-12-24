module {
  handshake.func @ns_search(%arg0: !handshake.channel<i32>, %arg1: memref<625xi32>, %arg2: memref<625xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["x", "keys", "answer", "keys_start", "answer_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 5.000000e-01 : f64, "1" = 5.000000e-01 : f64, "2" = 0.33333332999999998 : f64, "3" = 2.500000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [6 : ui32, 4 : ui32], "1" = [4 : ui32, 6 : ui32, 7 : ui32, 3 : ui32], "2" = [3 : ui32, 4 : ui32, 6 : ui32, 7 : ui32, 8 : ui32, 2 : ui32], "3" = [2 : ui32, 3 : ui32, 4 : ui32, 6 : ui32, 7 : ui32, 8 : ui32, 9 : ui32, 1 : ui32]}>, resNames = ["out0", "keys_end", "answer_end", "end"]} {
    %0:3 = fork [3] %arg5 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs, %memEnd = mem_controller[%arg2 : memref<625xi32>] %arg4 (%addressResult_24) %301#1 {connectedBlocks = [5 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller2"} :    (!handshake.channel<i10>) -> !handshake.channel<i32>
    %outputs_0:2, %memEnd_1 = mem_controller[%arg1 : memref<625xi32>] %arg3 (%addressResult, %addressResult_26) %301#0 {connectedBlocks = [4 : i32, 5 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i10>, !handshake.channel<i10>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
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
    %11 = buffer %6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %12 = mux %19#2 [%10, %trueResult_60] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i3>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i3>
    %15:2 = fork [2] %14 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i3>
    %16 = mux %19#3 [%11, %trueResult_62] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %17 = mux %19#1 [%5#1, %trueResult_64] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i3>, <i3>] to <i3>
    %18 = mux %19#0 [%5#0, %trueResult_66] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i3>, <i3>] to <i3>
    %result_2, %index_3 = control_merge [%8#1, %trueResult_68]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %19:4 = fork [4] %index_3 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i1>
    %20 = buffer %result_2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <>
    %21:2 = fork [2] %20 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <>
    %22 = constant %21#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %23 = extui %22 {handshake.bb = 3 : ui32, handshake.name = "extui14"} : <i1> to <i3>
    %24 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i32>
    %25 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i3>
    %26 = buffer %18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i3>
    %27 = buffer %26, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i3>
    %28 = mux %41#4 [%23, %trueResult_46] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i3>, <i3>] to <i3>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i3>
    %30:2 = fork [2] %29 {handshake.bb = 3 : ui32, handshake.name = "fork7"} : <i3>
    %31 = buffer %24, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %32 = mux %41#5 [%31, %trueResult_48] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %33 = buffer %25, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i3>
    %34 = mux %41#1 [%33, %trueResult_50] {handshake.bb = 3 : ui32, handshake.name = "mux8"} : <i1>, [<i3>, <i3>] to <i3>
    %35 = buffer %41#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i1>
    %36 = mux %35 [%27, %trueResult_52] {handshake.bb = 3 : ui32, handshake.name = "mux9"} : <i1>, [<i3>, <i3>] to <i3>
    %37 = mux %41#3 [%15#1, %trueResult_54] {handshake.bb = 3 : ui32, handshake.name = "mux10"} : <i1>, [<i3>, <i3>] to <i3>
    %38 = mux %41#2 [%15#0, %trueResult_56] {handshake.bb = 3 : ui32, handshake.name = "mux11"} : <i1>, [<i3>, <i3>] to <i3>
    %39 = buffer %trueResult_58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer63"} : <>
    %result_4, %index_5 = control_merge [%21#1, %39]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %40 = buffer %index_5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i1>
    %41:6 = fork [6] %40 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i1>
    %42:2 = fork [2] %result_4 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <>
    %43 = constant %42#0 {handshake.bb = 3 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %44 = extui %43 {handshake.bb = 4 : ui32, handshake.name = "extui15"} : <i1> to <i3>
    %45 = buffer %32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %46 = buffer %34, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i3>
    %47 = buffer %36, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i3>
    %48 = buffer %37, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i3>
    %49 = buffer %38, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i3>
    %50 = buffer %30#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i3>
    %51 = buffer %trueResult_28, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer49"} : <i3>
    %52 = mux %88#6 [%44, %51] {handshake.bb = 4 : ui32, handshake.name = "mux12"} : <i1>, [<i3>, <i3>] to <i3>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer20"} : <i3>
    %54:2 = fork [2] %53 {handshake.bb = 4 : ui32, handshake.name = "fork10"} : <i3>
    %55 = extui %54#0 {handshake.bb = 4 : ui32, handshake.name = "extui16"} : <i3> to <i10>
    %56 = mux %88#7 [%45, %trueResult_30] {handshake.bb = 4 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer22"} : <i32>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer23"} : <i32>
    %59:2 = fork [2] %58 {handshake.bb = 4 : ui32, handshake.name = "fork11"} : <i32>
    %60 = buffer %88#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer39"} : <i1>
    %61 = buffer %trueResult_32, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer50"} : <i3>
    %62 = mux %60 [%46, %61] {handshake.bb = 4 : ui32, handshake.name = "mux14"} : <i1>, [<i3>, <i3>] to <i3>
    %63 = mux %88#0 [%47, %trueResult_34] {handshake.bb = 4 : ui32, handshake.name = "mux15"} : <i1>, [<i3>, <i3>] to <i3>
    %64 = buffer %63, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer27"} : <i3>
    %65 = buffer %64, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer28"} : <i3>
    %66:3 = fork [3] %65 {handshake.bb = 4 : ui32, handshake.name = "fork12"} : <i3>
    %67 = extui %66#0 {handshake.bb = 4 : ui32, handshake.name = "extui17"} : <i3> to <i10>
    %68 = extui %66#2 {handshake.bb = 4 : ui32, handshake.name = "extui18"} : <i3> to <i64>
    %69:5 = fork [5] %68 {handshake.bb = 4 : ui32, handshake.name = "fork13"} : <i64>
    %70 = mux %88#3 [%48, %trueResult_36] {handshake.bb = 4 : ui32, handshake.name = "mux16"} : <i1>, [<i3>, <i3>] to <i3>
    %71 = mux %88#2 [%49, %trueResult_38] {handshake.bb = 4 : ui32, handshake.name = "mux17"} : <i1>, [<i3>, <i3>] to <i3>
    %72 = buffer %71, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer32"} : <i3>
    %73:3 = fork [3] %72 {handshake.bb = 4 : ui32, handshake.name = "fork14"} : <i3>
    %74 = extui %73#0 {handshake.bb = 4 : ui32, handshake.name = "extui19"} : <i3> to <i10>
    %75 = extui %73#2 {handshake.bb = 4 : ui32, handshake.name = "extui20"} : <i3> to <i64>
    %76:2 = fork [2] %75 {handshake.bb = 4 : ui32, handshake.name = "fork15"} : <i64>
    %77 = buffer %88#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer40"} : <i1>
    %78 = buffer %trueResult_40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer51"} : <i3>
    %79 = mux %77 [%50, %78] {handshake.bb = 4 : ui32, handshake.name = "mux18"} : <i1>, [<i3>, <i3>] to <i3>
    %80 = buffer %trueResult_42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer52"} : <i3>
    %81 = mux %88#4 [%30#0, %80] {handshake.bb = 4 : ui32, handshake.name = "mux19"} : <i1>, [<i3>, <i3>] to <i3>
    %82 = buffer %81, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer35"} : <i3>
    %83:3 = fork [3] %82 {handshake.bb = 4 : ui32, handshake.name = "fork16"} : <i3>
    %84 = extui %83#0 {handshake.bb = 4 : ui32, handshake.name = "extui21"} : <i3> to <i10>
    %85 = extui %83#2 {handshake.bb = 4 : ui32, handshake.name = "extui22"} : <i3> to <i64>
    %86 = buffer %trueResult_44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer53"} : <>
    %result_6, %index_7 = control_merge [%42#1, %86]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %87 = buffer %index_7, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer38"} : <i1>
    %88:8 = fork [8] %87 {handshake.bb = 4 : ui32, handshake.name = "fork17"} : <i1>
    %89 = source {handshake.bb = 4 : ui32, handshake.name = "source0"} : <>
    %90 = constant %89 {handshake.bb = 4 : ui32, handshake.name = "constant14", value = 5 : i64} : <>, <i64>
    %91 = source {handshake.bb = 4 : ui32, handshake.name = "source1"} : <>
    %92 = constant %91 {handshake.bb = 4 : ui32, handshake.name = "constant15", value = 6 : i64} : <>, <i64>
    %93 = source {handshake.bb = 4 : ui32, handshake.name = "source2"} : <>
    %94 = constant %93 {handshake.bb = 4 : ui32, handshake.name = "constant16", value = 4 : i64} : <>, <i64>
    %95:2 = fork [2] %94 {handshake.bb = 4 : ui32, handshake.name = "fork18"} : <i64>
    %96 = source {handshake.bb = 4 : ui32, handshake.name = "source3"} : <>
    %97 = constant %96 {handshake.bb = 4 : ui32, handshake.name = "constant17", value = 3 : i64} : <>, <i64>
    %98:2 = fork [2] %97 {handshake.bb = 4 : ui32, handshake.name = "fork19"} : <i64>
    %99 = source {handshake.bb = 4 : ui32, handshake.name = "source4"} : <>
    %100 = constant %99 {handshake.bb = 4 : ui32, handshake.name = "constant18", value = 2 : i64} : <>, <i64>
    %101:2 = fork [2] %100 {handshake.bb = 4 : ui32, handshake.name = "fork20"} : <i64>
    %102 = shli %69#0, %101#1 {handshake.bb = 4 : ui32, handshake.name = "shli0"} : <i64>
    %103 = trunci %102 {handshake.bb = 4 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %104 = shli %69#1, %98#1 {handshake.bb = 4 : ui32, handshake.name = "shli1"} : <i64>
    %105 = trunci %104 {handshake.bb = 4 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %106 = addi %103, %105 {handshake.bb = 4 : ui32, handshake.name = "addi14"} : <i10>
    %107 = addi %67, %106 {handshake.bb = 4 : ui32, handshake.name = "addi15"} : <i10>
    %108 = shli %69#2, %95#1 {handshake.bb = 4 : ui32, handshake.name = "shli2"} : <i64>
    %109 = trunci %108 {handshake.bb = 4 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %110 = shli %69#3, %90 {handshake.bb = 4 : ui32, handshake.name = "shli3"} : <i64>
    %111 = trunci %110 {handshake.bb = 4 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %112 = shli %69#4, %92 {handshake.bb = 4 : ui32, handshake.name = "shli4"} : <i64>
    %113 = trunci %112 {handshake.bb = 4 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %114 = addi %111, %113 {handshake.bb = 4 : ui32, handshake.name = "addi16"} : <i10>
    %115 = addi %109, %114 {handshake.bb = 4 : ui32, handshake.name = "addi17"} : <i10>
    %116 = addi %107, %115 {handshake.bb = 4 : ui32, handshake.name = "addi18"} : <i10>
    %117 = shli %76#0, %98#0 {handshake.bb = 4 : ui32, handshake.name = "shli5"} : <i64>
    %118 = trunci %117 {handshake.bb = 4 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %119 = shli %76#1, %95#0 {handshake.bb = 4 : ui32, handshake.name = "shli6"} : <i64>
    %120 = trunci %119 {handshake.bb = 4 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %121 = addi %118, %120 {handshake.bb = 4 : ui32, handshake.name = "addi19"} : <i10>
    %122 = addi %74, %121 {handshake.bb = 4 : ui32, handshake.name = "addi20"} : <i10>
    %123 = shli %85, %101#0 {handshake.bb = 4 : ui32, handshake.name = "shli7"} : <i64>
    %124 = trunci %123 {handshake.bb = 4 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %125 = addi %84, %124 {handshake.bb = 4 : ui32, handshake.name = "addi21"} : <i10>
    %126 = addi %116, %122 {handshake.bb = 4 : ui32, handshake.name = "addi0"} : <i10>
    %127 = addi %125, %55 {handshake.bb = 4 : ui32, handshake.name = "addi1"} : <i10>
    %128 = addi %126, %127 {handshake.bb = 4 : ui32, handshake.name = "addi2"} : <i10>
    %addressResult, %dataResult = load[%128] %outputs_0#0 {handshake.bb = 4 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %129 = cmpi eq, %dataResult, %59#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi0"} : <i32>
    %130:9 = fork [9] %129 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i1>
    %131 = buffer %62, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer25"} : <i3>
    %132 = buffer %131, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer26"} : <i3>
    %trueResult, %falseResult = cond_br %130#1, %132 {handshake.bb = 4 : ui32, handshake.name = "cond_br5"} : <i1>, <i3>
    %133 = buffer %70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer30"} : <i3>
    %134 = buffer %133, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer31"} : <i3>
    %trueResult_8, %falseResult_9 = cond_br %130#3, %134 {handshake.bb = 4 : ui32, handshake.name = "cond_br6"} : <i1>, <i3>
    %135 = buffer %79, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer34"} : <i3>
    %trueResult_10, %falseResult_11 = cond_br %130#5, %135 {handshake.bb = 4 : ui32, handshake.name = "cond_br7"} : <i1>, <i3>
    %136 = buffer %54#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer21"} : <i3>
    %trueResult_12, %falseResult_13 = cond_br %130#6, %136 {handshake.bb = 4 : ui32, handshake.name = "cond_br8"} : <i1>, <i3>
    %137 = buffer %result_6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer37"} : <>
    %trueResult_14, %falseResult_15 = cond_br %130#8, %137 {handshake.bb = 4 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %138 = buffer %59#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer24"} : <i32>
    %139 = buffer %130#7, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer42"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %139, %138 {handshake.bb = 4 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    sink %trueResult_16 {handshake.name = "sink0"} : <i32>
    %140 = buffer %66#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer29"} : <i3>
    %trueResult_18, %falseResult_19 = cond_br %130#0, %140 {handshake.bb = 4 : ui32, handshake.name = "cond_br11"} : <i1>, <i3>
    sink %trueResult_18 {handshake.name = "sink1"} : <i3>
    %141 = buffer %73#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer33"} : <i3>
    %142 = buffer %130#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer41"} : <i1>
    %trueResult_20, %falseResult_21 = cond_br %142, %141 {handshake.bb = 4 : ui32, handshake.name = "cond_br12"} : <i1>, <i3>
    sink %trueResult_20 {handshake.name = "sink2"} : <i3>
    %143 = buffer %83#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer36"} : <i3>
    %trueResult_22, %falseResult_23 = cond_br %130#4, %143 {handshake.bb = 4 : ui32, handshake.name = "cond_br13"} : <i1>, <i3>
    sink %trueResult_22 {handshake.name = "sink3"} : <i3>
    %144:4 = fork [4] %trueResult {handshake.bb = 5 : ui32, handshake.name = "fork22"} : <i3>
    %145 = extui %144#0 {handshake.bb = 5 : ui32, handshake.name = "extui23"} : <i3> to <i10>
    %146 = extui %144#1 {handshake.bb = 5 : ui32, handshake.name = "extui24"} : <i3> to <i10>
    %147:4 = fork [4] %trueResult_8 {handshake.bb = 5 : ui32, handshake.name = "fork23"} : <i3>
    %148 = extui %147#0 {handshake.bb = 5 : ui32, handshake.name = "extui25"} : <i3> to <i10>
    %149 = extui %147#1 {handshake.bb = 5 : ui32, handshake.name = "extui26"} : <i3> to <i10>
    %150:4 = fork [4] %trueResult_10 {handshake.bb = 5 : ui32, handshake.name = "fork24"} : <i3>
    %151 = extui %150#0 {handshake.bb = 5 : ui32, handshake.name = "extui27"} : <i3> to <i10>
    %152 = extui %150#1 {handshake.bb = 5 : ui32, handshake.name = "extui28"} : <i3> to <i10>
    %153:2 = fork [2] %trueResult_12 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <i3>
    %154 = extui %153#0 {handshake.bb = 5 : ui32, handshake.name = "extui29"} : <i3> to <i10>
    %155 = extui %153#1 {handshake.bb = 5 : ui32, handshake.name = "extui30"} : <i3> to <i10>
    %156 = source {handshake.bb = 5 : ui32, handshake.name = "source5"} : <>
    %157 = constant %156 {handshake.bb = 5 : ui32, handshake.name = "constant19", value = 5 : i64} : <>, <i64>
    %158:2 = fork [2] %157 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i64>
    %159 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %160 = constant %159 {handshake.bb = 5 : ui32, handshake.name = "constant20", value = 6 : i64} : <>, <i64>
    %161:2 = fork [2] %160 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i64>
    %162 = source {handshake.bb = 5 : ui32, handshake.name = "source7"} : <>
    %163 = constant %162 {handshake.bb = 5 : ui32, handshake.name = "constant21", value = 4 : i64} : <>, <i64>
    %164:4 = fork [4] %163 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i64>
    %165 = source {handshake.bb = 5 : ui32, handshake.name = "source8"} : <>
    %166 = constant %165 {handshake.bb = 5 : ui32, handshake.name = "constant22", value = 3 : i64} : <>, <i64>
    %167:4 = fork [4] %166 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <i64>
    %168 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %169 = constant %168 {handshake.bb = 5 : ui32, handshake.name = "constant23", value = 2 : i64} : <>, <i64>
    %170:4 = fork [4] %169 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i64>
    %171 = extui %144#3 {handshake.bb = 5 : ui32, handshake.name = "extui4"} : <i3> to <i64>
    %172:5 = fork [5] %171 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i64>
    %173 = extui %147#3 {handshake.bb = 5 : ui32, handshake.name = "extui5"} : <i3> to <i64>
    %174:2 = fork [2] %173 {handshake.bb = 5 : ui32, handshake.name = "fork32"} : <i64>
    %175 = extui %150#3 {handshake.bb = 5 : ui32, handshake.name = "extui6"} : <i3> to <i64>
    %176 = shli %172#4, %170#3 {handshake.bb = 5 : ui32, handshake.name = "shli8"} : <i64>
    %177 = trunci %176 {handshake.bb = 5 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %178 = shli %172#3, %167#3 {handshake.bb = 5 : ui32, handshake.name = "shli9"} : <i64>
    %179 = trunci %178 {handshake.bb = 5 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %180 = addi %177, %179 {handshake.bb = 5 : ui32, handshake.name = "addi22"} : <i10>
    %181 = addi %145, %180 {handshake.bb = 5 : ui32, handshake.name = "addi23"} : <i10>
    %182 = shli %172#2, %164#3 {handshake.bb = 5 : ui32, handshake.name = "shli10"} : <i64>
    %183 = trunci %182 {handshake.bb = 5 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %184 = shli %172#1, %158#1 {handshake.bb = 5 : ui32, handshake.name = "shli11"} : <i64>
    %185 = trunci %184 {handshake.bb = 5 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %186 = shli %172#0, %161#1 {handshake.bb = 5 : ui32, handshake.name = "shli12"} : <i64>
    %187 = trunci %186 {handshake.bb = 5 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %188 = addi %185, %187 {handshake.bb = 5 : ui32, handshake.name = "addi24"} : <i10>
    %189 = addi %183, %188 {handshake.bb = 5 : ui32, handshake.name = "addi25"} : <i10>
    %190 = addi %181, %189 {handshake.bb = 5 : ui32, handshake.name = "addi26"} : <i10>
    %191 = shli %174#1, %167#2 {handshake.bb = 5 : ui32, handshake.name = "shli13"} : <i64>
    %192 = trunci %191 {handshake.bb = 5 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %193 = shli %174#0, %164#2 {handshake.bb = 5 : ui32, handshake.name = "shli14"} : <i64>
    %194 = trunci %193 {handshake.bb = 5 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %195 = addi %192, %194 {handshake.bb = 5 : ui32, handshake.name = "addi27"} : <i10>
    %196 = addi %148, %195 {handshake.bb = 5 : ui32, handshake.name = "addi28"} : <i10>
    %197 = shli %175, %170#2 {handshake.bb = 5 : ui32, handshake.name = "shli15"} : <i64>
    %198 = trunci %197 {handshake.bb = 5 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %199 = addi %151, %198 {handshake.bb = 5 : ui32, handshake.name = "addi29"} : <i10>
    %200 = addi %190, %196 {handshake.bb = 5 : ui32, handshake.name = "addi3"} : <i10>
    %201 = addi %199, %154 {handshake.bb = 5 : ui32, handshake.name = "addi4"} : <i10>
    %202 = addi %200, %201 {handshake.bb = 5 : ui32, handshake.name = "addi5"} : <i10>
    %addressResult_24, %dataResult_25 = load[%202] %outputs {handshake.bb = 5 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i10>, <i32>, <i10>, <i32>
    %203 = extui %144#2 {handshake.bb = 5 : ui32, handshake.name = "extui8"} : <i3> to <i64>
    %204:5 = fork [5] %203 {handshake.bb = 5 : ui32, handshake.name = "fork33"} : <i64>
    %205 = extui %147#2 {handshake.bb = 5 : ui32, handshake.name = "extui9"} : <i3> to <i64>
    %206:2 = fork [2] %205 {handshake.bb = 5 : ui32, handshake.name = "fork34"} : <i64>
    %207 = extui %150#2 {handshake.bb = 5 : ui32, handshake.name = "extui10"} : <i3> to <i64>
    %208 = shli %204#4, %170#1 {handshake.bb = 5 : ui32, handshake.name = "shli16"} : <i64>
    %209 = trunci %208 {handshake.bb = 5 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %210 = shli %204#3, %167#1 {handshake.bb = 5 : ui32, handshake.name = "shli17"} : <i64>
    %211 = trunci %210 {handshake.bb = 5 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %212 = addi %209, %211 {handshake.bb = 5 : ui32, handshake.name = "addi30"} : <i10>
    %213 = addi %146, %212 {handshake.bb = 5 : ui32, handshake.name = "addi31"} : <i10>
    %214 = shli %204#2, %164#1 {handshake.bb = 5 : ui32, handshake.name = "shli18"} : <i64>
    %215 = trunci %214 {handshake.bb = 5 : ui32, handshake.name = "trunci18"} : <i64> to <i10>
    %216 = shli %204#1, %158#0 {handshake.bb = 5 : ui32, handshake.name = "shli19"} : <i64>
    %217 = trunci %216 {handshake.bb = 5 : ui32, handshake.name = "trunci19"} : <i64> to <i10>
    %218 = shli %204#0, %161#0 {handshake.bb = 5 : ui32, handshake.name = "shli20"} : <i64>
    %219 = trunci %218 {handshake.bb = 5 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %220 = addi %217, %219 {handshake.bb = 5 : ui32, handshake.name = "addi32"} : <i10>
    %221 = addi %215, %220 {handshake.bb = 5 : ui32, handshake.name = "addi33"} : <i10>
    %222 = addi %213, %221 {handshake.bb = 5 : ui32, handshake.name = "addi34"} : <i10>
    %223 = shli %206#1, %167#0 {handshake.bb = 5 : ui32, handshake.name = "shli21"} : <i64>
    %224 = trunci %223 {handshake.bb = 5 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %225 = shli %206#0, %164#0 {handshake.bb = 5 : ui32, handshake.name = "shli22"} : <i64>
    %226 = trunci %225 {handshake.bb = 5 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %227 = addi %224, %226 {handshake.bb = 5 : ui32, handshake.name = "addi35"} : <i10>
    %228 = addi %149, %227 {handshake.bb = 5 : ui32, handshake.name = "addi36"} : <i10>
    %229 = shli %207, %170#0 {handshake.bb = 5 : ui32, handshake.name = "shli23"} : <i64>
    %230 = trunci %229 {handshake.bb = 5 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %231 = addi %152, %230 {handshake.bb = 5 : ui32, handshake.name = "addi37"} : <i10>
    %232 = addi %222, %228 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i10>
    %233 = addi %231, %155 {handshake.bb = 5 : ui32, handshake.name = "addi7"} : <i10>
    %234 = addi %232, %233 {handshake.bb = 5 : ui32, handshake.name = "addi8"} : <i10>
    %addressResult_26, %dataResult_27 = load[%234] %outputs_0#1 {handshake.bb = 5 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %235 = addi %dataResult_25, %dataResult_27 {handshake.bb = 5 : ui32, handshake.name = "addi9"} : <i32>
    %236 = buffer %falseResult_9, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer43"} : <i3>
    %237 = extui %falseResult_13 {handshake.bb = 6 : ui32, handshake.name = "extui31"} : <i3> to <i4>
    %238 = constant %240 {handshake.bb = 6 : ui32, handshake.name = "constant5", value = 1 : i4} : <>, <i4>
    %239 = source {handshake.bb = 6 : ui32, handshake.name = "source10"} : <>
    %240 = source {handshake.bb = 6 : ui32, handshake.name = "source11"} : <>
    %241 = addi %237, %238 {handshake.bb = 6 : ui32, handshake.name = "addi10"} : <i4>
    %242:2 = fork [2] %241 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i4>
    %243 = trunci %242#0 {handshake.bb = 6 : ui32, handshake.name = "trunci24"} : <i4> to <i3>
    %244 = constant %239 {handshake.bb = 6 : ui32, handshake.name = "constant6", value = 5 : i4} : <>, <i4>
    %245 = cmpi ult, %242#1, %244 {handshake.bb = 6 : ui32, handshake.name = "cmpi1"} : <i4>
    %246:9 = fork [9] %245 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %246#0, %243 {handshake.bb = 6 : ui32, handshake.name = "cond_br14"} : <i1>, <i3>
    sink %falseResult_29 {handshake.name = "sink6"} : <i3>
    %247 = buffer %246#7, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer48"} : <i1>
    %trueResult_30, %falseResult_31 = cond_br %247, %falseResult_17 {handshake.bb = 6 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %trueResult_32, %falseResult_33 = cond_br %246#2, %falseResult {handshake.bb = 6 : ui32, handshake.name = "cond_br16"} : <i1>, <i3>
    %248 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer44"} : <i3>
    %249 = buffer %246#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer45"} : <i1>
    %trueResult_34, %falseResult_35 = cond_br %249, %248 {handshake.bb = 6 : ui32, handshake.name = "cond_br17"} : <i1>, <i3>
    %250 = buffer %246#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer47"} : <i1>
    %trueResult_36, %falseResult_37 = cond_br %250, %236 {handshake.bb = 6 : ui32, handshake.name = "cond_br18"} : <i1>, <i3>
    %251 = buffer %246#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer46"} : <i1>
    %trueResult_38, %falseResult_39 = cond_br %251, %falseResult_21 {handshake.bb = 6 : ui32, handshake.name = "cond_br19"} : <i1>, <i3>
    %trueResult_40, %falseResult_41 = cond_br %246#6, %falseResult_11 {handshake.bb = 6 : ui32, handshake.name = "cond_br20"} : <i1>, <i3>
    %trueResult_42, %falseResult_43 = cond_br %246#5, %falseResult_23 {handshake.bb = 6 : ui32, handshake.name = "cond_br21"} : <i1>, <i3>
    sink %falseResult_43 {handshake.name = "sink7"} : <i3>
    %trueResult_44, %falseResult_45 = cond_br %246#8, %falseResult_15 {handshake.bb = 6 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %252 = extui %falseResult_41 {handshake.bb = 7 : ui32, handshake.name = "extui32"} : <i3> to <i4>
    %253 = constant %255 {handshake.bb = 7 : ui32, handshake.name = "constant7", value = 1 : i4} : <>, <i4>
    %254 = source {handshake.bb = 7 : ui32, handshake.name = "source12"} : <>
    %255 = source {handshake.bb = 7 : ui32, handshake.name = "source13"} : <>
    %256 = addi %252, %253 {handshake.bb = 7 : ui32, handshake.name = "addi11"} : <i4>
    %257:2 = fork [2] %256 {handshake.bb = 7 : ui32, handshake.name = "fork37"} : <i4>
    %258 = trunci %257#0 {handshake.bb = 7 : ui32, handshake.name = "trunci25"} : <i4> to <i3>
    %259 = constant %254 {handshake.bb = 7 : ui32, handshake.name = "constant8", value = 5 : i4} : <>, <i4>
    %260 = cmpi ult, %257#1, %259 {handshake.bb = 7 : ui32, handshake.name = "cmpi2"} : <i4>
    %261:7 = fork [7] %260 {handshake.bb = 7 : ui32, handshake.name = "fork38"} : <i1>
    %262 = buffer %258, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer55"} : <i3>
    %263 = buffer %261#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer56"} : <i1>
    %trueResult_46, %falseResult_47 = cond_br %263, %262 {handshake.bb = 7 : ui32, handshake.name = "cond_br23"} : <i1>, <i3>
    sink %falseResult_47 {handshake.name = "sink9"} : <i3>
    %264 = buffer %261#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer61"} : <i1>
    %trueResult_48, %falseResult_49 = cond_br %264, %falseResult_31 {handshake.bb = 7 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    %265 = buffer %falseResult_33, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer54"} : <i3>
    %266 = buffer %261#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer58"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %266, %265 {handshake.bb = 7 : ui32, handshake.name = "cond_br25"} : <i1>, <i3>
    %267 = buffer %261#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer57"} : <i1>
    %trueResult_52, %falseResult_53 = cond_br %267, %falseResult_35 {handshake.bb = 7 : ui32, handshake.name = "cond_br26"} : <i1>, <i3>
    %268 = buffer %261#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer60"} : <i1>
    %trueResult_54, %falseResult_55 = cond_br %268, %falseResult_37 {handshake.bb = 7 : ui32, handshake.name = "cond_br27"} : <i1>, <i3>
    %269 = buffer %261#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer59"} : <i1>
    %trueResult_56, %falseResult_57 = cond_br %269, %falseResult_39 {handshake.bb = 7 : ui32, handshake.name = "cond_br28"} : <i1>, <i3>
    sink %falseResult_57 {handshake.name = "sink10"} : <i3>
    %trueResult_58, %falseResult_59 = cond_br %261#6, %falseResult_45 {handshake.bb = 7 : ui32, handshake.name = "cond_br29"} : <i1>, <>
    %270 = buffer %falseResult_53, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer62"} : <i3>
    %271 = extui %falseResult_55 {handshake.bb = 8 : ui32, handshake.name = "extui33"} : <i3> to <i4>
    %272 = constant %274 {handshake.bb = 8 : ui32, handshake.name = "constant9", value = 1 : i4} : <>, <i4>
    %273 = source {handshake.bb = 8 : ui32, handshake.name = "source14"} : <>
    %274 = source {handshake.bb = 8 : ui32, handshake.name = "source15"} : <>
    %275 = buffer %271, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer65"} : <i4>
    %276 = addi %275, %272 {handshake.bb = 8 : ui32, handshake.name = "addi12"} : <i4>
    %277:2 = fork [2] %276 {handshake.bb = 8 : ui32, handshake.name = "fork39"} : <i4>
    %278 = trunci %277#0 {handshake.bb = 8 : ui32, handshake.name = "trunci26"} : <i4> to <i3>
    %279 = constant %273 {handshake.bb = 8 : ui32, handshake.name = "constant10", value = 5 : i4} : <>, <i4>
    %280 = cmpi ult, %277#1, %279 {handshake.bb = 8 : ui32, handshake.name = "cmpi3"} : <i4>
    %281:5 = fork [5] %280 {handshake.bb = 8 : ui32, handshake.name = "fork40"} : <i1>
    %trueResult_60, %falseResult_61 = cond_br %281#0, %278 {handshake.bb = 8 : ui32, handshake.name = "cond_br30"} : <i1>, <i3>
    sink %falseResult_61 {handshake.name = "sink12"} : <i3>
    %282 = buffer %falseResult_49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer64"} : <i32>
    %283 = buffer %281#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer67"} : <i1>
    %trueResult_62, %falseResult_63 = cond_br %283, %282 {handshake.bb = 8 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    %trueResult_64, %falseResult_65 = cond_br %281#2, %falseResult_51 {handshake.bb = 8 : ui32, handshake.name = "cond_br32"} : <i1>, <i3>
    %trueResult_66, %falseResult_67 = cond_br %281#1, %270 {handshake.bb = 8 : ui32, handshake.name = "cond_br33"} : <i1>, <i3>
    sink %falseResult_67 {handshake.name = "sink13"} : <i3>
    %284 = buffer %falseResult_59, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer66"} : <>
    %285 = buffer %281#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer68"} : <i1>
    %trueResult_68, %falseResult_69 = cond_br %285, %284 {handshake.bb = 8 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %286 = extui %falseResult_65 {handshake.bb = 9 : ui32, handshake.name = "extui34"} : <i3> to <i4>
    %287 = constant %290 {handshake.bb = 9 : ui32, handshake.name = "constant33", value = 1 : i4} : <>, <i4>
    %288:2 = fork [2] %falseResult_69 {handshake.bb = 9 : ui32, handshake.name = "fork41"} : <>
    %289 = source {handshake.bb = 9 : ui32, handshake.name = "source16"} : <>
    %290 = source {handshake.bb = 9 : ui32, handshake.name = "source17"} : <>
    %291 = buffer %286, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer69"} : <i4>
    %292 = addi %291, %287 {handshake.bb = 9 : ui32, handshake.name = "addi13"} : <i4>
    %293:2 = fork [2] %292 {handshake.bb = 9 : ui32, handshake.name = "fork42"} : <i4>
    %294 = trunci %293#0 {handshake.bb = 9 : ui32, handshake.name = "trunci27"} : <i4> to <i3>
    %295 = constant %289 {handshake.bb = 9 : ui32, handshake.name = "constant34", value = 5 : i4} : <>, <i4>
    %296 = cmpi ult, %293#1, %295 {handshake.bb = 9 : ui32, handshake.name = "cmpi4"} : <i4>
    %297:4 = fork [4] %296 {handshake.bb = 9 : ui32, handshake.name = "fork43"} : <i1>
    %trueResult_70, %falseResult_71 = cond_br %297#0, %294 {handshake.bb = 9 : ui32, handshake.name = "cond_br35"} : <i1>, <i3>
    sink %falseResult_71 {handshake.name = "sink15"} : <i3>
    %trueResult_72, %falseResult_73 = cond_br %297#1, %falseResult_63 {handshake.bb = 9 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    sink %falseResult_73 {handshake.name = "sink16"} : <i32>
    %trueResult_74, %falseResult_75 = cond_br %297#2, %288#1 {handshake.bb = 9 : ui32, handshake.name = "cond_br37"} : <i1>, <>
    %298 = constant %288#0 {handshake.bb = 9 : ui32, handshake.name = "constant35", value = true} : <>, <i1>
    %trueResult_76, %falseResult_77 = cond_br %297#3, %298 {handshake.bb = 9 : ui32, handshake.name = "cond_br38"} : <i1>, <i1>
    sink %trueResult_76 {handshake.name = "sink17"} : <i1>
    %299 = extsi %falseResult_77 {handshake.bb = 9 : ui32, handshake.name = "extsi0"} : <i1> to <i32>
    %300 = mux %index_79 [%235, %299] {handshake.bb = 10 : ui32, handshake.name = "mux20"} : <i1>, [<i32>, <i32>] to <i32>
    %result_78, %index_79 = control_merge [%trueResult_14, %falseResult_75]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %301:2 = fork [2] %result_78 {handshake.bb = 10 : ui32, handshake.name = "fork44"} : <>
    end {handshake.bb = 10 : ui32, handshake.name = "end0"} %300, %memEnd_1, %memEnd, %0#1 : <i32>, <>, <>, <>
  }
}

