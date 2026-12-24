module {
  handshake.func @ns_search(%arg0: !handshake.channel<i32>, %arg1: memref<625xi32>, %arg2: memref<625xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["x", "keys", "answer", "keys_start", "answer_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.000000e+00 : f64, "1" = 1.000000e+00 : f64, "2" = 5.000000e-01 : f64, "3" = 5.000000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [6 : ui32, 4 : ui32], "1" = [4 : ui32, 6 : ui32, 7 : ui32, 3 : ui32], "2" = [3 : ui32, 4 : ui32, 6 : ui32, 7 : ui32, 8 : ui32, 2 : ui32], "3" = [2 : ui32, 3 : ui32, 4 : ui32, 6 : ui32, 7 : ui32, 8 : ui32, 9 : ui32, 1 : ui32]}>, resNames = ["out0", "keys_end", "answer_end", "end"]} {
    %0:3 = fork [3] %arg5 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs, %memEnd = mem_controller[%arg2 : memref<625xi32>] %arg4 (%addressResult_24) %268#1 {connectedBlocks = [5 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller2"} :    (!handshake.channel<i10>) -> !handshake.channel<i32>
    %outputs_0:2, %memEnd_1 = mem_controller[%arg1 : memref<625xi32>] %arg3 (%addressResult, %addressResult_26) %268#0 {connectedBlocks = [4 : i32, 5 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i10>, !handshake.channel<i10>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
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
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer13"} : <i3>
    %44:2 = fork [2] %43 {handshake.bb = 4 : ui32, handshake.name = "fork10"} : <i3>
    %45 = extui %44#0 {handshake.bb = 4 : ui32, handshake.name = "extui16"} : <i3> to <i10>
    %46 = mux %73#7 [%37, %trueResult_30] {handshake.bb = 4 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer15"} : <i32>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer16"} : <i32>
    %49:2 = fork [2] %48 {handshake.bb = 4 : ui32, handshake.name = "fork11"} : <i32>
    %50 = buffer %38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer12"} : <i3>
    %51 = buffer %73#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer29"} : <i1>
    %52 = buffer %trueResult_32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer30"} : <i3>
    %53 = mux %51 [%50, %52] {handshake.bb = 4 : ui32, handshake.name = "mux14"} : <i1>, [<i3>, <i3>] to <i3>
    %54 = mux %73#0 [%39, %trueResult_34] {handshake.bb = 4 : ui32, handshake.name = "mux15"} : <i1>, [<i3>, <i3>] to <i3>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer18"} : <i3>
    %56:3 = fork [3] %55 {handshake.bb = 4 : ui32, handshake.name = "fork12"} : <i3>
    %57 = extui %56#0 {handshake.bb = 4 : ui32, handshake.name = "extui17"} : <i3> to <i10>
    %58 = extui %56#2 {handshake.bb = 4 : ui32, handshake.name = "extui18"} : <i3> to <i64>
    %59:5 = fork [5] %58 {handshake.bb = 4 : ui32, handshake.name = "fork13"} : <i64>
    %60 = mux %73#3 [%40, %trueResult_36] {handshake.bb = 4 : ui32, handshake.name = "mux16"} : <i1>, [<i3>, <i3>] to <i3>
    %61 = mux %73#2 [%41, %trueResult_38] {handshake.bb = 4 : ui32, handshake.name = "mux17"} : <i1>, [<i3>, <i3>] to <i3>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer22"} : <i3>
    %63:3 = fork [3] %62 {handshake.bb = 4 : ui32, handshake.name = "fork14"} : <i3>
    %64 = extui %63#0 {handshake.bb = 4 : ui32, handshake.name = "extui19"} : <i3> to <i10>
    %65 = extui %63#2 {handshake.bb = 4 : ui32, handshake.name = "extui20"} : <i3> to <i64>
    %66:2 = fork [2] %65 {handshake.bb = 4 : ui32, handshake.name = "fork15"} : <i64>
    %67 = mux %73#5 [%27#1, %trueResult_40] {handshake.bb = 4 : ui32, handshake.name = "mux18"} : <i1>, [<i3>, <i3>] to <i3>
    %68 = mux %73#4 [%27#0, %trueResult_42] {handshake.bb = 4 : ui32, handshake.name = "mux19"} : <i1>, [<i3>, <i3>] to <i3>
    %69 = buffer %68, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer26"} : <i3>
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
    %87 = shli %59#0, %86#1 {handshake.bb = 4 : ui32, handshake.name = "shli0"} : <i64>
    %88 = trunci %87 {handshake.bb = 4 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %89 = shli %59#1, %83#1 {handshake.bb = 4 : ui32, handshake.name = "shli1"} : <i64>
    %90 = trunci %89 {handshake.bb = 4 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %91 = addi %88, %90 {handshake.bb = 4 : ui32, handshake.name = "addi14"} : <i10>
    %92 = addi %57, %91 {handshake.bb = 4 : ui32, handshake.name = "addi15"} : <i10>
    %93 = shli %59#2, %80#1 {handshake.bb = 4 : ui32, handshake.name = "shli2"} : <i64>
    %94 = trunci %93 {handshake.bb = 4 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %95 = shli %59#3, %75 {handshake.bb = 4 : ui32, handshake.name = "shli3"} : <i64>
    %96 = trunci %95 {handshake.bb = 4 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %97 = shli %59#4, %77 {handshake.bb = 4 : ui32, handshake.name = "shli4"} : <i64>
    %98 = trunci %97 {handshake.bb = 4 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %99 = addi %96, %98 {handshake.bb = 4 : ui32, handshake.name = "addi16"} : <i10>
    %100 = addi %94, %99 {handshake.bb = 4 : ui32, handshake.name = "addi17"} : <i10>
    %101 = addi %92, %100 {handshake.bb = 4 : ui32, handshake.name = "addi18"} : <i10>
    %102 = shli %66#0, %83#0 {handshake.bb = 4 : ui32, handshake.name = "shli5"} : <i64>
    %103 = trunci %102 {handshake.bb = 4 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %104 = shli %66#1, %80#0 {handshake.bb = 4 : ui32, handshake.name = "shli6"} : <i64>
    %105 = trunci %104 {handshake.bb = 4 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %106 = addi %103, %105 {handshake.bb = 4 : ui32, handshake.name = "addi19"} : <i10>
    %107 = addi %64, %106 {handshake.bb = 4 : ui32, handshake.name = "addi20"} : <i10>
    %108 = shli %72, %86#0 {handshake.bb = 4 : ui32, handshake.name = "shli7"} : <i64>
    %109 = trunci %108 {handshake.bb = 4 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %110 = addi %71, %109 {handshake.bb = 4 : ui32, handshake.name = "addi21"} : <i10>
    %111 = addi %101, %107 {handshake.bb = 4 : ui32, handshake.name = "addi0"} : <i10>
    %112 = addi %110, %45 {handshake.bb = 4 : ui32, handshake.name = "addi1"} : <i10>
    %113 = addi %111, %112 {handshake.bb = 4 : ui32, handshake.name = "addi2"} : <i10>
    %addressResult, %dataResult = load[%113] %outputs_0#0 {handshake.bb = 4 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %114 = cmpi eq, %dataResult, %49#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi0"} : <i32>
    %115:9 = fork [9] %114 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i1>
    %116 = buffer %53, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer17"} : <i3>
    %trueResult, %falseResult = cond_br %115#1, %116 {handshake.bb = 4 : ui32, handshake.name = "cond_br5"} : <i1>, <i3>
    %117 = buffer %60, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer20"} : <i3>
    %118 = buffer %117, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer21"} : <i3>
    %trueResult_8, %falseResult_9 = cond_br %115#3, %118 {handshake.bb = 4 : ui32, handshake.name = "cond_br6"} : <i1>, <i3>
    %119 = buffer %67, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer24"} : <i3>
    %120 = buffer %119, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer25"} : <i3>
    %trueResult_10, %falseResult_11 = cond_br %115#5, %120 {handshake.bb = 4 : ui32, handshake.name = "cond_br7"} : <i1>, <i3>
    %121 = buffer %44#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer14"} : <i3>
    %trueResult_12, %falseResult_13 = cond_br %115#6, %121 {handshake.bb = 4 : ui32, handshake.name = "cond_br8"} : <i1>, <i3>
    %122 = buffer %result_6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer28"} : <>
    %trueResult_14, %falseResult_15 = cond_br %115#8, %122 {handshake.bb = 4 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %trueResult_16, %falseResult_17 = cond_br %115#7, %49#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    sink %trueResult_16 {handshake.name = "sink0"} : <i32>
    %123 = buffer %56#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer19"} : <i3>
    %trueResult_18, %falseResult_19 = cond_br %115#0, %123 {handshake.bb = 4 : ui32, handshake.name = "cond_br11"} : <i1>, <i3>
    sink %trueResult_18 {handshake.name = "sink1"} : <i3>
    %124 = buffer %63#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer23"} : <i3>
    %trueResult_20, %falseResult_21 = cond_br %115#2, %124 {handshake.bb = 4 : ui32, handshake.name = "cond_br12"} : <i1>, <i3>
    sink %trueResult_20 {handshake.name = "sink2"} : <i3>
    %125 = buffer %70#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer27"} : <i3>
    %trueResult_22, %falseResult_23 = cond_br %115#4, %125 {handshake.bb = 4 : ui32, handshake.name = "cond_br13"} : <i1>, <i3>
    sink %trueResult_22 {handshake.name = "sink3"} : <i3>
    %126:4 = fork [4] %trueResult {handshake.bb = 5 : ui32, handshake.name = "fork22"} : <i3>
    %127 = extui %126#0 {handshake.bb = 5 : ui32, handshake.name = "extui23"} : <i3> to <i10>
    %128 = extui %126#1 {handshake.bb = 5 : ui32, handshake.name = "extui24"} : <i3> to <i10>
    %129:4 = fork [4] %trueResult_8 {handshake.bb = 5 : ui32, handshake.name = "fork23"} : <i3>
    %130 = extui %129#0 {handshake.bb = 5 : ui32, handshake.name = "extui25"} : <i3> to <i10>
    %131 = extui %129#1 {handshake.bb = 5 : ui32, handshake.name = "extui26"} : <i3> to <i10>
    %132:4 = fork [4] %trueResult_10 {handshake.bb = 5 : ui32, handshake.name = "fork24"} : <i3>
    %133 = extui %132#0 {handshake.bb = 5 : ui32, handshake.name = "extui27"} : <i3> to <i10>
    %134 = extui %132#1 {handshake.bb = 5 : ui32, handshake.name = "extui28"} : <i3> to <i10>
    %135:2 = fork [2] %trueResult_12 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <i3>
    %136 = extui %135#0 {handshake.bb = 5 : ui32, handshake.name = "extui29"} : <i3> to <i10>
    %137 = extui %135#1 {handshake.bb = 5 : ui32, handshake.name = "extui30"} : <i3> to <i10>
    %138 = source {handshake.bb = 5 : ui32, handshake.name = "source5"} : <>
    %139 = constant %138 {handshake.bb = 5 : ui32, handshake.name = "constant19", value = 5 : i64} : <>, <i64>
    %140:2 = fork [2] %139 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i64>
    %141 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %142 = constant %141 {handshake.bb = 5 : ui32, handshake.name = "constant20", value = 6 : i64} : <>, <i64>
    %143:2 = fork [2] %142 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i64>
    %144 = source {handshake.bb = 5 : ui32, handshake.name = "source7"} : <>
    %145 = constant %144 {handshake.bb = 5 : ui32, handshake.name = "constant21", value = 4 : i64} : <>, <i64>
    %146:4 = fork [4] %145 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i64>
    %147 = source {handshake.bb = 5 : ui32, handshake.name = "source8"} : <>
    %148 = constant %147 {handshake.bb = 5 : ui32, handshake.name = "constant22", value = 3 : i64} : <>, <i64>
    %149:4 = fork [4] %148 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <i64>
    %150 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %151 = constant %150 {handshake.bb = 5 : ui32, handshake.name = "constant23", value = 2 : i64} : <>, <i64>
    %152:4 = fork [4] %151 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i64>
    %153 = extui %126#3 {handshake.bb = 5 : ui32, handshake.name = "extui4"} : <i3> to <i64>
    %154:5 = fork [5] %153 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i64>
    %155 = extui %129#3 {handshake.bb = 5 : ui32, handshake.name = "extui5"} : <i3> to <i64>
    %156:2 = fork [2] %155 {handshake.bb = 5 : ui32, handshake.name = "fork32"} : <i64>
    %157 = extui %132#3 {handshake.bb = 5 : ui32, handshake.name = "extui6"} : <i3> to <i64>
    %158 = shli %154#4, %152#3 {handshake.bb = 5 : ui32, handshake.name = "shli8"} : <i64>
    %159 = trunci %158 {handshake.bb = 5 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %160 = shli %154#3, %149#3 {handshake.bb = 5 : ui32, handshake.name = "shli9"} : <i64>
    %161 = trunci %160 {handshake.bb = 5 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %162 = addi %159, %161 {handshake.bb = 5 : ui32, handshake.name = "addi22"} : <i10>
    %163 = addi %127, %162 {handshake.bb = 5 : ui32, handshake.name = "addi23"} : <i10>
    %164 = shli %154#2, %146#3 {handshake.bb = 5 : ui32, handshake.name = "shli10"} : <i64>
    %165 = trunci %164 {handshake.bb = 5 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %166 = shli %154#1, %140#1 {handshake.bb = 5 : ui32, handshake.name = "shli11"} : <i64>
    %167 = trunci %166 {handshake.bb = 5 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %168 = shli %154#0, %143#1 {handshake.bb = 5 : ui32, handshake.name = "shli12"} : <i64>
    %169 = trunci %168 {handshake.bb = 5 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %170 = addi %167, %169 {handshake.bb = 5 : ui32, handshake.name = "addi24"} : <i10>
    %171 = addi %165, %170 {handshake.bb = 5 : ui32, handshake.name = "addi25"} : <i10>
    %172 = addi %163, %171 {handshake.bb = 5 : ui32, handshake.name = "addi26"} : <i10>
    %173 = shli %156#1, %149#2 {handshake.bb = 5 : ui32, handshake.name = "shli13"} : <i64>
    %174 = trunci %173 {handshake.bb = 5 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %175 = shli %156#0, %146#2 {handshake.bb = 5 : ui32, handshake.name = "shli14"} : <i64>
    %176 = trunci %175 {handshake.bb = 5 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %177 = addi %174, %176 {handshake.bb = 5 : ui32, handshake.name = "addi27"} : <i10>
    %178 = addi %130, %177 {handshake.bb = 5 : ui32, handshake.name = "addi28"} : <i10>
    %179 = shli %157, %152#2 {handshake.bb = 5 : ui32, handshake.name = "shli15"} : <i64>
    %180 = trunci %179 {handshake.bb = 5 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %181 = addi %133, %180 {handshake.bb = 5 : ui32, handshake.name = "addi29"} : <i10>
    %182 = addi %172, %178 {handshake.bb = 5 : ui32, handshake.name = "addi3"} : <i10>
    %183 = addi %181, %136 {handshake.bb = 5 : ui32, handshake.name = "addi4"} : <i10>
    %184 = addi %182, %183 {handshake.bb = 5 : ui32, handshake.name = "addi5"} : <i10>
    %addressResult_24, %dataResult_25 = load[%184] %outputs {handshake.bb = 5 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i10>, <i32>, <i10>, <i32>
    %185 = extui %126#2 {handshake.bb = 5 : ui32, handshake.name = "extui8"} : <i3> to <i64>
    %186:5 = fork [5] %185 {handshake.bb = 5 : ui32, handshake.name = "fork33"} : <i64>
    %187 = extui %129#2 {handshake.bb = 5 : ui32, handshake.name = "extui9"} : <i3> to <i64>
    %188:2 = fork [2] %187 {handshake.bb = 5 : ui32, handshake.name = "fork34"} : <i64>
    %189 = extui %132#2 {handshake.bb = 5 : ui32, handshake.name = "extui10"} : <i3> to <i64>
    %190 = shli %186#4, %152#1 {handshake.bb = 5 : ui32, handshake.name = "shli16"} : <i64>
    %191 = trunci %190 {handshake.bb = 5 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %192 = shli %186#3, %149#1 {handshake.bb = 5 : ui32, handshake.name = "shli17"} : <i64>
    %193 = trunci %192 {handshake.bb = 5 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %194 = addi %191, %193 {handshake.bb = 5 : ui32, handshake.name = "addi30"} : <i10>
    %195 = addi %128, %194 {handshake.bb = 5 : ui32, handshake.name = "addi31"} : <i10>
    %196 = shli %186#2, %146#1 {handshake.bb = 5 : ui32, handshake.name = "shli18"} : <i64>
    %197 = trunci %196 {handshake.bb = 5 : ui32, handshake.name = "trunci18"} : <i64> to <i10>
    %198 = shli %186#1, %140#0 {handshake.bb = 5 : ui32, handshake.name = "shli19"} : <i64>
    %199 = trunci %198 {handshake.bb = 5 : ui32, handshake.name = "trunci19"} : <i64> to <i10>
    %200 = shli %186#0, %143#0 {handshake.bb = 5 : ui32, handshake.name = "shli20"} : <i64>
    %201 = trunci %200 {handshake.bb = 5 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %202 = addi %199, %201 {handshake.bb = 5 : ui32, handshake.name = "addi32"} : <i10>
    %203 = addi %197, %202 {handshake.bb = 5 : ui32, handshake.name = "addi33"} : <i10>
    %204 = addi %195, %203 {handshake.bb = 5 : ui32, handshake.name = "addi34"} : <i10>
    %205 = shli %188#1, %149#0 {handshake.bb = 5 : ui32, handshake.name = "shli21"} : <i64>
    %206 = trunci %205 {handshake.bb = 5 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %207 = shli %188#0, %146#0 {handshake.bb = 5 : ui32, handshake.name = "shli22"} : <i64>
    %208 = trunci %207 {handshake.bb = 5 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %209 = addi %206, %208 {handshake.bb = 5 : ui32, handshake.name = "addi35"} : <i10>
    %210 = addi %131, %209 {handshake.bb = 5 : ui32, handshake.name = "addi36"} : <i10>
    %211 = shli %189, %152#0 {handshake.bb = 5 : ui32, handshake.name = "shli23"} : <i64>
    %212 = trunci %211 {handshake.bb = 5 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %213 = addi %134, %212 {handshake.bb = 5 : ui32, handshake.name = "addi37"} : <i10>
    %214 = addi %204, %210 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i10>
    %215 = addi %213, %137 {handshake.bb = 5 : ui32, handshake.name = "addi7"} : <i10>
    %216 = addi %214, %215 {handshake.bb = 5 : ui32, handshake.name = "addi8"} : <i10>
    %addressResult_26, %dataResult_27 = load[%216] %outputs_0#1 {handshake.bb = 5 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %217 = addi %dataResult_25, %dataResult_27 {handshake.bb = 5 : ui32, handshake.name = "addi9"} : <i32>
    %218 = extui %falseResult_13 {handshake.bb = 6 : ui32, handshake.name = "extui31"} : <i3> to <i4>
    %219 = constant %221 {handshake.bb = 6 : ui32, handshake.name = "constant5", value = 1 : i4} : <>, <i4>
    %220 = source {handshake.bb = 6 : ui32, handshake.name = "source10"} : <>
    %221 = source {handshake.bb = 6 : ui32, handshake.name = "source11"} : <>
    %222 = addi %218, %219 {handshake.bb = 6 : ui32, handshake.name = "addi10"} : <i4>
    %223:2 = fork [2] %222 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i4>
    %224 = trunci %223#0 {handshake.bb = 6 : ui32, handshake.name = "trunci24"} : <i4> to <i3>
    %225 = constant %220 {handshake.bb = 6 : ui32, handshake.name = "constant6", value = 5 : i4} : <>, <i4>
    %226 = cmpi ult, %223#1, %225 {handshake.bb = 6 : ui32, handshake.name = "cmpi1"} : <i4>
    %227:9 = fork [9] %226 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %227#0, %224 {handshake.bb = 6 : ui32, handshake.name = "cond_br14"} : <i1>, <i3>
    sink %falseResult_29 {handshake.name = "sink6"} : <i3>
    %trueResult_30, %falseResult_31 = cond_br %227#7, %falseResult_17 {handshake.bb = 6 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %trueResult_32, %falseResult_33 = cond_br %227#2, %falseResult {handshake.bb = 6 : ui32, handshake.name = "cond_br16"} : <i1>, <i3>
    %trueResult_34, %falseResult_35 = cond_br %227#1, %falseResult_19 {handshake.bb = 6 : ui32, handshake.name = "cond_br17"} : <i1>, <i3>
    %trueResult_36, %falseResult_37 = cond_br %227#4, %falseResult_9 {handshake.bb = 6 : ui32, handshake.name = "cond_br18"} : <i1>, <i3>
    %trueResult_38, %falseResult_39 = cond_br %227#3, %falseResult_21 {handshake.bb = 6 : ui32, handshake.name = "cond_br19"} : <i1>, <i3>
    %trueResult_40, %falseResult_41 = cond_br %227#6, %falseResult_11 {handshake.bb = 6 : ui32, handshake.name = "cond_br20"} : <i1>, <i3>
    %trueResult_42, %falseResult_43 = cond_br %227#5, %falseResult_23 {handshake.bb = 6 : ui32, handshake.name = "cond_br21"} : <i1>, <i3>
    sink %falseResult_43 {handshake.name = "sink7"} : <i3>
    %trueResult_44, %falseResult_45 = cond_br %227#8, %falseResult_15 {handshake.bb = 6 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %228 = extui %falseResult_41 {handshake.bb = 7 : ui32, handshake.name = "extui32"} : <i3> to <i4>
    %229 = constant %231 {handshake.bb = 7 : ui32, handshake.name = "constant7", value = 1 : i4} : <>, <i4>
    %230 = source {handshake.bb = 7 : ui32, handshake.name = "source12"} : <>
    %231 = source {handshake.bb = 7 : ui32, handshake.name = "source13"} : <>
    %232 = addi %228, %229 {handshake.bb = 7 : ui32, handshake.name = "addi11"} : <i4>
    %233:2 = fork [2] %232 {handshake.bb = 7 : ui32, handshake.name = "fork37"} : <i4>
    %234 = trunci %233#0 {handshake.bb = 7 : ui32, handshake.name = "trunci25"} : <i4> to <i3>
    %235 = constant %230 {handshake.bb = 7 : ui32, handshake.name = "constant8", value = 5 : i4} : <>, <i4>
    %236 = cmpi ult, %233#1, %235 {handshake.bb = 7 : ui32, handshake.name = "cmpi2"} : <i4>
    %237:7 = fork [7] %236 {handshake.bb = 7 : ui32, handshake.name = "fork38"} : <i1>
    %trueResult_46, %falseResult_47 = cond_br %237#0, %234 {handshake.bb = 7 : ui32, handshake.name = "cond_br23"} : <i1>, <i3>
    sink %falseResult_47 {handshake.name = "sink9"} : <i3>
    %trueResult_48, %falseResult_49 = cond_br %237#5, %falseResult_31 {handshake.bb = 7 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    %trueResult_50, %falseResult_51 = cond_br %237#2, %falseResult_33 {handshake.bb = 7 : ui32, handshake.name = "cond_br25"} : <i1>, <i3>
    %trueResult_52, %falseResult_53 = cond_br %237#1, %falseResult_35 {handshake.bb = 7 : ui32, handshake.name = "cond_br26"} : <i1>, <i3>
    %trueResult_54, %falseResult_55 = cond_br %237#4, %falseResult_37 {handshake.bb = 7 : ui32, handshake.name = "cond_br27"} : <i1>, <i3>
    %trueResult_56, %falseResult_57 = cond_br %237#3, %falseResult_39 {handshake.bb = 7 : ui32, handshake.name = "cond_br28"} : <i1>, <i3>
    sink %falseResult_57 {handshake.name = "sink10"} : <i3>
    %238 = buffer %falseResult_45, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer31"} : <>
    %239 = buffer %237#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer32"} : <i1>
    %trueResult_58, %falseResult_59 = cond_br %239, %238 {handshake.bb = 7 : ui32, handshake.name = "cond_br29"} : <i1>, <>
    %240 = buffer %falseResult_55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer36"} : <i3>
    %241 = extui %240 {handshake.bb = 8 : ui32, handshake.name = "extui33"} : <i3> to <i4>
    %242 = constant %244 {handshake.bb = 8 : ui32, handshake.name = "constant9", value = 1 : i4} : <>, <i4>
    %243 = source {handshake.bb = 8 : ui32, handshake.name = "source14"} : <>
    %244 = source {handshake.bb = 8 : ui32, handshake.name = "source15"} : <>
    %245 = addi %241, %242 {handshake.bb = 8 : ui32, handshake.name = "addi12"} : <i4>
    %246:2 = fork [2] %245 {handshake.bb = 8 : ui32, handshake.name = "fork39"} : <i4>
    %247 = trunci %246#0 {handshake.bb = 8 : ui32, handshake.name = "trunci26"} : <i4> to <i3>
    %248 = constant %243 {handshake.bb = 8 : ui32, handshake.name = "constant10", value = 5 : i4} : <>, <i4>
    %249 = cmpi ult, %246#1, %248 {handshake.bb = 8 : ui32, handshake.name = "cmpi3"} : <i4>
    %250:5 = fork [5] %249 {handshake.bb = 8 : ui32, handshake.name = "fork40"} : <i1>
    %trueResult_60, %falseResult_61 = cond_br %250#0, %247 {handshake.bb = 8 : ui32, handshake.name = "cond_br30"} : <i1>, <i3>
    sink %falseResult_61 {handshake.name = "sink12"} : <i3>
    %251 = buffer %falseResult_49, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer33"} : <i32>
    %trueResult_62, %falseResult_63 = cond_br %250#3, %251 {handshake.bb = 8 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    %252 = buffer %falseResult_51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer34"} : <i3>
    %trueResult_64, %falseResult_65 = cond_br %250#2, %252 {handshake.bb = 8 : ui32, handshake.name = "cond_br32"} : <i1>, <i3>
    %253 = buffer %falseResult_53, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer35"} : <i3>
    %trueResult_66, %falseResult_67 = cond_br %250#1, %253 {handshake.bb = 8 : ui32, handshake.name = "cond_br33"} : <i1>, <i3>
    sink %falseResult_67 {handshake.name = "sink13"} : <i3>
    %trueResult_68, %falseResult_69 = cond_br %250#4, %falseResult_59 {handshake.bb = 8 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %254 = extui %falseResult_65 {handshake.bb = 9 : ui32, handshake.name = "extui34"} : <i3> to <i4>
    %255 = constant %258 {handshake.bb = 9 : ui32, handshake.name = "constant33", value = 1 : i4} : <>, <i4>
    %256:2 = fork [2] %falseResult_69 {handshake.bb = 9 : ui32, handshake.name = "fork41"} : <>
    %257 = source {handshake.bb = 9 : ui32, handshake.name = "source16"} : <>
    %258 = source {handshake.bb = 9 : ui32, handshake.name = "source17"} : <>
    %259 = addi %254, %255 {handshake.bb = 9 : ui32, handshake.name = "addi13"} : <i4>
    %260:2 = fork [2] %259 {handshake.bb = 9 : ui32, handshake.name = "fork42"} : <i4>
    %261 = trunci %260#0 {handshake.bb = 9 : ui32, handshake.name = "trunci27"} : <i4> to <i3>
    %262 = constant %257 {handshake.bb = 9 : ui32, handshake.name = "constant34", value = 5 : i4} : <>, <i4>
    %263 = cmpi ult, %260#1, %262 {handshake.bb = 9 : ui32, handshake.name = "cmpi4"} : <i4>
    %264:4 = fork [4] %263 {handshake.bb = 9 : ui32, handshake.name = "fork43"} : <i1>
    %trueResult_70, %falseResult_71 = cond_br %264#0, %261 {handshake.bb = 9 : ui32, handshake.name = "cond_br35"} : <i1>, <i3>
    sink %falseResult_71 {handshake.name = "sink15"} : <i3>
    %trueResult_72, %falseResult_73 = cond_br %264#1, %falseResult_63 {handshake.bb = 9 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    sink %falseResult_73 {handshake.name = "sink16"} : <i32>
    %trueResult_74, %falseResult_75 = cond_br %264#2, %256#1 {handshake.bb = 9 : ui32, handshake.name = "cond_br37"} : <i1>, <>
    %265 = constant %256#0 {handshake.bb = 9 : ui32, handshake.name = "constant35", value = true} : <>, <i1>
    %trueResult_76, %falseResult_77 = cond_br %264#3, %265 {handshake.bb = 9 : ui32, handshake.name = "cond_br38"} : <i1>, <i1>
    sink %trueResult_76 {handshake.name = "sink17"} : <i1>
    %266 = extsi %falseResult_77 {handshake.bb = 9 : ui32, handshake.name = "extsi0"} : <i1> to <i32>
    %267 = mux %index_79 [%217, %266] {handshake.bb = 10 : ui32, handshake.name = "mux20"} : <i1>, [<i32>, <i32>] to <i32>
    %result_78, %index_79 = control_merge [%trueResult_14, %falseResult_75]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %268:2 = fork [2] %result_78 {handshake.bb = 10 : ui32, handshake.name = "fork44"} : <>
    end {handshake.bb = 10 : ui32, handshake.name = "end0"} %267, %memEnd_1, %memEnd, %0#1 : <i32>, <>, <>, <>
  }
}

