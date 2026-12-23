module {
  handshake.func @ns_search(%arg0: !handshake.channel<i32>, %arg1: memref<625xi32>, %arg2: memref<625xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["x", "keys", "answer", "keys_start", "answer_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 2.500000e-01 : f64, "1" = 2.000000e-01 : f64, "2" = 0.16666666999999999 : f64, "3" = 0.14285713999999999 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [6 : ui32, 4 : ui32], "1" = [4 : ui32, 6 : ui32, 7 : ui32, 3 : ui32], "2" = [3 : ui32, 4 : ui32, 6 : ui32, 7 : ui32, 8 : ui32, 2 : ui32], "3" = [2 : ui32, 3 : ui32, 4 : ui32, 6 : ui32, 7 : ui32, 8 : ui32, 9 : ui32, 1 : ui32]}>, resNames = ["out0", "keys_end", "answer_end", "end"]} {
    %0:3 = fork [3] %arg5 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs, %memEnd = mem_controller[%arg2 : memref<625xi32>] %arg4 (%addressResult_24) %291#1 {connectedBlocks = [5 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller2"} :    (!handshake.channel<i10>) -> !handshake.channel<i32>
    %outputs_0:2, %memEnd_1 = mem_controller[%arg1 : memref<625xi32>] %arg3 (%addressResult, %addressResult_26) %291#0 {connectedBlocks = [4 : i32, 5 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i10>, !handshake.channel<i10>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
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
    %12 = mux %18#2 [%10, %trueResult_60] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i3>
    %14:2 = fork [2] %13 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i3>
    %15 = mux %18#3 [%11, %trueResult_62] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %16 = mux %18#1 [%5#1, %trueResult_64] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i3>, <i3>] to <i3>
    %17 = mux %18#0 [%5#0, %trueResult_66] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i3>, <i3>] to <i3>
    %result_2, %index_3 = control_merge [%8#1, %trueResult_68]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %18:4 = fork [4] %index_3 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i1>
    %19:2 = fork [2] %result_2 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <>
    %20 = constant %19#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %21 = extui %20 {handshake.bb = 3 : ui32, handshake.name = "extui14"} : <i1> to <i3>
    %22 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i32>
    %23 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i3>
    %24 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i3>
    %25 = mux %33#4 [%21, %trueResult_46] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i3>, <i3>] to <i3>
    %26 = buffer %25, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i3>
    %27:2 = fork [2] %26 {handshake.bb = 3 : ui32, handshake.name = "fork7"} : <i3>
    %28 = mux %33#5 [%22, %trueResult_48] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %29 = mux %33#1 [%23, %trueResult_50] {handshake.bb = 3 : ui32, handshake.name = "mux8"} : <i1>, [<i3>, <i3>] to <i3>
    %30 = mux %33#0 [%24, %trueResult_52] {handshake.bb = 3 : ui32, handshake.name = "mux9"} : <i1>, [<i3>, <i3>] to <i3>
    %31 = mux %33#3 [%14#1, %trueResult_54] {handshake.bb = 3 : ui32, handshake.name = "mux10"} : <i1>, [<i3>, <i3>] to <i3>
    %32 = mux %33#2 [%14#0, %trueResult_56] {handshake.bb = 3 : ui32, handshake.name = "mux11"} : <i1>, [<i3>, <i3>] to <i3>
    %result_4, %index_5 = control_merge [%19#1, %trueResult_58]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %33:6 = fork [6] %index_5 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i1>
    %34:2 = fork [2] %result_4 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <>
    %35 = constant %34#0 {handshake.bb = 3 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %36 = extui %35 {handshake.bb = 4 : ui32, handshake.name = "extui15"} : <i1> to <i3>
    %37 = buffer %28, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %38 = buffer %29, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i3>
    %39 = buffer %30, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i3>
    %40 = buffer %31, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i3>
    %41 = buffer %32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i3>
    %42 = mux %73#6 [%36, %trueResult_28] {handshake.bb = 4 : ui32, handshake.name = "mux12"} : <i1>, [<i3>, <i3>] to <i3>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer12"} : <i3>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer13"} : <i3>
    %45:2 = fork [2] %44 {handshake.bb = 4 : ui32, handshake.name = "fork10"} : <i3>
    %46 = extui %45#0 {handshake.bb = 4 : ui32, handshake.name = "extui16"} : <i3> to <i10>
    %47 = mux %73#7 [%37, %trueResult_30] {handshake.bb = 4 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer15"} : <i32>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer16"} : <i32>
    %50:2 = fork [2] %49 {handshake.bb = 4 : ui32, handshake.name = "fork11"} : <i32>
    %51 = mux %73#1 [%38, %trueResult_32] {handshake.bb = 4 : ui32, handshake.name = "mux14"} : <i1>, [<i3>, <i3>] to <i3>
    %52 = mux %73#0 [%39, %trueResult_34] {handshake.bb = 4 : ui32, handshake.name = "mux15"} : <i1>, [<i3>, <i3>] to <i3>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer20"} : <i3>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer21"} : <i3>
    %55:3 = fork [3] %54 {handshake.bb = 4 : ui32, handshake.name = "fork12"} : <i3>
    %56 = extui %55#0 {handshake.bb = 4 : ui32, handshake.name = "extui17"} : <i3> to <i10>
    %57 = extui %55#2 {handshake.bb = 4 : ui32, handshake.name = "extui18"} : <i3> to <i64>
    %58:5 = fork [5] %57 {handshake.bb = 4 : ui32, handshake.name = "fork13"} : <i64>
    %59 = mux %73#3 [%40, %trueResult_36] {handshake.bb = 4 : ui32, handshake.name = "mux16"} : <i1>, [<i3>, <i3>] to <i3>
    %60 = mux %73#2 [%41, %trueResult_38] {handshake.bb = 4 : ui32, handshake.name = "mux17"} : <i1>, [<i3>, <i3>] to <i3>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer25"} : <i3>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer26"} : <i3>
    %63:3 = fork [3] %62 {handshake.bb = 4 : ui32, handshake.name = "fork14"} : <i3>
    %64 = extui %63#0 {handshake.bb = 4 : ui32, handshake.name = "extui19"} : <i3> to <i10>
    %65 = extui %63#2 {handshake.bb = 4 : ui32, handshake.name = "extui20"} : <i3> to <i64>
    %66:2 = fork [2] %65 {handshake.bb = 4 : ui32, handshake.name = "fork15"} : <i64>
    %67 = mux %73#5 [%27#1, %trueResult_40] {handshake.bb = 4 : ui32, handshake.name = "mux18"} : <i1>, [<i3>, <i3>] to <i3>
    %68 = mux %73#4 [%27#0, %trueResult_42] {handshake.bb = 4 : ui32, handshake.name = "mux19"} : <i1>, [<i3>, <i3>] to <i3>
    %69 = buffer %68, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer30"} : <i3>
    %70:3 = fork [3] %69 {handshake.bb = 4 : ui32, handshake.name = "fork16"} : <i3>
    %71 = extui %70#0 {handshake.bb = 4 : ui32, handshake.name = "extui21"} : <i3> to <i10>
    %72 = extui %70#2 {handshake.bb = 4 : ui32, handshake.name = "extui22"} : <i3> to <i64>
    %result_6, %index_7 = control_merge [%34#1, %trueResult_44]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %73:8 = fork [8] %index_7 {handshake.bb = 4 : ui32, handshake.name = "fork17"} : <i1>
    %74 = source {handshake.bb = 4 : ui32, handshake.name = "source0"} : <>
    %75 = constant %74 {handshake.bb = 4 : ui32, handshake.name = "constant14", value = 5 : i64} : <>, <i64>
    %76 = source {handshake.bb = 4 : ui32, handshake.name = "source1"} : <>
    %77 = constant %76 {handshake.bb = 4 : ui32, handshake.name = "constant15", value = 6 : i64} : <>, <i64>
    %78 = source {handshake.bb = 4 : ui32, handshake.name = "source2"} : <>
    %79 = constant %78 {handshake.bb = 4 : ui32, handshake.name = "constant16", value = 4 : i64} : <>, <i64>
    %80:2 = fork [2] %79 {handshake.bb = 4 : ui32, handshake.name = "fork18"} : <i64>
    %81 = source {handshake.bb = 4 : ui32, handshake.name = "source3"} : <>
    %82 = constant %81 {handshake.bb = 4 : ui32, handshake.name = "constant17", value = 3 : i64} : <>, <i64>
    %83:2 = fork [2] %82 {handshake.bb = 4 : ui32, handshake.name = "fork19"} : <i64>
    %84 = source {handshake.bb = 4 : ui32, handshake.name = "source4"} : <>
    %85 = constant %84 {handshake.bb = 4 : ui32, handshake.name = "constant18", value = 2 : i64} : <>, <i64>
    %86:2 = fork [2] %85 {handshake.bb = 4 : ui32, handshake.name = "fork20"} : <i64>
    %87 = buffer %86#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer37"} : <i64>
    %88 = shli %58#0, %87 {handshake.bb = 4 : ui32, handshake.name = "shli0"} : <i64>
    %89 = trunci %88 {handshake.bb = 4 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %90 = buffer %83#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer36"} : <i64>
    %91 = shli %58#1, %90 {handshake.bb = 4 : ui32, handshake.name = "shli1"} : <i64>
    %92 = trunci %91 {handshake.bb = 4 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %93 = addi %89, %92 {handshake.bb = 4 : ui32, handshake.name = "addi14"} : <i10>
    %94 = addi %56, %93 {handshake.bb = 4 : ui32, handshake.name = "addi15"} : <i10>
    %95 = buffer %80#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer35"} : <i64>
    %96 = shli %58#2, %95 {handshake.bb = 4 : ui32, handshake.name = "shli2"} : <i64>
    %97 = trunci %96 {handshake.bb = 4 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %98 = shli %58#3, %75 {handshake.bb = 4 : ui32, handshake.name = "shli3"} : <i64>
    %99 = trunci %98 {handshake.bb = 4 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %100 = shli %58#4, %77 {handshake.bb = 4 : ui32, handshake.name = "shli4"} : <i64>
    %101 = trunci %100 {handshake.bb = 4 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %102 = addi %99, %101 {handshake.bb = 4 : ui32, handshake.name = "addi16"} : <i10>
    %103 = addi %97, %102 {handshake.bb = 4 : ui32, handshake.name = "addi17"} : <i10>
    %104 = buffer %94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer38"} : <i10>
    %105 = buffer %103, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer39"} : <i10>
    %106 = addi %104, %105 {handshake.bb = 4 : ui32, handshake.name = "addi18"} : <i10>
    %107 = shli %66#0, %83#0 {handshake.bb = 4 : ui32, handshake.name = "shli5"} : <i64>
    %108 = trunci %107 {handshake.bb = 4 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %109 = shli %66#1, %80#0 {handshake.bb = 4 : ui32, handshake.name = "shli6"} : <i64>
    %110 = trunci %109 {handshake.bb = 4 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %111 = addi %108, %110 {handshake.bb = 4 : ui32, handshake.name = "addi19"} : <i10>
    %112 = addi %64, %111 {handshake.bb = 4 : ui32, handshake.name = "addi20"} : <i10>
    %113 = shli %72, %86#0 {handshake.bb = 4 : ui32, handshake.name = "shli7"} : <i64>
    %114 = buffer %113, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer41"} : <i64>
    %115 = trunci %114 {handshake.bb = 4 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %116 = buffer %71, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer33"} : <i10>
    %117 = addi %116, %115 {handshake.bb = 4 : ui32, handshake.name = "addi21"} : <i10>
    %118 = buffer %112, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer40"} : <i10>
    %119 = addi %106, %118 {handshake.bb = 4 : ui32, handshake.name = "addi0"} : <i10>
    %120 = addi %117, %46 {handshake.bb = 4 : ui32, handshake.name = "addi1"} : <i10>
    %121 = addi %119, %120 {handshake.bb = 4 : ui32, handshake.name = "addi2"} : <i10>
    %addressResult, %dataResult = load[%121] %outputs_0#0 {handshake.bb = 4 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %122 = cmpi eq, %dataResult, %50#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi0"} : <i32>
    %123 = buffer %122, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer42"} : <i1>
    %124:9 = fork [9] %123 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i1>
    %125 = buffer %51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer18"} : <i3>
    %126 = buffer %125, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer19"} : <i3>
    %trueResult, %falseResult = cond_br %124#1, %126 {handshake.bb = 4 : ui32, handshake.name = "cond_br5"} : <i1>, <i3>
    %127 = buffer %59, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer23"} : <i3>
    %128 = buffer %127, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer24"} : <i3>
    %trueResult_8, %falseResult_9 = cond_br %124#3, %128 {handshake.bb = 4 : ui32, handshake.name = "cond_br6"} : <i1>, <i3>
    %129 = buffer %67, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer28"} : <i3>
    %130 = buffer %129, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer29"} : <i3>
    %trueResult_10, %falseResult_11 = cond_br %124#5, %130 {handshake.bb = 4 : ui32, handshake.name = "cond_br7"} : <i1>, <i3>
    %131 = buffer %45#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer14"} : <i3>
    %trueResult_12, %falseResult_13 = cond_br %124#6, %131 {handshake.bb = 4 : ui32, handshake.name = "cond_br8"} : <i1>, <i3>
    %132 = buffer %result_6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer34"} : <>
    %trueResult_14, %falseResult_15 = cond_br %124#8, %132 {handshake.bb = 4 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %133 = buffer %50#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer17"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %124#7, %133 {handshake.bb = 4 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    sink %trueResult_16 {handshake.name = "sink0"} : <i32>
    %134 = buffer %55#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer22"} : <i3>
    %trueResult_18, %falseResult_19 = cond_br %124#0, %134 {handshake.bb = 4 : ui32, handshake.name = "cond_br11"} : <i1>, <i3>
    sink %trueResult_18 {handshake.name = "sink1"} : <i3>
    %135 = buffer %63#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer27"} : <i3>
    %trueResult_20, %falseResult_21 = cond_br %124#2, %135 {handshake.bb = 4 : ui32, handshake.name = "cond_br12"} : <i1>, <i3>
    sink %trueResult_20 {handshake.name = "sink2"} : <i3>
    %136 = buffer %70#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer31"} : <i3>
    %137 = buffer %136, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer32"} : <i3>
    %trueResult_22, %falseResult_23 = cond_br %124#4, %137 {handshake.bb = 4 : ui32, handshake.name = "cond_br13"} : <i1>, <i3>
    sink %trueResult_22 {handshake.name = "sink3"} : <i3>
    %138:4 = fork [4] %trueResult {handshake.bb = 5 : ui32, handshake.name = "fork22"} : <i3>
    %139 = extui %138#0 {handshake.bb = 5 : ui32, handshake.name = "extui23"} : <i3> to <i10>
    %140 = extui %138#1 {handshake.bb = 5 : ui32, handshake.name = "extui24"} : <i3> to <i10>
    %141:4 = fork [4] %trueResult_8 {handshake.bb = 5 : ui32, handshake.name = "fork23"} : <i3>
    %142 = extui %141#0 {handshake.bb = 5 : ui32, handshake.name = "extui25"} : <i3> to <i10>
    %143 = extui %141#1 {handshake.bb = 5 : ui32, handshake.name = "extui26"} : <i3> to <i10>
    %144:4 = fork [4] %trueResult_10 {handshake.bb = 5 : ui32, handshake.name = "fork24"} : <i3>
    %145 = extui %144#0 {handshake.bb = 5 : ui32, handshake.name = "extui27"} : <i3> to <i10>
    %146 = extui %144#1 {handshake.bb = 5 : ui32, handshake.name = "extui28"} : <i3> to <i10>
    %147:2 = fork [2] %trueResult_12 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <i3>
    %148 = extui %147#0 {handshake.bb = 5 : ui32, handshake.name = "extui29"} : <i3> to <i10>
    %149 = extui %147#1 {handshake.bb = 5 : ui32, handshake.name = "extui30"} : <i3> to <i10>
    %150 = source {handshake.bb = 5 : ui32, handshake.name = "source5"} : <>
    %151 = constant %150 {handshake.bb = 5 : ui32, handshake.name = "constant19", value = 5 : i64} : <>, <i64>
    %152:2 = fork [2] %151 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i64>
    %153 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %154 = constant %153 {handshake.bb = 5 : ui32, handshake.name = "constant20", value = 6 : i64} : <>, <i64>
    %155:2 = fork [2] %154 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i64>
    %156 = source {handshake.bb = 5 : ui32, handshake.name = "source7"} : <>
    %157 = constant %156 {handshake.bb = 5 : ui32, handshake.name = "constant21", value = 4 : i64} : <>, <i64>
    %158:4 = fork [4] %157 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i64>
    %159 = source {handshake.bb = 5 : ui32, handshake.name = "source8"} : <>
    %160 = constant %159 {handshake.bb = 5 : ui32, handshake.name = "constant22", value = 3 : i64} : <>, <i64>
    %161:4 = fork [4] %160 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <i64>
    %162 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %163 = constant %162 {handshake.bb = 5 : ui32, handshake.name = "constant23", value = 2 : i64} : <>, <i64>
    %164:4 = fork [4] %163 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i64>
    %165 = extui %138#3 {handshake.bb = 5 : ui32, handshake.name = "extui4"} : <i3> to <i64>
    %166:5 = fork [5] %165 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i64>
    %167 = extui %141#3 {handshake.bb = 5 : ui32, handshake.name = "extui5"} : <i3> to <i64>
    %168:2 = fork [2] %167 {handshake.bb = 5 : ui32, handshake.name = "fork32"} : <i64>
    %169 = extui %144#3 {handshake.bb = 5 : ui32, handshake.name = "extui6"} : <i3> to <i64>
    %170 = shli %166#4, %164#3 {handshake.bb = 5 : ui32, handshake.name = "shli8"} : <i64>
    %171 = trunci %170 {handshake.bb = 5 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %172 = shli %166#3, %161#3 {handshake.bb = 5 : ui32, handshake.name = "shli9"} : <i64>
    %173 = trunci %172 {handshake.bb = 5 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %174 = addi %171, %173 {handshake.bb = 5 : ui32, handshake.name = "addi22"} : <i10>
    %175 = addi %139, %174 {handshake.bb = 5 : ui32, handshake.name = "addi23"} : <i10>
    %176 = shli %166#2, %158#3 {handshake.bb = 5 : ui32, handshake.name = "shli10"} : <i64>
    %177 = trunci %176 {handshake.bb = 5 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %178 = shli %166#1, %152#1 {handshake.bb = 5 : ui32, handshake.name = "shli11"} : <i64>
    %179 = trunci %178 {handshake.bb = 5 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %180 = shli %166#0, %155#1 {handshake.bb = 5 : ui32, handshake.name = "shli12"} : <i64>
    %181 = trunci %180 {handshake.bb = 5 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %182 = addi %179, %181 {handshake.bb = 5 : ui32, handshake.name = "addi24"} : <i10>
    %183 = addi %177, %182 {handshake.bb = 5 : ui32, handshake.name = "addi25"} : <i10>
    %184 = addi %175, %183 {handshake.bb = 5 : ui32, handshake.name = "addi26"} : <i10>
    %185 = shli %168#1, %161#2 {handshake.bb = 5 : ui32, handshake.name = "shli13"} : <i64>
    %186 = trunci %185 {handshake.bb = 5 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %187 = shli %168#0, %158#2 {handshake.bb = 5 : ui32, handshake.name = "shli14"} : <i64>
    %188 = trunci %187 {handshake.bb = 5 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %189 = addi %186, %188 {handshake.bb = 5 : ui32, handshake.name = "addi27"} : <i10>
    %190 = addi %142, %189 {handshake.bb = 5 : ui32, handshake.name = "addi28"} : <i10>
    %191 = shli %169, %164#2 {handshake.bb = 5 : ui32, handshake.name = "shli15"} : <i64>
    %192 = trunci %191 {handshake.bb = 5 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %193 = addi %145, %192 {handshake.bb = 5 : ui32, handshake.name = "addi29"} : <i10>
    %194 = buffer %184, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer43"} : <i10>
    %195 = addi %194, %190 {handshake.bb = 5 : ui32, handshake.name = "addi3"} : <i10>
    %196 = addi %193, %148 {handshake.bb = 5 : ui32, handshake.name = "addi4"} : <i10>
    %197 = addi %195, %196 {handshake.bb = 5 : ui32, handshake.name = "addi5"} : <i10>
    %addressResult_24, %dataResult_25 = load[%197] %outputs {handshake.bb = 5 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i10>, <i32>, <i10>, <i32>
    %198 = extui %138#2 {handshake.bb = 5 : ui32, handshake.name = "extui8"} : <i3> to <i64>
    %199:5 = fork [5] %198 {handshake.bb = 5 : ui32, handshake.name = "fork33"} : <i64>
    %200 = extui %141#2 {handshake.bb = 5 : ui32, handshake.name = "extui9"} : <i3> to <i64>
    %201:2 = fork [2] %200 {handshake.bb = 5 : ui32, handshake.name = "fork34"} : <i64>
    %202 = extui %144#2 {handshake.bb = 5 : ui32, handshake.name = "extui10"} : <i3> to <i64>
    %203 = shli %199#4, %164#1 {handshake.bb = 5 : ui32, handshake.name = "shli16"} : <i64>
    %204 = trunci %203 {handshake.bb = 5 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %205 = shli %199#3, %161#1 {handshake.bb = 5 : ui32, handshake.name = "shli17"} : <i64>
    %206 = trunci %205 {handshake.bb = 5 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %207 = addi %204, %206 {handshake.bb = 5 : ui32, handshake.name = "addi30"} : <i10>
    %208 = addi %140, %207 {handshake.bb = 5 : ui32, handshake.name = "addi31"} : <i10>
    %209 = shli %199#2, %158#1 {handshake.bb = 5 : ui32, handshake.name = "shli18"} : <i64>
    %210 = trunci %209 {handshake.bb = 5 : ui32, handshake.name = "trunci18"} : <i64> to <i10>
    %211 = shli %199#1, %152#0 {handshake.bb = 5 : ui32, handshake.name = "shli19"} : <i64>
    %212 = trunci %211 {handshake.bb = 5 : ui32, handshake.name = "trunci19"} : <i64> to <i10>
    %213 = shli %199#0, %155#0 {handshake.bb = 5 : ui32, handshake.name = "shli20"} : <i64>
    %214 = trunci %213 {handshake.bb = 5 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %215 = addi %212, %214 {handshake.bb = 5 : ui32, handshake.name = "addi32"} : <i10>
    %216 = addi %210, %215 {handshake.bb = 5 : ui32, handshake.name = "addi33"} : <i10>
    %217 = addi %208, %216 {handshake.bb = 5 : ui32, handshake.name = "addi34"} : <i10>
    %218 = shli %201#1, %161#0 {handshake.bb = 5 : ui32, handshake.name = "shli21"} : <i64>
    %219 = trunci %218 {handshake.bb = 5 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %220 = shli %201#0, %158#0 {handshake.bb = 5 : ui32, handshake.name = "shli22"} : <i64>
    %221 = trunci %220 {handshake.bb = 5 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %222 = addi %219, %221 {handshake.bb = 5 : ui32, handshake.name = "addi35"} : <i10>
    %223 = addi %143, %222 {handshake.bb = 5 : ui32, handshake.name = "addi36"} : <i10>
    %224 = shli %202, %164#0 {handshake.bb = 5 : ui32, handshake.name = "shli23"} : <i64>
    %225 = trunci %224 {handshake.bb = 5 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %226 = addi %146, %225 {handshake.bb = 5 : ui32, handshake.name = "addi37"} : <i10>
    %227 = buffer %217, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer44"} : <i10>
    %228 = addi %227, %223 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i10>
    %229 = addi %226, %149 {handshake.bb = 5 : ui32, handshake.name = "addi7"} : <i10>
    %230 = addi %228, %229 {handshake.bb = 5 : ui32, handshake.name = "addi8"} : <i10>
    %addressResult_26, %dataResult_27 = load[%230] %outputs_0#1 {handshake.bb = 5 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %231 = addi %dataResult_25, %dataResult_27 {handshake.bb = 5 : ui32, handshake.name = "addi9"} : <i32>
    %232 = extui %falseResult_13 {handshake.bb = 6 : ui32, handshake.name = "extui31"} : <i3> to <i4>
    %233 = constant %235 {handshake.bb = 6 : ui32, handshake.name = "constant5", value = 1 : i4} : <>, <i4>
    %234 = source {handshake.bb = 6 : ui32, handshake.name = "source10"} : <>
    %235 = source {handshake.bb = 6 : ui32, handshake.name = "source11"} : <>
    %236 = addi %232, %233 {handshake.bb = 6 : ui32, handshake.name = "addi10"} : <i4>
    %237:2 = fork [2] %236 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i4>
    %238 = trunci %237#0 {handshake.bb = 6 : ui32, handshake.name = "trunci24"} : <i4> to <i3>
    %239 = constant %234 {handshake.bb = 6 : ui32, handshake.name = "constant6", value = 5 : i4} : <>, <i4>
    %240 = cmpi ult, %237#1, %239 {handshake.bb = 6 : ui32, handshake.name = "cmpi1"} : <i4>
    %241:9 = fork [9] %240 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %241#0, %238 {handshake.bb = 6 : ui32, handshake.name = "cond_br14"} : <i1>, <i3>
    sink %falseResult_29 {handshake.name = "sink6"} : <i3>
    %trueResult_30, %falseResult_31 = cond_br %241#7, %falseResult_17 {handshake.bb = 6 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %trueResult_32, %falseResult_33 = cond_br %241#2, %falseResult {handshake.bb = 6 : ui32, handshake.name = "cond_br16"} : <i1>, <i3>
    %trueResult_34, %falseResult_35 = cond_br %241#1, %falseResult_19 {handshake.bb = 6 : ui32, handshake.name = "cond_br17"} : <i1>, <i3>
    %trueResult_36, %falseResult_37 = cond_br %241#4, %falseResult_9 {handshake.bb = 6 : ui32, handshake.name = "cond_br18"} : <i1>, <i3>
    %trueResult_38, %falseResult_39 = cond_br %241#3, %falseResult_21 {handshake.bb = 6 : ui32, handshake.name = "cond_br19"} : <i1>, <i3>
    %trueResult_40, %falseResult_41 = cond_br %241#6, %falseResult_11 {handshake.bb = 6 : ui32, handshake.name = "cond_br20"} : <i1>, <i3>
    %trueResult_42, %falseResult_43 = cond_br %241#5, %falseResult_23 {handshake.bb = 6 : ui32, handshake.name = "cond_br21"} : <i1>, <i3>
    sink %falseResult_43 {handshake.name = "sink7"} : <i3>
    %trueResult_44, %falseResult_45 = cond_br %241#8, %falseResult_15 {handshake.bb = 6 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %242 = buffer %falseResult_31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer45"} : <i32>
    %243 = buffer %falseResult_35, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer46"} : <i3>
    %244 = buffer %falseResult_41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer51"} : <i3>
    %245 = extui %244 {handshake.bb = 7 : ui32, handshake.name = "extui32"} : <i3> to <i4>
    %246 = constant %249 {handshake.bb = 7 : ui32, handshake.name = "constant7", value = 1 : i4} : <>, <i4>
    %247 = buffer %falseResult_45, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer47"} : <>
    %248 = source {handshake.bb = 7 : ui32, handshake.name = "source12"} : <>
    %249 = source {handshake.bb = 7 : ui32, handshake.name = "source13"} : <>
    %250 = addi %245, %246 {handshake.bb = 7 : ui32, handshake.name = "addi11"} : <i4>
    %251:2 = fork [2] %250 {handshake.bb = 7 : ui32, handshake.name = "fork37"} : <i4>
    %252 = trunci %251#0 {handshake.bb = 7 : ui32, handshake.name = "trunci25"} : <i4> to <i3>
    %253 = constant %248 {handshake.bb = 7 : ui32, handshake.name = "constant8", value = 5 : i4} : <>, <i4>
    %254 = cmpi ult, %251#1, %253 {handshake.bb = 7 : ui32, handshake.name = "cmpi2"} : <i4>
    %255:7 = fork [7] %254 {handshake.bb = 7 : ui32, handshake.name = "fork38"} : <i1>
    %trueResult_46, %falseResult_47 = cond_br %255#0, %252 {handshake.bb = 7 : ui32, handshake.name = "cond_br23"} : <i1>, <i3>
    sink %falseResult_47 {handshake.name = "sink9"} : <i3>
    %trueResult_48, %falseResult_49 = cond_br %255#5, %242 {handshake.bb = 7 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    %256 = buffer %falseResult_33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer48"} : <i3>
    %trueResult_50, %falseResult_51 = cond_br %255#2, %256 {handshake.bb = 7 : ui32, handshake.name = "cond_br25"} : <i1>, <i3>
    %trueResult_52, %falseResult_53 = cond_br %255#1, %243 {handshake.bb = 7 : ui32, handshake.name = "cond_br26"} : <i1>, <i3>
    %257 = buffer %falseResult_37, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer49"} : <i3>
    %trueResult_54, %falseResult_55 = cond_br %255#4, %257 {handshake.bb = 7 : ui32, handshake.name = "cond_br27"} : <i1>, <i3>
    %258 = buffer %falseResult_39, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer50"} : <i3>
    %trueResult_56, %falseResult_57 = cond_br %255#3, %258 {handshake.bb = 7 : ui32, handshake.name = "cond_br28"} : <i1>, <i3>
    sink %falseResult_57 {handshake.name = "sink10"} : <i3>
    %trueResult_58, %falseResult_59 = cond_br %255#6, %247 {handshake.bb = 7 : ui32, handshake.name = "cond_br29"} : <i1>, <>
    %259 = buffer %falseResult_49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer52"} : <i32>
    %260 = buffer %falseResult_51, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer53"} : <i3>
    %261 = buffer %falseResult_55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer56"} : <i3>
    %262 = extui %261 {handshake.bb = 8 : ui32, handshake.name = "extui33"} : <i3> to <i4>
    %263 = constant %266 {handshake.bb = 8 : ui32, handshake.name = "constant9", value = 1 : i4} : <>, <i4>
    %264 = buffer %falseResult_59, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer54"} : <>
    %265 = source {handshake.bb = 8 : ui32, handshake.name = "source14"} : <>
    %266 = source {handshake.bb = 8 : ui32, handshake.name = "source15"} : <>
    %267 = addi %262, %263 {handshake.bb = 8 : ui32, handshake.name = "addi12"} : <i4>
    %268:2 = fork [2] %267 {handshake.bb = 8 : ui32, handshake.name = "fork39"} : <i4>
    %269 = trunci %268#0 {handshake.bb = 8 : ui32, handshake.name = "trunci26"} : <i4> to <i3>
    %270 = constant %265 {handshake.bb = 8 : ui32, handshake.name = "constant10", value = 5 : i4} : <>, <i4>
    %271 = cmpi ult, %268#1, %270 {handshake.bb = 8 : ui32, handshake.name = "cmpi3"} : <i4>
    %272:5 = fork [5] %271 {handshake.bb = 8 : ui32, handshake.name = "fork40"} : <i1>
    %trueResult_60, %falseResult_61 = cond_br %272#0, %269 {handshake.bb = 8 : ui32, handshake.name = "cond_br30"} : <i1>, <i3>
    sink %falseResult_61 {handshake.name = "sink12"} : <i3>
    %trueResult_62, %falseResult_63 = cond_br %272#3, %259 {handshake.bb = 8 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    %trueResult_64, %falseResult_65 = cond_br %272#2, %260 {handshake.bb = 8 : ui32, handshake.name = "cond_br32"} : <i1>, <i3>
    %273 = buffer %falseResult_53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer55"} : <i3>
    %trueResult_66, %falseResult_67 = cond_br %272#1, %273 {handshake.bb = 8 : ui32, handshake.name = "cond_br33"} : <i1>, <i3>
    sink %falseResult_67 {handshake.name = "sink13"} : <i3>
    %trueResult_68, %falseResult_69 = cond_br %272#4, %264 {handshake.bb = 8 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %274 = buffer %falseResult_65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer58"} : <i3>
    %275 = extui %274 {handshake.bb = 9 : ui32, handshake.name = "extui34"} : <i3> to <i4>
    %276 = constant %280 {handshake.bb = 9 : ui32, handshake.name = "constant33", value = 1 : i4} : <>, <i4>
    %277 = buffer %falseResult_69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer59"} : <>
    %278:2 = fork [2] %277 {handshake.bb = 9 : ui32, handshake.name = "fork41"} : <>
    %279 = source {handshake.bb = 9 : ui32, handshake.name = "source16"} : <>
    %280 = source {handshake.bb = 9 : ui32, handshake.name = "source17"} : <>
    %281 = addi %275, %276 {handshake.bb = 9 : ui32, handshake.name = "addi13"} : <i4>
    %282:2 = fork [2] %281 {handshake.bb = 9 : ui32, handshake.name = "fork42"} : <i4>
    %283 = trunci %282#0 {handshake.bb = 9 : ui32, handshake.name = "trunci27"} : <i4> to <i3>
    %284 = constant %279 {handshake.bb = 9 : ui32, handshake.name = "constant34", value = 5 : i4} : <>, <i4>
    %285 = cmpi ult, %282#1, %284 {handshake.bb = 9 : ui32, handshake.name = "cmpi4"} : <i4>
    %286:4 = fork [4] %285 {handshake.bb = 9 : ui32, handshake.name = "fork43"} : <i1>
    %trueResult_70, %falseResult_71 = cond_br %286#0, %283 {handshake.bb = 9 : ui32, handshake.name = "cond_br35"} : <i1>, <i3>
    sink %falseResult_71 {handshake.name = "sink15"} : <i3>
    %287 = buffer %falseResult_63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer57"} : <i32>
    %trueResult_72, %falseResult_73 = cond_br %286#1, %287 {handshake.bb = 9 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    sink %falseResult_73 {handshake.name = "sink16"} : <i32>
    %trueResult_74, %falseResult_75 = cond_br %286#2, %278#1 {handshake.bb = 9 : ui32, handshake.name = "cond_br37"} : <i1>, <>
    %288 = constant %278#0 {handshake.bb = 9 : ui32, handshake.name = "constant35", value = true} : <>, <i1>
    %trueResult_76, %falseResult_77 = cond_br %286#3, %288 {handshake.bb = 9 : ui32, handshake.name = "cond_br38"} : <i1>, <i1>
    sink %trueResult_76 {handshake.name = "sink17"} : <i1>
    %289 = extsi %falseResult_77 {handshake.bb = 9 : ui32, handshake.name = "extsi0"} : <i1> to <i32>
    %290 = mux %index_79 [%231, %289] {handshake.bb = 10 : ui32, handshake.name = "mux20"} : <i1>, [<i32>, <i32>] to <i32>
    %result_78, %index_79 = control_merge [%trueResult_14, %falseResult_75]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %291:2 = fork [2] %result_78 {handshake.bb = 10 : ui32, handshake.name = "fork44"} : <>
    end {handshake.bb = 10 : ui32, handshake.name = "end0"} %290, %memEnd_1, %memEnd, %0#1 : <i32>, <>, <>, <>
  }
}

