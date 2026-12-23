module {
  handshake.func @ns_search(%arg0: !handshake.channel<i32>, %arg1: memref<625xi32>, %arg2: memref<625xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["x", "keys", "answer", "keys_start", "answer_start", "start"], resNames = ["out0", "keys_end", "answer_end", "end"]} {
    %0:3 = fork [3] %arg5 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs, %memEnd = mem_controller[%arg2 : memref<625xi32>] %arg4 (%addressResult_24) %339#1 {connectedBlocks = [5 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller2"} :    (!handshake.channel<i10>) -> !handshake.channel<i32>
    %outputs_0:2, %memEnd_1 = mem_controller[%arg1 : memref<625xi32>] %arg3 (%addressResult, %addressResult_26) %339#0 {connectedBlocks = [4 : i32, 5 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i10>, !handshake.channel<i10>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui12"} : <i1> to <i3>
    %3 = mux %8#0 [%2, %trueResult_70] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i3>, <i3>] to <i3>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i3>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i3>
    %6:2 = fork [2] %5 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i3>
    %7 = mux %8#1 [%arg0, %trueResult_72] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%0#2, %trueResult_74]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %8:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %9 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %11:2 = fork [2] %10 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <>
    %12 = constant %11#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %13 = extui %12 {handshake.bb = 2 : ui32, handshake.name = "extui13"} : <i1> to <i3>
    %14 = buffer %7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %16 = mux %23#2 [%13, %trueResult_60] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i3>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i3>
    %19:2 = fork [2] %18 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i3>
    %20 = mux %23#3 [%15, %trueResult_62] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %21 = mux %23#1 [%6#1, %trueResult_64] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i3>, <i3>] to <i3>
    %22 = mux %23#0 [%6#0, %trueResult_66] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i3>, <i3>] to <i3>
    %result_2, %index_3 = control_merge [%11#1, %trueResult_68]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %23:4 = fork [4] %index_3 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i1>
    %24 = buffer %result_2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <>
    %25 = buffer %24, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <>
    %26:2 = fork [2] %25 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <>
    %27 = constant %26#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %28 = extui %27 {handshake.bb = 3 : ui32, handshake.name = "extui14"} : <i1> to <i3>
    %29 = buffer %20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %31 = buffer %21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i3>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i3>
    %33 = buffer %22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i3>
    %34 = buffer %33, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i3>
    %35 = mux %44#4 [%28, %trueResult_46] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i3>, <i3>] to <i3>
    %36 = buffer %35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i3>
    %37 = buffer %36, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i3>
    %38:2 = fork [2] %37 {handshake.bb = 3 : ui32, handshake.name = "fork7"} : <i3>
    %39 = mux %44#5 [%30, %trueResult_48] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %40 = mux %44#1 [%32, %trueResult_50] {handshake.bb = 3 : ui32, handshake.name = "mux8"} : <i1>, [<i3>, <i3>] to <i3>
    %41 = mux %44#0 [%34, %trueResult_52] {handshake.bb = 3 : ui32, handshake.name = "mux9"} : <i1>, [<i3>, <i3>] to <i3>
    %42 = mux %44#3 [%19#1, %trueResult_54] {handshake.bb = 3 : ui32, handshake.name = "mux10"} : <i1>, [<i3>, <i3>] to <i3>
    %43 = mux %44#2 [%19#0, %trueResult_56] {handshake.bb = 3 : ui32, handshake.name = "mux11"} : <i1>, [<i3>, <i3>] to <i3>
    %result_4, %index_5 = control_merge [%26#1, %trueResult_58]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %44:6 = fork [6] %index_5 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i1>
    %45 = buffer %result_4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <>
    %46 = buffer %45, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <>
    %47:2 = fork [2] %46 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <>
    %48 = constant %47#0 {handshake.bb = 3 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %49 = extui %48 {handshake.bb = 4 : ui32, handshake.name = "extui15"} : <i1> to <i3>
    %50 = buffer %39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %52 = buffer %40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i3>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i3>
    %54 = buffer %41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i3>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i3>
    %56 = buffer %42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i3>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i3>
    %58 = buffer %43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i3>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i3>
    %60 = mux %92#6 [%49, %trueResult_28] {handshake.bb = 4 : ui32, handshake.name = "mux12"} : <i1>, [<i3>, <i3>] to <i3>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer30"} : <i3>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer31"} : <i3>
    %63:2 = fork [2] %62 {handshake.bb = 4 : ui32, handshake.name = "fork10"} : <i3>
    %64 = extui %63#0 {handshake.bb = 4 : ui32, handshake.name = "extui16"} : <i3> to <i10>
    %65 = mux %92#7 [%51, %trueResult_30] {handshake.bb = 4 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %66 = buffer %65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer32"} : <i32>
    %67 = buffer %66, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer33"} : <i32>
    %68:2 = fork [2] %67 {handshake.bb = 4 : ui32, handshake.name = "fork11"} : <i32>
    %69 = mux %92#1 [%53, %trueResult_32] {handshake.bb = 4 : ui32, handshake.name = "mux14"} : <i1>, [<i3>, <i3>] to <i3>
    %70 = mux %92#0 [%55, %trueResult_34] {handshake.bb = 4 : ui32, handshake.name = "mux15"} : <i1>, [<i3>, <i3>] to <i3>
    %71 = buffer %70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer36"} : <i3>
    %72 = buffer %71, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer37"} : <i3>
    %73:3 = fork [3] %72 {handshake.bb = 4 : ui32, handshake.name = "fork12"} : <i3>
    %74 = extui %73#0 {handshake.bb = 4 : ui32, handshake.name = "extui17"} : <i3> to <i10>
    %75 = extui %73#2 {handshake.bb = 4 : ui32, handshake.name = "extui18"} : <i3> to <i64>
    %76:5 = fork [5] %75 {handshake.bb = 4 : ui32, handshake.name = "fork13"} : <i64>
    %77 = mux %92#3 [%57, %trueResult_36] {handshake.bb = 4 : ui32, handshake.name = "mux16"} : <i1>, [<i3>, <i3>] to <i3>
    %78 = mux %92#2 [%59, %trueResult_38] {handshake.bb = 4 : ui32, handshake.name = "mux17"} : <i1>, [<i3>, <i3>] to <i3>
    %79 = buffer %78, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer40"} : <i3>
    %80 = buffer %79, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer41"} : <i3>
    %81:3 = fork [3] %80 {handshake.bb = 4 : ui32, handshake.name = "fork14"} : <i3>
    %82 = extui %81#0 {handshake.bb = 4 : ui32, handshake.name = "extui19"} : <i3> to <i10>
    %83 = extui %81#2 {handshake.bb = 4 : ui32, handshake.name = "extui20"} : <i3> to <i64>
    %84:2 = fork [2] %83 {handshake.bb = 4 : ui32, handshake.name = "fork15"} : <i64>
    %85 = mux %92#5 [%38#1, %trueResult_40] {handshake.bb = 4 : ui32, handshake.name = "mux18"} : <i1>, [<i3>, <i3>] to <i3>
    %86 = mux %92#4 [%38#0, %trueResult_42] {handshake.bb = 4 : ui32, handshake.name = "mux19"} : <i1>, [<i3>, <i3>] to <i3>
    %87 = buffer %86, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer44"} : <i3>
    %88 = buffer %87, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer45"} : <i3>
    %89:3 = fork [3] %88 {handshake.bb = 4 : ui32, handshake.name = "fork16"} : <i3>
    %90 = extui %89#0 {handshake.bb = 4 : ui32, handshake.name = "extui21"} : <i3> to <i10>
    %91 = extui %89#2 {handshake.bb = 4 : ui32, handshake.name = "extui22"} : <i3> to <i64>
    %result_6, %index_7 = control_merge [%47#1, %trueResult_44]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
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
    %106 = shli %76#0, %105#1 {handshake.bb = 4 : ui32, handshake.name = "shli0"} : <i64>
    %107 = trunci %106 {handshake.bb = 4 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %108 = shli %76#1, %102#1 {handshake.bb = 4 : ui32, handshake.name = "shli1"} : <i64>
    %109 = trunci %108 {handshake.bb = 4 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %110 = addi %107, %109 {handshake.bb = 4 : ui32, handshake.name = "addi14"} : <i10>
    %111 = addi %74, %110 {handshake.bb = 4 : ui32, handshake.name = "addi15"} : <i10>
    %112 = shli %76#2, %99#1 {handshake.bb = 4 : ui32, handshake.name = "shli2"} : <i64>
    %113 = trunci %112 {handshake.bb = 4 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %114 = shli %76#3, %94 {handshake.bb = 4 : ui32, handshake.name = "shli3"} : <i64>
    %115 = trunci %114 {handshake.bb = 4 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %116 = shli %76#4, %96 {handshake.bb = 4 : ui32, handshake.name = "shli4"} : <i64>
    %117 = trunci %116 {handshake.bb = 4 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %118 = addi %115, %117 {handshake.bb = 4 : ui32, handshake.name = "addi16"} : <i10>
    %119 = addi %113, %118 {handshake.bb = 4 : ui32, handshake.name = "addi17"} : <i10>
    %120 = addi %111, %119 {handshake.bb = 4 : ui32, handshake.name = "addi18"} : <i10>
    %121 = shli %84#0, %102#0 {handshake.bb = 4 : ui32, handshake.name = "shli5"} : <i64>
    %122 = trunci %121 {handshake.bb = 4 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %123 = shli %84#1, %99#0 {handshake.bb = 4 : ui32, handshake.name = "shli6"} : <i64>
    %124 = trunci %123 {handshake.bb = 4 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %125 = addi %122, %124 {handshake.bb = 4 : ui32, handshake.name = "addi19"} : <i10>
    %126 = addi %82, %125 {handshake.bb = 4 : ui32, handshake.name = "addi20"} : <i10>
    %127 = shli %91, %105#0 {handshake.bb = 4 : ui32, handshake.name = "shli7"} : <i64>
    %128 = trunci %127 {handshake.bb = 4 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %129 = addi %90, %128 {handshake.bb = 4 : ui32, handshake.name = "addi21"} : <i10>
    %130 = addi %120, %126 {handshake.bb = 4 : ui32, handshake.name = "addi0"} : <i10>
    %131 = addi %129, %64 {handshake.bb = 4 : ui32, handshake.name = "addi1"} : <i10>
    %132 = addi %130, %131 {handshake.bb = 4 : ui32, handshake.name = "addi2"} : <i10>
    %addressResult, %dataResult = load[%132] %outputs_0#0 {handshake.bb = 4 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %133 = cmpi eq, %dataResult, %68#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi0"} : <i32>
    %134:9 = fork [9] %133 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i1>
    %135 = buffer %69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer34"} : <i3>
    %136 = buffer %135, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer35"} : <i3>
    %trueResult, %falseResult = cond_br %134#1, %136 {handshake.bb = 4 : ui32, handshake.name = "cond_br5"} : <i1>, <i3>
    %137 = buffer %77, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer38"} : <i3>
    %138 = buffer %137, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer39"} : <i3>
    %trueResult_8, %falseResult_9 = cond_br %134#3, %138 {handshake.bb = 4 : ui32, handshake.name = "cond_br6"} : <i1>, <i3>
    %139 = buffer %85, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer42"} : <i3>
    %140 = buffer %139, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer43"} : <i3>
    %trueResult_10, %falseResult_11 = cond_br %134#5, %140 {handshake.bb = 4 : ui32, handshake.name = "cond_br7"} : <i1>, <i3>
    %trueResult_12, %falseResult_13 = cond_br %134#6, %63#1 {handshake.bb = 4 : ui32, handshake.name = "cond_br8"} : <i1>, <i3>
    %141 = buffer %result_6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer46"} : <>
    %142 = buffer %141, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer47"} : <>
    %trueResult_14, %falseResult_15 = cond_br %134#8, %142 {handshake.bb = 4 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %trueResult_16, %falseResult_17 = cond_br %134#7, %68#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    sink %trueResult_16 {handshake.name = "sink0"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %134#0, %73#1 {handshake.bb = 4 : ui32, handshake.name = "cond_br11"} : <i1>, <i3>
    sink %trueResult_18 {handshake.name = "sink1"} : <i3>
    %trueResult_20, %falseResult_21 = cond_br %134#2, %81#1 {handshake.bb = 4 : ui32, handshake.name = "cond_br12"} : <i1>, <i3>
    sink %trueResult_20 {handshake.name = "sink2"} : <i3>
    %trueResult_22, %falseResult_23 = cond_br %134#4, %89#1 {handshake.bb = 4 : ui32, handshake.name = "cond_br13"} : <i1>, <i3>
    sink %trueResult_22 {handshake.name = "sink3"} : <i3>
    %143 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer48"} : <i3>
    %144 = buffer %143, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer49"} : <i3>
    %145:4 = fork [4] %144 {handshake.bb = 5 : ui32, handshake.name = "fork22"} : <i3>
    %146 = extui %145#0 {handshake.bb = 5 : ui32, handshake.name = "extui23"} : <i3> to <i10>
    %147 = extui %145#1 {handshake.bb = 5 : ui32, handshake.name = "extui24"} : <i3> to <i10>
    %148 = buffer %trueResult_8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer50"} : <i3>
    %149 = buffer %148, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer51"} : <i3>
    %150:4 = fork [4] %149 {handshake.bb = 5 : ui32, handshake.name = "fork23"} : <i3>
    %151 = extui %150#0 {handshake.bb = 5 : ui32, handshake.name = "extui25"} : <i3> to <i10>
    %152 = extui %150#1 {handshake.bb = 5 : ui32, handshake.name = "extui26"} : <i3> to <i10>
    %153 = buffer %trueResult_10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer52"} : <i3>
    %154 = buffer %153, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer53"} : <i3>
    %155:4 = fork [4] %154 {handshake.bb = 5 : ui32, handshake.name = "fork24"} : <i3>
    %156 = extui %155#0 {handshake.bb = 5 : ui32, handshake.name = "extui27"} : <i3> to <i10>
    %157 = extui %155#1 {handshake.bb = 5 : ui32, handshake.name = "extui28"} : <i3> to <i10>
    %158 = buffer %trueResult_12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer54"} : <i3>
    %159 = buffer %158, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer55"} : <i3>
    %160:2 = fork [2] %159 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <i3>
    %161 = extui %160#0 {handshake.bb = 5 : ui32, handshake.name = "extui29"} : <i3> to <i10>
    %162 = extui %160#1 {handshake.bb = 5 : ui32, handshake.name = "extui30"} : <i3> to <i10>
    %163 = source {handshake.bb = 5 : ui32, handshake.name = "source5"} : <>
    %164 = constant %163 {handshake.bb = 5 : ui32, handshake.name = "constant19", value = 5 : i64} : <>, <i64>
    %165:2 = fork [2] %164 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i64>
    %166 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %167 = constant %166 {handshake.bb = 5 : ui32, handshake.name = "constant20", value = 6 : i64} : <>, <i64>
    %168:2 = fork [2] %167 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i64>
    %169 = source {handshake.bb = 5 : ui32, handshake.name = "source7"} : <>
    %170 = constant %169 {handshake.bb = 5 : ui32, handshake.name = "constant21", value = 4 : i64} : <>, <i64>
    %171:4 = fork [4] %170 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i64>
    %172 = source {handshake.bb = 5 : ui32, handshake.name = "source8"} : <>
    %173 = constant %172 {handshake.bb = 5 : ui32, handshake.name = "constant22", value = 3 : i64} : <>, <i64>
    %174:4 = fork [4] %173 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <i64>
    %175 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %176 = constant %175 {handshake.bb = 5 : ui32, handshake.name = "constant23", value = 2 : i64} : <>, <i64>
    %177:4 = fork [4] %176 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i64>
    %178 = extui %145#3 {handshake.bb = 5 : ui32, handshake.name = "extui4"} : <i3> to <i64>
    %179:5 = fork [5] %178 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i64>
    %180 = extui %150#3 {handshake.bb = 5 : ui32, handshake.name = "extui5"} : <i3> to <i64>
    %181:2 = fork [2] %180 {handshake.bb = 5 : ui32, handshake.name = "fork32"} : <i64>
    %182 = extui %155#3 {handshake.bb = 5 : ui32, handshake.name = "extui6"} : <i3> to <i64>
    %183 = shli %179#4, %177#3 {handshake.bb = 5 : ui32, handshake.name = "shli8"} : <i64>
    %184 = trunci %183 {handshake.bb = 5 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %185 = shli %179#3, %174#3 {handshake.bb = 5 : ui32, handshake.name = "shli9"} : <i64>
    %186 = trunci %185 {handshake.bb = 5 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %187 = addi %184, %186 {handshake.bb = 5 : ui32, handshake.name = "addi22"} : <i10>
    %188 = addi %146, %187 {handshake.bb = 5 : ui32, handshake.name = "addi23"} : <i10>
    %189 = shli %179#2, %171#3 {handshake.bb = 5 : ui32, handshake.name = "shli10"} : <i64>
    %190 = trunci %189 {handshake.bb = 5 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %191 = shli %179#1, %165#1 {handshake.bb = 5 : ui32, handshake.name = "shli11"} : <i64>
    %192 = trunci %191 {handshake.bb = 5 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %193 = shli %179#0, %168#1 {handshake.bb = 5 : ui32, handshake.name = "shli12"} : <i64>
    %194 = trunci %193 {handshake.bb = 5 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %195 = addi %192, %194 {handshake.bb = 5 : ui32, handshake.name = "addi24"} : <i10>
    %196 = addi %190, %195 {handshake.bb = 5 : ui32, handshake.name = "addi25"} : <i10>
    %197 = addi %188, %196 {handshake.bb = 5 : ui32, handshake.name = "addi26"} : <i10>
    %198 = shli %181#1, %174#2 {handshake.bb = 5 : ui32, handshake.name = "shli13"} : <i64>
    %199 = trunci %198 {handshake.bb = 5 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %200 = shli %181#0, %171#2 {handshake.bb = 5 : ui32, handshake.name = "shli14"} : <i64>
    %201 = trunci %200 {handshake.bb = 5 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %202 = addi %199, %201 {handshake.bb = 5 : ui32, handshake.name = "addi27"} : <i10>
    %203 = addi %151, %202 {handshake.bb = 5 : ui32, handshake.name = "addi28"} : <i10>
    %204 = shli %182, %177#2 {handshake.bb = 5 : ui32, handshake.name = "shli15"} : <i64>
    %205 = trunci %204 {handshake.bb = 5 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %206 = addi %156, %205 {handshake.bb = 5 : ui32, handshake.name = "addi29"} : <i10>
    %207 = addi %197, %203 {handshake.bb = 5 : ui32, handshake.name = "addi3"} : <i10>
    %208 = addi %206, %161 {handshake.bb = 5 : ui32, handshake.name = "addi4"} : <i10>
    %209 = addi %207, %208 {handshake.bb = 5 : ui32, handshake.name = "addi5"} : <i10>
    %addressResult_24, %dataResult_25 = load[%209] %outputs {handshake.bb = 5 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i10>, <i32>, <i10>, <i32>
    %210 = extui %145#2 {handshake.bb = 5 : ui32, handshake.name = "extui8"} : <i3> to <i64>
    %211:5 = fork [5] %210 {handshake.bb = 5 : ui32, handshake.name = "fork33"} : <i64>
    %212 = extui %150#2 {handshake.bb = 5 : ui32, handshake.name = "extui9"} : <i3> to <i64>
    %213:2 = fork [2] %212 {handshake.bb = 5 : ui32, handshake.name = "fork34"} : <i64>
    %214 = extui %155#2 {handshake.bb = 5 : ui32, handshake.name = "extui10"} : <i3> to <i64>
    %215 = shli %211#4, %177#1 {handshake.bb = 5 : ui32, handshake.name = "shli16"} : <i64>
    %216 = trunci %215 {handshake.bb = 5 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %217 = shli %211#3, %174#1 {handshake.bb = 5 : ui32, handshake.name = "shli17"} : <i64>
    %218 = trunci %217 {handshake.bb = 5 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %219 = addi %216, %218 {handshake.bb = 5 : ui32, handshake.name = "addi30"} : <i10>
    %220 = addi %147, %219 {handshake.bb = 5 : ui32, handshake.name = "addi31"} : <i10>
    %221 = shli %211#2, %171#1 {handshake.bb = 5 : ui32, handshake.name = "shli18"} : <i64>
    %222 = trunci %221 {handshake.bb = 5 : ui32, handshake.name = "trunci18"} : <i64> to <i10>
    %223 = shli %211#1, %165#0 {handshake.bb = 5 : ui32, handshake.name = "shli19"} : <i64>
    %224 = trunci %223 {handshake.bb = 5 : ui32, handshake.name = "trunci19"} : <i64> to <i10>
    %225 = shli %211#0, %168#0 {handshake.bb = 5 : ui32, handshake.name = "shli20"} : <i64>
    %226 = trunci %225 {handshake.bb = 5 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %227 = addi %224, %226 {handshake.bb = 5 : ui32, handshake.name = "addi32"} : <i10>
    %228 = addi %222, %227 {handshake.bb = 5 : ui32, handshake.name = "addi33"} : <i10>
    %229 = addi %220, %228 {handshake.bb = 5 : ui32, handshake.name = "addi34"} : <i10>
    %230 = shli %213#1, %174#0 {handshake.bb = 5 : ui32, handshake.name = "shli21"} : <i64>
    %231 = trunci %230 {handshake.bb = 5 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %232 = shli %213#0, %171#0 {handshake.bb = 5 : ui32, handshake.name = "shli22"} : <i64>
    %233 = trunci %232 {handshake.bb = 5 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %234 = addi %231, %233 {handshake.bb = 5 : ui32, handshake.name = "addi35"} : <i10>
    %235 = addi %152, %234 {handshake.bb = 5 : ui32, handshake.name = "addi36"} : <i10>
    %236 = shli %214, %177#0 {handshake.bb = 5 : ui32, handshake.name = "shli23"} : <i64>
    %237 = trunci %236 {handshake.bb = 5 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %238 = addi %157, %237 {handshake.bb = 5 : ui32, handshake.name = "addi37"} : <i10>
    %239 = addi %229, %235 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i10>
    %240 = addi %238, %162 {handshake.bb = 5 : ui32, handshake.name = "addi7"} : <i10>
    %241 = addi %239, %240 {handshake.bb = 5 : ui32, handshake.name = "addi8"} : <i10>
    %addressResult_26, %dataResult_27 = load[%241] %outputs_0#1 {handshake.bb = 5 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %242 = addi %dataResult_25, %dataResult_27 {handshake.bb = 5 : ui32, handshake.name = "addi9"} : <i32>
    %243 = buffer %trueResult_14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer56"} : <>
    %244 = buffer %243, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer57"} : <>
    %245 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer72"} : <i3>
    %246 = buffer %245, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer73"} : <i3>
    %247 = extui %246 {handshake.bb = 6 : ui32, handshake.name = "extui31"} : <i3> to <i4>
    %248 = constant %250 {handshake.bb = 6 : ui32, handshake.name = "constant5", value = 1 : i4} : <>, <i4>
    %249 = source {handshake.bb = 6 : ui32, handshake.name = "source10"} : <>
    %250 = source {handshake.bb = 6 : ui32, handshake.name = "source11"} : <>
    %251 = addi %247, %248 {handshake.bb = 6 : ui32, handshake.name = "addi10"} : <i4>
    %252:2 = fork [2] %251 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i4>
    %253 = trunci %252#0 {handshake.bb = 6 : ui32, handshake.name = "trunci24"} : <i4> to <i3>
    %254 = constant %249 {handshake.bb = 6 : ui32, handshake.name = "constant6", value = 5 : i4} : <>, <i4>
    %255 = cmpi ult, %252#1, %254 {handshake.bb = 6 : ui32, handshake.name = "cmpi1"} : <i4>
    %256:9 = fork [9] %255 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %256#0, %253 {handshake.bb = 6 : ui32, handshake.name = "cond_br14"} : <i1>, <i3>
    sink %falseResult_29 {handshake.name = "sink6"} : <i3>
    %257 = buffer %falseResult_17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer58"} : <i32>
    %258 = buffer %257, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer59"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %256#7, %258 {handshake.bb = 6 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %259 = buffer %falseResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer60"} : <i3>
    %260 = buffer %259, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer61"} : <i3>
    %trueResult_32, %falseResult_33 = cond_br %256#2, %260 {handshake.bb = 6 : ui32, handshake.name = "cond_br16"} : <i1>, <i3>
    %261 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer62"} : <i3>
    %262 = buffer %261, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer63"} : <i3>
    %trueResult_34, %falseResult_35 = cond_br %256#1, %262 {handshake.bb = 6 : ui32, handshake.name = "cond_br17"} : <i1>, <i3>
    %263 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer64"} : <i3>
    %264 = buffer %263, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer65"} : <i3>
    %trueResult_36, %falseResult_37 = cond_br %256#4, %264 {handshake.bb = 6 : ui32, handshake.name = "cond_br18"} : <i1>, <i3>
    %265 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer66"} : <i3>
    %266 = buffer %265, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer67"} : <i3>
    %trueResult_38, %falseResult_39 = cond_br %256#3, %266 {handshake.bb = 6 : ui32, handshake.name = "cond_br19"} : <i1>, <i3>
    %267 = buffer %falseResult_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer68"} : <i3>
    %268 = buffer %267, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer69"} : <i3>
    %trueResult_40, %falseResult_41 = cond_br %256#6, %268 {handshake.bb = 6 : ui32, handshake.name = "cond_br20"} : <i1>, <i3>
    %269 = buffer %falseResult_23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer70"} : <i3>
    %270 = buffer %269, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer71"} : <i3>
    %trueResult_42, %falseResult_43 = cond_br %256#5, %270 {handshake.bb = 6 : ui32, handshake.name = "cond_br21"} : <i1>, <i3>
    sink %falseResult_43 {handshake.name = "sink7"} : <i3>
    %271 = buffer %falseResult_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer74"} : <>
    %272 = buffer %271, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer75"} : <>
    %trueResult_44, %falseResult_45 = cond_br %256#8, %272 {handshake.bb = 6 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %273 = buffer %falseResult_41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer86"} : <i3>
    %274 = buffer %273, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer87"} : <i3>
    %275 = extui %274 {handshake.bb = 7 : ui32, handshake.name = "extui32"} : <i3> to <i4>
    %276 = constant %278 {handshake.bb = 7 : ui32, handshake.name = "constant7", value = 1 : i4} : <>, <i4>
    %277 = source {handshake.bb = 7 : ui32, handshake.name = "source12"} : <>
    %278 = source {handshake.bb = 7 : ui32, handshake.name = "source13"} : <>
    %279 = addi %275, %276 {handshake.bb = 7 : ui32, handshake.name = "addi11"} : <i4>
    %280:2 = fork [2] %279 {handshake.bb = 7 : ui32, handshake.name = "fork37"} : <i4>
    %281 = trunci %280#0 {handshake.bb = 7 : ui32, handshake.name = "trunci25"} : <i4> to <i3>
    %282 = constant %277 {handshake.bb = 7 : ui32, handshake.name = "constant8", value = 5 : i4} : <>, <i4>
    %283 = cmpi ult, %280#1, %282 {handshake.bb = 7 : ui32, handshake.name = "cmpi2"} : <i4>
    %284:7 = fork [7] %283 {handshake.bb = 7 : ui32, handshake.name = "fork38"} : <i1>
    %trueResult_46, %falseResult_47 = cond_br %284#0, %281 {handshake.bb = 7 : ui32, handshake.name = "cond_br23"} : <i1>, <i3>
    sink %falseResult_47 {handshake.name = "sink9"} : <i3>
    %285 = buffer %falseResult_31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer76"} : <i32>
    %286 = buffer %285, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer77"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %284#5, %286 {handshake.bb = 7 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    %287 = buffer %falseResult_33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer78"} : <i3>
    %288 = buffer %287, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer79"} : <i3>
    %trueResult_50, %falseResult_51 = cond_br %284#2, %288 {handshake.bb = 7 : ui32, handshake.name = "cond_br25"} : <i1>, <i3>
    %289 = buffer %falseResult_35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer80"} : <i3>
    %290 = buffer %289, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer81"} : <i3>
    %trueResult_52, %falseResult_53 = cond_br %284#1, %290 {handshake.bb = 7 : ui32, handshake.name = "cond_br26"} : <i1>, <i3>
    %291 = buffer %falseResult_37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer82"} : <i3>
    %292 = buffer %291, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer83"} : <i3>
    %trueResult_54, %falseResult_55 = cond_br %284#4, %292 {handshake.bb = 7 : ui32, handshake.name = "cond_br27"} : <i1>, <i3>
    %293 = buffer %falseResult_39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer84"} : <i3>
    %294 = buffer %293, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer85"} : <i3>
    %trueResult_56, %falseResult_57 = cond_br %284#3, %294 {handshake.bb = 7 : ui32, handshake.name = "cond_br28"} : <i1>, <i3>
    sink %falseResult_57 {handshake.name = "sink10"} : <i3>
    %295 = buffer %falseResult_45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer88"} : <>
    %296 = buffer %295, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer89"} : <>
    %trueResult_58, %falseResult_59 = cond_br %284#6, %296 {handshake.bb = 7 : ui32, handshake.name = "cond_br29"} : <i1>, <>
    %297 = buffer %falseResult_55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer96"} : <i3>
    %298 = buffer %297, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer97"} : <i3>
    %299 = extui %298 {handshake.bb = 8 : ui32, handshake.name = "extui33"} : <i3> to <i4>
    %300 = constant %302 {handshake.bb = 8 : ui32, handshake.name = "constant9", value = 1 : i4} : <>, <i4>
    %301 = source {handshake.bb = 8 : ui32, handshake.name = "source14"} : <>
    %302 = source {handshake.bb = 8 : ui32, handshake.name = "source15"} : <>
    %303 = addi %299, %300 {handshake.bb = 8 : ui32, handshake.name = "addi12"} : <i4>
    %304:2 = fork [2] %303 {handshake.bb = 8 : ui32, handshake.name = "fork39"} : <i4>
    %305 = trunci %304#0 {handshake.bb = 8 : ui32, handshake.name = "trunci26"} : <i4> to <i3>
    %306 = constant %301 {handshake.bb = 8 : ui32, handshake.name = "constant10", value = 5 : i4} : <>, <i4>
    %307 = cmpi ult, %304#1, %306 {handshake.bb = 8 : ui32, handshake.name = "cmpi3"} : <i4>
    %308:5 = fork [5] %307 {handshake.bb = 8 : ui32, handshake.name = "fork40"} : <i1>
    %trueResult_60, %falseResult_61 = cond_br %308#0, %305 {handshake.bb = 8 : ui32, handshake.name = "cond_br30"} : <i1>, <i3>
    sink %falseResult_61 {handshake.name = "sink12"} : <i3>
    %309 = buffer %falseResult_49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer90"} : <i32>
    %310 = buffer %309, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer91"} : <i32>
    %trueResult_62, %falseResult_63 = cond_br %308#3, %310 {handshake.bb = 8 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    %311 = buffer %falseResult_51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer92"} : <i3>
    %312 = buffer %311, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer93"} : <i3>
    %trueResult_64, %falseResult_65 = cond_br %308#2, %312 {handshake.bb = 8 : ui32, handshake.name = "cond_br32"} : <i1>, <i3>
    %313 = buffer %falseResult_53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer94"} : <i3>
    %314 = buffer %313, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer95"} : <i3>
    %trueResult_66, %falseResult_67 = cond_br %308#1, %314 {handshake.bb = 8 : ui32, handshake.name = "cond_br33"} : <i1>, <i3>
    sink %falseResult_67 {handshake.name = "sink13"} : <i3>
    %315 = buffer %falseResult_59, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer98"} : <>
    %316 = buffer %315, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer99"} : <>
    %trueResult_68, %falseResult_69 = cond_br %308#4, %316 {handshake.bb = 8 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %317 = buffer %falseResult_65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer102"} : <i3>
    %318 = buffer %317, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer103"} : <i3>
    %319 = extui %318 {handshake.bb = 9 : ui32, handshake.name = "extui34"} : <i3> to <i4>
    %320 = constant %325 {handshake.bb = 9 : ui32, handshake.name = "constant33", value = 1 : i4} : <>, <i4>
    %321 = buffer %falseResult_69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer104"} : <>
    %322 = buffer %321, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer105"} : <>
    %323:2 = fork [2] %322 {handshake.bb = 9 : ui32, handshake.name = "fork41"} : <>
    %324 = source {handshake.bb = 9 : ui32, handshake.name = "source16"} : <>
    %325 = source {handshake.bb = 9 : ui32, handshake.name = "source17"} : <>
    %326 = addi %319, %320 {handshake.bb = 9 : ui32, handshake.name = "addi13"} : <i4>
    %327:2 = fork [2] %326 {handshake.bb = 9 : ui32, handshake.name = "fork42"} : <i4>
    %328 = trunci %327#0 {handshake.bb = 9 : ui32, handshake.name = "trunci27"} : <i4> to <i3>
    %329 = constant %324 {handshake.bb = 9 : ui32, handshake.name = "constant34", value = 5 : i4} : <>, <i4>
    %330 = cmpi ult, %327#1, %329 {handshake.bb = 9 : ui32, handshake.name = "cmpi4"} : <i4>
    %331:4 = fork [4] %330 {handshake.bb = 9 : ui32, handshake.name = "fork43"} : <i1>
    %trueResult_70, %falseResult_71 = cond_br %331#0, %328 {handshake.bb = 9 : ui32, handshake.name = "cond_br35"} : <i1>, <i3>
    sink %falseResult_71 {handshake.name = "sink15"} : <i3>
    %332 = buffer %falseResult_63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer100"} : <i32>
    %333 = buffer %332, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer101"} : <i32>
    %trueResult_72, %falseResult_73 = cond_br %331#1, %333 {handshake.bb = 9 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    sink %falseResult_73 {handshake.name = "sink16"} : <i32>
    %trueResult_74, %falseResult_75 = cond_br %331#2, %323#1 {handshake.bb = 9 : ui32, handshake.name = "cond_br37"} : <i1>, <>
    %334 = constant %323#0 {handshake.bb = 9 : ui32, handshake.name = "constant35", value = true} : <>, <i1>
    %trueResult_76, %falseResult_77 = cond_br %331#3, %334 {handshake.bb = 9 : ui32, handshake.name = "cond_br38"} : <i1>, <i1>
    sink %trueResult_76 {handshake.name = "sink17"} : <i1>
    %335 = extsi %falseResult_77 {handshake.bb = 9 : ui32, handshake.name = "extsi0"} : <i1> to <i32>
    %336 = mux %index_79 [%242, %335] {handshake.bb = 10 : ui32, handshake.name = "mux20"} : <i1>, [<i32>, <i32>] to <i32>
    %result_78, %index_79 = control_merge [%244, %falseResult_75]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %337 = buffer %result_78, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer108"} : <>
    %338 = buffer %337, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer109"} : <>
    %339:2 = fork [2] %338 {handshake.bb = 10 : ui32, handshake.name = "fork44"} : <>
    %340 = buffer %336, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer106"} : <i32>
    %341 = buffer %340, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer107"} : <i32>
    end {handshake.bb = 10 : ui32, handshake.name = "end0"} %341, %memEnd_1, %memEnd, %0#1 : <i32>, <>, <>, <>
  }
}

