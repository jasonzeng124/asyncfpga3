module {
  handshake.func @ns_search(%arg0: !handshake.channel<i32>, %arg1: memref<625xi32>, %arg2: memref<625xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["x", "keys", "answer", "keys_start", "answer_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 2.000000e-01 : f64, "1" = 0.000000e+00 : f64, "2" = 0.000000e+00 : f64, "3" = 0.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [6 : ui32, 4 : ui32], "1" = [4 : ui32, 6 : ui32, 7 : ui32, 3 : ui32], "2" = [3 : ui32, 4 : ui32, 6 : ui32, 7 : ui32, 8 : ui32, 2 : ui32], "3" = [2 : ui32, 3 : ui32, 4 : ui32, 6 : ui32, 7 : ui32, 8 : ui32, 9 : ui32, 1 : ui32]}>, resNames = ["out0", "keys_end", "answer_end", "end"]} {
    %0:3 = fork [3] %arg5 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs, %memEnd = mem_controller[%arg2 : memref<625xi32>] %arg4 (%addressResult_24) %326#1 {connectedBlocks = [5 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller2"} :    (!handshake.channel<i10>) -> !handshake.channel<i32>
    %outputs_0:2, %memEnd_1 = mem_controller[%arg1 : memref<625xi32>] %arg3 (%addressResult, %addressResult_26) %326#0 {connectedBlocks = [4 : i32, 5 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i10>, !handshake.channel<i10>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui12"} : <i1> to <i3>
    %3 = mux %8#0 [%2, %trueResult_70] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i3>, <i3>] to <i3>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i3>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i3>
    %6:2 = fork [2] %5 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i3>
    %7 = mux %8#1 [%arg0, %trueResult_72] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%0#2, %trueResult_74]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %8:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %9:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <>
    %10 = constant %9#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %11 = extui %10 {handshake.bb = 2 : ui32, handshake.name = "extui13"} : <i1> to <i3>
    %12 = buffer %7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %13 = buffer %26#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i1>
    %14 = buffer %trueResult_60, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer88"} : <i3>
    %15 = mux %13 [%11, %14] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i3>
    %17:2 = fork [2] %16 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i3>
    %18 = buffer %26#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i1>
    %19 = mux %18 [%12, %trueResult_62] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %20 = buffer %26#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i1>
    %21 = buffer %trueResult_64, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer90"} : <i3>
    %22 = mux %20 [%6#1, %21] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i3>, <i3>] to <i3>
    %23 = buffer %26#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i1>
    %24 = buffer %trueResult_66, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer92"} : <i3>
    %25 = mux %23 [%6#0, %24] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i3>, <i3>] to <i3>
    %result_2, %index_3 = control_merge [%9#1, %trueResult_68]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %26:4 = fork [4] %index_3 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i1>
    %27:2 = fork [2] %result_2 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <>
    %28 = constant %27#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i1>
    %30 = extui %29 {handshake.bb = 3 : ui32, handshake.name = "extui14"} : <i1> to <i3>
    %31 = buffer %19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i32>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %33 = buffer %22, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i3>
    %34 = buffer %25, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i3>
    %35 = buffer %17#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i3>
    %36 = buffer %48#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i1>
    %37 = mux %36 [%30, %trueResult_46] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i3>, <i3>] to <i3>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i3>
    %39:2 = fork [2] %38 {handshake.bb = 3 : ui32, handshake.name = "fork7"} : <i3>
    %40 = mux %48#5 [%32, %trueResult_48] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %41 = mux %48#1 [%33, %trueResult_50] {handshake.bb = 3 : ui32, handshake.name = "mux8"} : <i1>, [<i3>, <i3>] to <i3>
    %42 = buffer %34, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i3>
    %43 = mux %48#0 [%42, %trueResult_52] {handshake.bb = 3 : ui32, handshake.name = "mux9"} : <i1>, [<i3>, <i3>] to <i3>
    %44 = mux %48#3 [%17#1, %trueResult_54] {handshake.bb = 3 : ui32, handshake.name = "mux10"} : <i1>, [<i3>, <i3>] to <i3>
    %45 = mux %48#2 [%35, %trueResult_56] {handshake.bb = 3 : ui32, handshake.name = "mux11"} : <i1>, [<i3>, <i3>] to <i3>
    %46 = buffer %27#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <>
    %47 = buffer %trueResult_58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer86"} : <>
    %result_4, %index_5 = control_merge [%46, %47]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %48:6 = fork [6] %index_5 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i1>
    %49:2 = fork [2] %result_4 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <>
    %50 = constant %49#0 {handshake.bb = 3 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %51 = extui %50 {handshake.bb = 4 : ui32, handshake.name = "extui15"} : <i1> to <i3>
    %52 = buffer %40, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %53 = buffer %41, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i3>
    %54 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i3>
    %55 = buffer %44, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i3>
    %56 = buffer %45, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i3>
    %57 = mux %89#6 [%51, %trueResult_28] {handshake.bb = 4 : ui32, handshake.name = "mux12"} : <i1>, [<i3>, <i3>] to <i3>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer23"} : <i3>
    %59:2 = fork [2] %58 {handshake.bb = 4 : ui32, handshake.name = "fork10"} : <i3>
    %60 = extui %59#0 {handshake.bb = 4 : ui32, handshake.name = "extui16"} : <i3> to <i10>
    %61 = mux %89#7 [%52, %trueResult_30] {handshake.bb = 4 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer26"} : <i32>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer27"} : <i32>
    %64:2 = fork [2] %63 {handshake.bb = 4 : ui32, handshake.name = "fork11"} : <i32>
    %65 = mux %89#1 [%53, %trueResult_32] {handshake.bb = 4 : ui32, handshake.name = "mux14"} : <i1>, [<i3>, <i3>] to <i3>
    %66 = mux %89#0 [%54, %trueResult_34] {handshake.bb = 4 : ui32, handshake.name = "mux15"} : <i1>, [<i3>, <i3>] to <i3>
    %67 = buffer %66, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer30"} : <i3>
    %68:3 = fork [3] %67 {handshake.bb = 4 : ui32, handshake.name = "fork12"} : <i3>
    %69 = extui %68#0 {handshake.bb = 4 : ui32, handshake.name = "extui17"} : <i3> to <i10>
    %70 = extui %68#2 {handshake.bb = 4 : ui32, handshake.name = "extui18"} : <i3> to <i64>
    %71 = buffer %70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer33"} : <i64>
    %72:5 = fork [5] %71 {handshake.bb = 4 : ui32, handshake.name = "fork13"} : <i64>
    %73 = mux %89#3 [%55, %trueResult_36] {handshake.bb = 4 : ui32, handshake.name = "mux16"} : <i1>, [<i3>, <i3>] to <i3>
    %74 = mux %89#2 [%56, %trueResult_38] {handshake.bb = 4 : ui32, handshake.name = "mux17"} : <i1>, [<i3>, <i3>] to <i3>
    %75 = buffer %74, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer36"} : <i3>
    %76:3 = fork [3] %75 {handshake.bb = 4 : ui32, handshake.name = "fork14"} : <i3>
    %77 = extui %76#0 {handshake.bb = 4 : ui32, handshake.name = "extui19"} : <i3> to <i10>
    %78 = extui %76#2 {handshake.bb = 4 : ui32, handshake.name = "extui20"} : <i3> to <i64>
    %79:2 = fork [2] %78 {handshake.bb = 4 : ui32, handshake.name = "fork15"} : <i64>
    %80 = buffer %89#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer47"} : <i1>
    %81 = buffer %trueResult_40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer78"} : <i3>
    %82 = mux %80 [%39#1, %81] {handshake.bb = 4 : ui32, handshake.name = "mux18"} : <i1>, [<i3>, <i3>] to <i3>
    %83 = mux %89#4 [%39#0, %trueResult_42] {handshake.bb = 4 : ui32, handshake.name = "mux19"} : <i1>, [<i3>, <i3>] to <i3>
    %84 = buffer %83, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer42"} : <i3>
    %85 = buffer %84, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer43"} : <i3>
    %86:3 = fork [3] %85 {handshake.bb = 4 : ui32, handshake.name = "fork16"} : <i3>
    %87 = extui %86#0 {handshake.bb = 4 : ui32, handshake.name = "extui21"} : <i3> to <i10>
    %88 = extui %86#2 {handshake.bb = 4 : ui32, handshake.name = "extui22"} : <i3> to <i64>
    %result_6, %index_7 = control_merge [%49#1, %trueResult_44]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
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
    %103 = shli %72#0, %102#1 {handshake.bb = 4 : ui32, handshake.name = "shli0"} : <i64>
    %104 = trunci %103 {handshake.bb = 4 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %105 = buffer %99#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer49"} : <i64>
    %106 = shli %72#1, %105 {handshake.bb = 4 : ui32, handshake.name = "shli1"} : <i64>
    %107 = trunci %106 {handshake.bb = 4 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %108 = addi %104, %107 {handshake.bb = 4 : ui32, handshake.name = "addi14"} : <i10>
    %109 = buffer %69, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer32"} : <i10>
    %110 = addi %109, %108 {handshake.bb = 4 : ui32, handshake.name = "addi15"} : <i10>
    %111 = buffer %96#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer48"} : <i64>
    %112 = shli %72#2, %111 {handshake.bb = 4 : ui32, handshake.name = "shli2"} : <i64>
    %113 = trunci %112 {handshake.bb = 4 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %114 = shli %72#3, %91 {handshake.bb = 4 : ui32, handshake.name = "shli3"} : <i64>
    %115 = trunci %114 {handshake.bb = 4 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %116 = shli %72#4, %93 {handshake.bb = 4 : ui32, handshake.name = "shli4"} : <i64>
    %117 = trunci %116 {handshake.bb = 4 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %118 = addi %115, %117 {handshake.bb = 4 : ui32, handshake.name = "addi16"} : <i10>
    %119 = addi %113, %118 {handshake.bb = 4 : ui32, handshake.name = "addi17"} : <i10>
    %120 = buffer %110, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer51"} : <i10>
    %121 = buffer %119, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer52"} : <i10>
    %122 = addi %120, %121 {handshake.bb = 4 : ui32, handshake.name = "addi18"} : <i10>
    %123 = shli %79#0, %99#0 {handshake.bb = 4 : ui32, handshake.name = "shli5"} : <i64>
    %124 = trunci %123 {handshake.bb = 4 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %125 = buffer %79#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer39"} : <i64>
    %126 = shli %125, %96#0 {handshake.bb = 4 : ui32, handshake.name = "shli6"} : <i64>
    %127 = trunci %126 {handshake.bb = 4 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %128 = buffer %124, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer53"} : <i10>
    %129 = addi %128, %127 {handshake.bb = 4 : ui32, handshake.name = "addi19"} : <i10>
    %130 = buffer %77, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer38"} : <i10>
    %131 = buffer %129, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer54"} : <i10>
    %132 = addi %130, %131 {handshake.bb = 4 : ui32, handshake.name = "addi20"} : <i10>
    %133 = buffer %102#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer50"} : <i64>
    %134 = shli %88, %133 {handshake.bb = 4 : ui32, handshake.name = "shli7"} : <i64>
    %135 = trunci %134 {handshake.bb = 4 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %136 = addi %87, %135 {handshake.bb = 4 : ui32, handshake.name = "addi21"} : <i10>
    %137 = buffer %132, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer55"} : <i10>
    %138 = addi %122, %137 {handshake.bb = 4 : ui32, handshake.name = "addi0"} : <i10>
    %139 = buffer %60, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer25"} : <i10>
    %140 = addi %136, %139 {handshake.bb = 4 : ui32, handshake.name = "addi1"} : <i10>
    %141 = addi %138, %140 {handshake.bb = 4 : ui32, handshake.name = "addi2"} : <i10>
    %addressResult, %dataResult = load[%141] %outputs_0#0 {handshake.bb = 4 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %142 = cmpi eq, %dataResult, %64#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi0"} : <i32>
    %143:9 = fork [9] %142 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i1>
    %144 = buffer %65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer28"} : <i3>
    %145 = buffer %144, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer29"} : <i3>
    %146 = buffer %143#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer56"} : <i1>
    %trueResult, %falseResult = cond_br %146, %145 {handshake.bb = 4 : ui32, handshake.name = "cond_br5"} : <i1>, <i3>
    %147 = buffer %73, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer34"} : <i3>
    %148 = buffer %147, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer35"} : <i3>
    %trueResult_8, %falseResult_9 = cond_br %143#3, %148 {handshake.bb = 4 : ui32, handshake.name = "cond_br6"} : <i1>, <i3>
    %149 = buffer %82, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer40"} : <i3>
    %150 = buffer %149, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer41"} : <i3>
    %trueResult_10, %falseResult_11 = cond_br %143#5, %150 {handshake.bb = 4 : ui32, handshake.name = "cond_br7"} : <i1>, <i3>
    %151 = buffer %59#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer24"} : <i3>
    %trueResult_12, %falseResult_13 = cond_br %143#6, %151 {handshake.bb = 4 : ui32, handshake.name = "cond_br8"} : <i1>, <i3>
    %152 = buffer %result_6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer45"} : <>
    %153 = buffer %152, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer46"} : <>
    %trueResult_14, %falseResult_15 = cond_br %143#8, %153 {handshake.bb = 4 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %trueResult_16, %falseResult_17 = cond_br %143#7, %64#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    sink %trueResult_16 {handshake.name = "sink0"} : <i32>
    %154 = buffer %68#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer31"} : <i3>
    %trueResult_18, %falseResult_19 = cond_br %143#0, %154 {handshake.bb = 4 : ui32, handshake.name = "cond_br11"} : <i1>, <i3>
    sink %trueResult_18 {handshake.name = "sink1"} : <i3>
    %155 = buffer %76#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer37"} : <i3>
    %156 = buffer %143#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer57"} : <i1>
    %trueResult_20, %falseResult_21 = cond_br %156, %155 {handshake.bb = 4 : ui32, handshake.name = "cond_br12"} : <i1>, <i3>
    sink %trueResult_20 {handshake.name = "sink2"} : <i3>
    %157 = buffer %86#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer44"} : <i3>
    %158 = buffer %143#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer58"} : <i1>
    %trueResult_22, %falseResult_23 = cond_br %158, %157 {handshake.bb = 4 : ui32, handshake.name = "cond_br13"} : <i1>, <i3>
    sink %trueResult_22 {handshake.name = "sink3"} : <i3>
    %159 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer61"} : <i3>
    %160:4 = fork [4] %159 {handshake.bb = 5 : ui32, handshake.name = "fork22"} : <i3>
    %161 = extui %160#0 {handshake.bb = 5 : ui32, handshake.name = "extui23"} : <i3> to <i10>
    %162 = extui %160#1 {handshake.bb = 5 : ui32, handshake.name = "extui24"} : <i3> to <i10>
    %163 = buffer %trueResult_8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer62"} : <i3>
    %164:4 = fork [4] %163 {handshake.bb = 5 : ui32, handshake.name = "fork23"} : <i3>
    %165 = extui %164#0 {handshake.bb = 5 : ui32, handshake.name = "extui25"} : <i3> to <i10>
    %166 = extui %164#1 {handshake.bb = 5 : ui32, handshake.name = "extui26"} : <i3> to <i10>
    %167 = buffer %trueResult_10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer63"} : <i3>
    %168:4 = fork [4] %167 {handshake.bb = 5 : ui32, handshake.name = "fork24"} : <i3>
    %169 = extui %168#0 {handshake.bb = 5 : ui32, handshake.name = "extui27"} : <i3> to <i10>
    %170 = extui %168#1 {handshake.bb = 5 : ui32, handshake.name = "extui28"} : <i3> to <i10>
    %171:2 = fork [2] %trueResult_12 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <i3>
    %172 = buffer %171#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer64"} : <i3>
    %173 = extui %172 {handshake.bb = 5 : ui32, handshake.name = "extui29"} : <i3> to <i10>
    %174 = extui %171#1 {handshake.bb = 5 : ui32, handshake.name = "extui30"} : <i3> to <i10>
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
    %190 = extui %160#3 {handshake.bb = 5 : ui32, handshake.name = "extui4"} : <i3> to <i64>
    %191:5 = fork [5] %190 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i64>
    %192 = extui %164#3 {handshake.bb = 5 : ui32, handshake.name = "extui5"} : <i3> to <i64>
    %193:2 = fork [2] %192 {handshake.bb = 5 : ui32, handshake.name = "fork32"} : <i64>
    %194 = extui %168#3 {handshake.bb = 5 : ui32, handshake.name = "extui6"} : <i3> to <i64>
    %195 = shli %191#4, %189#3 {handshake.bb = 5 : ui32, handshake.name = "shli8"} : <i64>
    %196 = trunci %195 {handshake.bb = 5 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %197 = shli %191#3, %186#3 {handshake.bb = 5 : ui32, handshake.name = "shli9"} : <i64>
    %198 = trunci %197 {handshake.bb = 5 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %199 = addi %196, %198 {handshake.bb = 5 : ui32, handshake.name = "addi22"} : <i10>
    %200 = addi %161, %199 {handshake.bb = 5 : ui32, handshake.name = "addi23"} : <i10>
    %201 = shli %191#2, %183#3 {handshake.bb = 5 : ui32, handshake.name = "shli10"} : <i64>
    %202 = trunci %201 {handshake.bb = 5 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %203 = shli %191#1, %177#1 {handshake.bb = 5 : ui32, handshake.name = "shli11"} : <i64>
    %204 = trunci %203 {handshake.bb = 5 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %205 = shli %191#0, %180#1 {handshake.bb = 5 : ui32, handshake.name = "shli12"} : <i64>
    %206 = trunci %205 {handshake.bb = 5 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %207 = addi %204, %206 {handshake.bb = 5 : ui32, handshake.name = "addi24"} : <i10>
    %208 = addi %202, %207 {handshake.bb = 5 : ui32, handshake.name = "addi25"} : <i10>
    %209 = addi %200, %208 {handshake.bb = 5 : ui32, handshake.name = "addi26"} : <i10>
    %210 = shli %193#1, %186#2 {handshake.bb = 5 : ui32, handshake.name = "shli13"} : <i64>
    %211 = trunci %210 {handshake.bb = 5 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %212 = shli %193#0, %183#2 {handshake.bb = 5 : ui32, handshake.name = "shli14"} : <i64>
    %213 = trunci %212 {handshake.bb = 5 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %214 = addi %211, %213 {handshake.bb = 5 : ui32, handshake.name = "addi27"} : <i10>
    %215 = addi %165, %214 {handshake.bb = 5 : ui32, handshake.name = "addi28"} : <i10>
    %216 = shli %194, %189#2 {handshake.bb = 5 : ui32, handshake.name = "shli15"} : <i64>
    %217 = trunci %216 {handshake.bb = 5 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %218 = addi %169, %217 {handshake.bb = 5 : ui32, handshake.name = "addi29"} : <i10>
    %219 = buffer %209, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer65"} : <i10>
    %220 = buffer %215, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer66"} : <i10>
    %221 = addi %219, %220 {handshake.bb = 5 : ui32, handshake.name = "addi3"} : <i10>
    %222 = addi %218, %173 {handshake.bb = 5 : ui32, handshake.name = "addi4"} : <i10>
    %223 = addi %221, %222 {handshake.bb = 5 : ui32, handshake.name = "addi5"} : <i10>
    %addressResult_24, %dataResult_25 = load[%223] %outputs {handshake.bb = 5 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i10>, <i32>, <i10>, <i32>
    %224 = extui %160#2 {handshake.bb = 5 : ui32, handshake.name = "extui8"} : <i3> to <i64>
    %225:5 = fork [5] %224 {handshake.bb = 5 : ui32, handshake.name = "fork33"} : <i64>
    %226 = extui %164#2 {handshake.bb = 5 : ui32, handshake.name = "extui9"} : <i3> to <i64>
    %227:2 = fork [2] %226 {handshake.bb = 5 : ui32, handshake.name = "fork34"} : <i64>
    %228 = extui %168#2 {handshake.bb = 5 : ui32, handshake.name = "extui10"} : <i3> to <i64>
    %229 = shli %225#4, %189#1 {handshake.bb = 5 : ui32, handshake.name = "shli16"} : <i64>
    %230 = trunci %229 {handshake.bb = 5 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %231 = shli %225#3, %186#1 {handshake.bb = 5 : ui32, handshake.name = "shli17"} : <i64>
    %232 = trunci %231 {handshake.bb = 5 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %233 = addi %230, %232 {handshake.bb = 5 : ui32, handshake.name = "addi30"} : <i10>
    %234 = addi %162, %233 {handshake.bb = 5 : ui32, handshake.name = "addi31"} : <i10>
    %235 = shli %225#2, %183#1 {handshake.bb = 5 : ui32, handshake.name = "shli18"} : <i64>
    %236 = trunci %235 {handshake.bb = 5 : ui32, handshake.name = "trunci18"} : <i64> to <i10>
    %237 = shli %225#1, %177#0 {handshake.bb = 5 : ui32, handshake.name = "shli19"} : <i64>
    %238 = trunci %237 {handshake.bb = 5 : ui32, handshake.name = "trunci19"} : <i64> to <i10>
    %239 = shli %225#0, %180#0 {handshake.bb = 5 : ui32, handshake.name = "shli20"} : <i64>
    %240 = trunci %239 {handshake.bb = 5 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %241 = addi %238, %240 {handshake.bb = 5 : ui32, handshake.name = "addi32"} : <i10>
    %242 = addi %236, %241 {handshake.bb = 5 : ui32, handshake.name = "addi33"} : <i10>
    %243 = addi %234, %242 {handshake.bb = 5 : ui32, handshake.name = "addi34"} : <i10>
    %244 = shli %227#1, %186#0 {handshake.bb = 5 : ui32, handshake.name = "shli21"} : <i64>
    %245 = trunci %244 {handshake.bb = 5 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %246 = shli %227#0, %183#0 {handshake.bb = 5 : ui32, handshake.name = "shli22"} : <i64>
    %247 = trunci %246 {handshake.bb = 5 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %248 = addi %245, %247 {handshake.bb = 5 : ui32, handshake.name = "addi35"} : <i10>
    %249 = addi %166, %248 {handshake.bb = 5 : ui32, handshake.name = "addi36"} : <i10>
    %250 = shli %228, %189#0 {handshake.bb = 5 : ui32, handshake.name = "shli23"} : <i64>
    %251 = trunci %250 {handshake.bb = 5 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %252 = addi %170, %251 {handshake.bb = 5 : ui32, handshake.name = "addi37"} : <i10>
    %253 = buffer %243, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer67"} : <i10>
    %254 = addi %253, %249 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i10>
    %255 = addi %252, %174 {handshake.bb = 5 : ui32, handshake.name = "addi7"} : <i10>
    %256 = buffer %254, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer68"} : <i10>
    %257 = buffer %255, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer69"} : <i10>
    %258 = addi %256, %257 {handshake.bb = 5 : ui32, handshake.name = "addi8"} : <i10>
    %addressResult_26, %dataResult_27 = load[%258] %outputs_0#1 {handshake.bb = 5 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %259 = addi %dataResult_25, %dataResult_27 {handshake.bb = 5 : ui32, handshake.name = "addi9"} : <i32>
    %260 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer60"} : <i3>
    %261 = extui %falseResult_13 {handshake.bb = 6 : ui32, handshake.name = "extui31"} : <i3> to <i4>
    %262 = constant %265 {handshake.bb = 6 : ui32, handshake.name = "constant5", value = 1 : i4} : <>, <i4>
    %263 = buffer %falseResult_15, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer59"} : <>
    %264 = source {handshake.bb = 6 : ui32, handshake.name = "source10"} : <>
    %265 = source {handshake.bb = 6 : ui32, handshake.name = "source11"} : <>
    %266 = buffer %261, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer73"} : <i4>
    %267 = addi %266, %262 {handshake.bb = 6 : ui32, handshake.name = "addi10"} : <i4>
    %268 = buffer %267, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer74"} : <i4>
    %269:2 = fork [2] %268 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i4>
    %270 = trunci %269#0 {handshake.bb = 6 : ui32, handshake.name = "trunci24"} : <i4> to <i3>
    %271 = constant %264 {handshake.bb = 6 : ui32, handshake.name = "constant6", value = 5 : i4} : <>, <i4>
    %272 = cmpi ult, %269#1, %271 {handshake.bb = 6 : ui32, handshake.name = "cmpi1"} : <i4>
    %273 = buffer %272, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer76"} : <i1>
    %274:9 = fork [9] %273 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i1>
    %275 = buffer %270, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer75"} : <i3>
    %trueResult_28, %falseResult_29 = cond_br %274#0, %275 {handshake.bb = 6 : ui32, handshake.name = "cond_br14"} : <i1>, <i3>
    sink %falseResult_29 {handshake.name = "sink6"} : <i3>
    %276 = buffer %falseResult_17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer70"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %274#7, %276 {handshake.bb = 6 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %277 = buffer %274#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer77"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %277, %falseResult {handshake.bb = 6 : ui32, handshake.name = "cond_br16"} : <i1>, <i3>
    %trueResult_34, %falseResult_35 = cond_br %274#1, %260 {handshake.bb = 6 : ui32, handshake.name = "cond_br17"} : <i1>, <i3>
    %278 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer71"} : <i3>
    %trueResult_36, %falseResult_37 = cond_br %274#4, %278 {handshake.bb = 6 : ui32, handshake.name = "cond_br18"} : <i1>, <i3>
    %trueResult_38, %falseResult_39 = cond_br %274#3, %falseResult_21 {handshake.bb = 6 : ui32, handshake.name = "cond_br19"} : <i1>, <i3>
    %279 = buffer %falseResult_11, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer72"} : <i3>
    %trueResult_40, %falseResult_41 = cond_br %274#6, %279 {handshake.bb = 6 : ui32, handshake.name = "cond_br20"} : <i1>, <i3>
    %trueResult_42, %falseResult_43 = cond_br %274#5, %falseResult_23 {handshake.bb = 6 : ui32, handshake.name = "cond_br21"} : <i1>, <i3>
    sink %falseResult_43 {handshake.name = "sink7"} : <i3>
    %trueResult_44, %falseResult_45 = cond_br %274#8, %263 {handshake.bb = 6 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %280 = buffer %falseResult_41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer79"} : <i3>
    %281 = extui %280 {handshake.bb = 7 : ui32, handshake.name = "extui32"} : <i3> to <i4>
    %282 = constant %284 {handshake.bb = 7 : ui32, handshake.name = "constant7", value = 1 : i4} : <>, <i4>
    %283 = source {handshake.bb = 7 : ui32, handshake.name = "source12"} : <>
    %284 = source {handshake.bb = 7 : ui32, handshake.name = "source13"} : <>
    %285 = addi %281, %282 {handshake.bb = 7 : ui32, handshake.name = "addi11"} : <i4>
    %286 = buffer %285, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer82"} : <i4>
    %287:2 = fork [2] %286 {handshake.bb = 7 : ui32, handshake.name = "fork37"} : <i4>
    %288 = trunci %287#0 {handshake.bb = 7 : ui32, handshake.name = "trunci25"} : <i4> to <i3>
    %289 = constant %283 {handshake.bb = 7 : ui32, handshake.name = "constant8", value = 5 : i4} : <>, <i4>
    %290 = cmpi ult, %287#1, %289 {handshake.bb = 7 : ui32, handshake.name = "cmpi2"} : <i4>
    %291:7 = fork [7] %290 {handshake.bb = 7 : ui32, handshake.name = "fork38"} : <i1>
    %trueResult_46, %falseResult_47 = cond_br %291#0, %288 {handshake.bb = 7 : ui32, handshake.name = "cond_br23"} : <i1>, <i3>
    sink %falseResult_47 {handshake.name = "sink9"} : <i3>
    %trueResult_48, %falseResult_49 = cond_br %291#5, %falseResult_31 {handshake.bb = 7 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    %trueResult_50, %falseResult_51 = cond_br %291#2, %falseResult_33 {handshake.bb = 7 : ui32, handshake.name = "cond_br25"} : <i1>, <i3>
    %292 = buffer %falseResult_35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer80"} : <i3>
    %293 = buffer %291#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer83"} : <i1>
    %trueResult_52, %falseResult_53 = cond_br %293, %292 {handshake.bb = 7 : ui32, handshake.name = "cond_br26"} : <i1>, <i3>
    %trueResult_54, %falseResult_55 = cond_br %291#4, %falseResult_37 {handshake.bb = 7 : ui32, handshake.name = "cond_br27"} : <i1>, <i3>
    %294 = buffer %falseResult_39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer81"} : <i3>
    %295 = buffer %291#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer84"} : <i1>
    %trueResult_56, %falseResult_57 = cond_br %295, %294 {handshake.bb = 7 : ui32, handshake.name = "cond_br28"} : <i1>, <i3>
    sink %falseResult_57 {handshake.name = "sink10"} : <i3>
    %trueResult_58, %falseResult_59 = cond_br %291#6, %falseResult_45 {handshake.bb = 7 : ui32, handshake.name = "cond_br29"} : <i1>, <>
    %296 = buffer %falseResult_55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer85"} : <i3>
    %297 = extui %296 {handshake.bb = 8 : ui32, handshake.name = "extui33"} : <i3> to <i4>
    %298 = constant %300 {handshake.bb = 8 : ui32, handshake.name = "constant9", value = 1 : i4} : <>, <i4>
    %299 = source {handshake.bb = 8 : ui32, handshake.name = "source14"} : <>
    %300 = source {handshake.bb = 8 : ui32, handshake.name = "source15"} : <>
    %301 = addi %297, %298 {handshake.bb = 8 : ui32, handshake.name = "addi12"} : <i4>
    %302:2 = fork [2] %301 {handshake.bb = 8 : ui32, handshake.name = "fork39"} : <i4>
    %303 = trunci %302#0 {handshake.bb = 8 : ui32, handshake.name = "trunci26"} : <i4> to <i3>
    %304 = constant %299 {handshake.bb = 8 : ui32, handshake.name = "constant10", value = 5 : i4} : <>, <i4>
    %305 = cmpi ult, %302#1, %304 {handshake.bb = 8 : ui32, handshake.name = "cmpi3"} : <i4>
    %306:5 = fork [5] %305 {handshake.bb = 8 : ui32, handshake.name = "fork40"} : <i1>
    %trueResult_60, %falseResult_61 = cond_br %306#0, %303 {handshake.bb = 8 : ui32, handshake.name = "cond_br30"} : <i1>, <i3>
    sink %falseResult_61 {handshake.name = "sink12"} : <i3>
    %307 = buffer %306#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer87"} : <i1>
    %trueResult_62, %falseResult_63 = cond_br %307, %falseResult_49 {handshake.bb = 8 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    %trueResult_64, %falseResult_65 = cond_br %306#2, %falseResult_51 {handshake.bb = 8 : ui32, handshake.name = "cond_br32"} : <i1>, <i3>
    %trueResult_66, %falseResult_67 = cond_br %306#1, %falseResult_53 {handshake.bb = 8 : ui32, handshake.name = "cond_br33"} : <i1>, <i3>
    sink %falseResult_67 {handshake.name = "sink13"} : <i3>
    %trueResult_68, %falseResult_69 = cond_br %306#4, %falseResult_59 {handshake.bb = 8 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %308 = buffer %falseResult_63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer89"} : <i32>
    %309 = buffer %falseResult_65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer91"} : <i3>
    %310 = extui %309 {handshake.bb = 9 : ui32, handshake.name = "extui34"} : <i3> to <i4>
    %311 = constant %315 {handshake.bb = 9 : ui32, handshake.name = "constant33", value = 1 : i4} : <>, <i4>
    %312 = buffer %falseResult_69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer93"} : <>
    %313:2 = fork [2] %312 {handshake.bb = 9 : ui32, handshake.name = "fork41"} : <>
    %314 = source {handshake.bb = 9 : ui32, handshake.name = "source16"} : <>
    %315 = source {handshake.bb = 9 : ui32, handshake.name = "source17"} : <>
    %316 = addi %310, %311 {handshake.bb = 9 : ui32, handshake.name = "addi13"} : <i4>
    %317 = buffer %316, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer94"} : <i4>
    %318:2 = fork [2] %317 {handshake.bb = 9 : ui32, handshake.name = "fork42"} : <i4>
    %319 = trunci %318#0 {handshake.bb = 9 : ui32, handshake.name = "trunci27"} : <i4> to <i3>
    %320 = constant %314 {handshake.bb = 9 : ui32, handshake.name = "constant34", value = 5 : i4} : <>, <i4>
    %321 = cmpi ult, %318#1, %320 {handshake.bb = 9 : ui32, handshake.name = "cmpi4"} : <i4>
    %322:4 = fork [4] %321 {handshake.bb = 9 : ui32, handshake.name = "fork43"} : <i1>
    %trueResult_70, %falseResult_71 = cond_br %322#0, %319 {handshake.bb = 9 : ui32, handshake.name = "cond_br35"} : <i1>, <i3>
    sink %falseResult_71 {handshake.name = "sink15"} : <i3>
    %trueResult_72, %falseResult_73 = cond_br %322#1, %308 {handshake.bb = 9 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    sink %falseResult_73 {handshake.name = "sink16"} : <i32>
    %trueResult_74, %falseResult_75 = cond_br %322#2, %313#1 {handshake.bb = 9 : ui32, handshake.name = "cond_br37"} : <i1>, <>
    %323 = constant %313#0 {handshake.bb = 9 : ui32, handshake.name = "constant35", value = true} : <>, <i1>
    %trueResult_76, %falseResult_77 = cond_br %322#3, %323 {handshake.bb = 9 : ui32, handshake.name = "cond_br38"} : <i1>, <i1>
    sink %trueResult_76 {handshake.name = "sink17"} : <i1>
    %324 = extsi %falseResult_77 {handshake.bb = 9 : ui32, handshake.name = "extsi0"} : <i1> to <i32>
    %325 = mux %index_79 [%259, %324] {handshake.bb = 10 : ui32, handshake.name = "mux20"} : <i1>, [<i32>, <i32>] to <i32>
    %result_78, %index_79 = control_merge [%trueResult_14, %falseResult_75]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %326:2 = fork [2] %result_78 {handshake.bb = 10 : ui32, handshake.name = "fork44"} : <>
    end {handshake.bb = 10 : ui32, handshake.name = "end0"} %325, %memEnd_1, %memEnd, %0#1 : <i32>, <>, <>, <>
  }
}

