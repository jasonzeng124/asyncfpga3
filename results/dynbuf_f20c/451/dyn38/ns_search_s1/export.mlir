module {
  handshake.func @ns_search(%arg0: !handshake.channel<i32>, %arg1: memref<625xi32>, %arg2: memref<625xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["x", "keys", "answer", "keys_start", "answer_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.14285713999999999 : f64, "1" = 1.000000e-01 : f64, "2" = 0.076923077000000006 : f64, "3" = 0.066666666999999999 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [6 : ui32, 4 : ui32], "1" = [4 : ui32, 6 : ui32, 7 : ui32, 3 : ui32], "2" = [3 : ui32, 4 : ui32, 6 : ui32, 7 : ui32, 8 : ui32, 2 : ui32], "3" = [2 : ui32, 3 : ui32, 4 : ui32, 6 : ui32, 7 : ui32, 8 : ui32, 9 : ui32, 1 : ui32]}>, resNames = ["out0", "keys_end", "answer_end", "end"]} {
    %0:3 = fork [3] %arg5 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs, %memEnd = mem_controller[%arg2 : memref<625xi32>] %arg4 (%addressResult_24) %362#1 {connectedBlocks = [5 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller2"} :    (!handshake.channel<i10>) -> !handshake.channel<i32>
    %outputs_0:2, %memEnd_1 = mem_controller[%arg1 : memref<625xi32>] %arg3 (%addressResult, %addressResult_26) %362#0 {connectedBlocks = [4 : i32, 5 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i10>, !handshake.channel<i10>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui12"} : <i1> to <i3>
    %3 = mux %8#0 [%2, %trueResult_70] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i3>, <i3>] to <i3>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i3>
    %5:2 = fork [2] %4 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i3>
    %6 = buffer %trueResult_72, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer129"} : <i32>
    %7 = mux %8#1 [%arg0, %6] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%0#2, %trueResult_74]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %8:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %9:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <>
    %10 = constant %9#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %11 = extui %10 {handshake.bb = 2 : ui32, handshake.name = "extui13"} : <i1> to <i3>
    %12 = buffer %7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %13 = mux %22#2 [%11, %trueResult_60] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i3>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i3>
    %16:2 = fork [2] %15 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i3>
    %17 = mux %22#3 [%12, %trueResult_62] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %18 = buffer %trueResult_64, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer119"} : <i3>
    %19 = mux %22#1 [%5#1, %18] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i3>, <i3>] to <i3>
    %20 = buffer %trueResult_66, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer121"} : <i3>
    %21 = mux %22#0 [%5#0, %20] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i3>, <i3>] to <i3>
    %result_2, %index_3 = control_merge [%9#1, %trueResult_68]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %22:4 = fork [4] %index_3 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i1>
    %23:2 = fork [2] %result_2 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <>
    %24 = buffer %23#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <>
    %25 = constant %24 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %26 = extui %25 {handshake.bb = 3 : ui32, handshake.name = "extui14"} : <i1> to <i3>
    %27 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i32>
    %28 = buffer %19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i3>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i3>
    %30 = buffer %21, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i3>
    %31 = buffer %16#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i3>
    %32 = buffer %23#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <>
    %33 = mux %49#4 [%26, %trueResult_46] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i3>, <i3>] to <i3>
    %34 = buffer %33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i3>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i3>
    %36:2 = fork [2] %35 {handshake.bb = 3 : ui32, handshake.name = "fork7"} : <i3>
    %37 = buffer %27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %38 = mux %49#5 [%37, %trueResult_48] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %39 = buffer %49#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i1>
    %40 = mux %39 [%29, %trueResult_50] {handshake.bb = 3 : ui32, handshake.name = "mux8"} : <i1>, [<i3>, <i3>] to <i3>
    %41 = buffer %30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i3>
    %42 = mux %49#0 [%41, %trueResult_52] {handshake.bb = 3 : ui32, handshake.name = "mux9"} : <i1>, [<i3>, <i3>] to <i3>
    %43 = buffer %49#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i1>
    %44 = buffer %trueResult_54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer108"} : <i3>
    %45 = mux %43 [%31, %44] {handshake.bb = 3 : ui32, handshake.name = "mux10"} : <i1>, [<i3>, <i3>] to <i3>
    %46 = buffer %trueResult_56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer110"} : <i3>
    %47 = mux %49#2 [%16#0, %46] {handshake.bb = 3 : ui32, handshake.name = "mux11"} : <i1>, [<i3>, <i3>] to <i3>
    %48 = buffer %trueResult_58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer111"} : <>
    %result_4, %index_5 = control_merge [%32, %48]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %49:6 = fork [6] %index_5 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i1>
    %50 = buffer %result_4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <>
    %51:2 = fork [2] %50 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <>
    %52 = constant %51#0 {handshake.bb = 3 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %53 = extui %52 {handshake.bb = 4 : ui32, handshake.name = "extui15"} : <i1> to <i3>
    %54 = buffer %38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %56 = buffer %40, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i3>
    %57 = buffer %42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i3>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i3>
    %59 = buffer %45, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i3>
    %60 = buffer %47, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i3>
    %61 = mux %94#6 [%53, %trueResult_28] {handshake.bb = 4 : ui32, handshake.name = "mux12"} : <i1>, [<i3>, <i3>] to <i3>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer27"} : <i3>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer28"} : <i3>
    %64:2 = fork [2] %63 {handshake.bb = 4 : ui32, handshake.name = "fork10"} : <i3>
    %65 = extui %64#0 {handshake.bb = 4 : ui32, handshake.name = "extui16"} : <i3> to <i10>
    %66 = mux %94#7 [%55, %trueResult_30] {handshake.bb = 4 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %67 = buffer %66, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer30"} : <i32>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer31"} : <i32>
    %69:2 = fork [2] %68 {handshake.bb = 4 : ui32, handshake.name = "fork11"} : <i32>
    %70 = buffer %56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer25"} : <i3>
    %71 = buffer %94#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer47"} : <i1>
    %72 = buffer %trueResult_32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer99"} : <i3>
    %73 = mux %71 [%70, %72] {handshake.bb = 4 : ui32, handshake.name = "mux14"} : <i1>, [<i3>, <i3>] to <i3>
    %74 = mux %94#0 [%58, %trueResult_34] {handshake.bb = 4 : ui32, handshake.name = "mux15"} : <i1>, [<i3>, <i3>] to <i3>
    %75 = buffer %74, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer34"} : <i3>
    %76:3 = fork [3] %75 {handshake.bb = 4 : ui32, handshake.name = "fork12"} : <i3>
    %77 = extui %76#0 {handshake.bb = 4 : ui32, handshake.name = "extui17"} : <i3> to <i10>
    %78 = extui %76#2 {handshake.bb = 4 : ui32, handshake.name = "extui18"} : <i3> to <i64>
    %79:5 = fork [5] %78 {handshake.bb = 4 : ui32, handshake.name = "fork13"} : <i64>
    %80 = mux %94#3 [%59, %trueResult_36] {handshake.bb = 4 : ui32, handshake.name = "mux16"} : <i1>, [<i3>, <i3>] to <i3>
    %81 = buffer %60, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer26"} : <i3>
    %82 = mux %94#2 [%81, %trueResult_38] {handshake.bb = 4 : ui32, handshake.name = "mux17"} : <i1>, [<i3>, <i3>] to <i3>
    %83 = buffer %82, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer39"} : <i3>
    %84:3 = fork [3] %83 {handshake.bb = 4 : ui32, handshake.name = "fork14"} : <i3>
    %85 = extui %84#0 {handshake.bb = 4 : ui32, handshake.name = "extui19"} : <i3> to <i10>
    %86 = extui %84#2 {handshake.bb = 4 : ui32, handshake.name = "extui20"} : <i3> to <i64>
    %87:2 = fork [2] %86 {handshake.bb = 4 : ui32, handshake.name = "fork15"} : <i64>
    %88 = mux %94#5 [%36#1, %trueResult_40] {handshake.bb = 4 : ui32, handshake.name = "mux18"} : <i1>, [<i3>, <i3>] to <i3>
    %89 = mux %94#4 [%36#0, %trueResult_42] {handshake.bb = 4 : ui32, handshake.name = "mux19"} : <i1>, [<i3>, <i3>] to <i3>
    %90 = buffer %89, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer44"} : <i3>
    %91:3 = fork [3] %90 {handshake.bb = 4 : ui32, handshake.name = "fork16"} : <i3>
    %92 = extui %91#0 {handshake.bb = 4 : ui32, handshake.name = "extui21"} : <i3> to <i10>
    %93 = extui %91#2 {handshake.bb = 4 : ui32, handshake.name = "extui22"} : <i3> to <i64>
    %result_6, %index_7 = control_merge [%51#1, %trueResult_44]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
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
    %108 = shli %79#0, %107#1 {handshake.bb = 4 : ui32, handshake.name = "shli0"} : <i64>
    %109 = trunci %108 {handshake.bb = 4 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %110 = shli %79#1, %104#1 {handshake.bb = 4 : ui32, handshake.name = "shli1"} : <i64>
    %111 = trunci %110 {handshake.bb = 4 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %112 = addi %109, %111 {handshake.bb = 4 : ui32, handshake.name = "addi14"} : <i10>
    %113 = buffer %77, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer36"} : <i10>
    %114 = buffer %112, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer48"} : <i10>
    %115 = addi %113, %114 {handshake.bb = 4 : ui32, handshake.name = "addi15"} : <i10>
    %116 = shli %79#2, %101#1 {handshake.bb = 4 : ui32, handshake.name = "shli2"} : <i64>
    %117 = trunci %116 {handshake.bb = 4 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %118 = shli %79#3, %96 {handshake.bb = 4 : ui32, handshake.name = "shli3"} : <i64>
    %119 = trunci %118 {handshake.bb = 4 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %120 = shli %79#4, %98 {handshake.bb = 4 : ui32, handshake.name = "shli4"} : <i64>
    %121 = trunci %120 {handshake.bb = 4 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %122 = addi %119, %121 {handshake.bb = 4 : ui32, handshake.name = "addi16"} : <i10>
    %123 = buffer %117, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer50"} : <i10>
    %124 = buffer %122, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer51"} : <i10>
    %125 = addi %123, %124 {handshake.bb = 4 : ui32, handshake.name = "addi17"} : <i10>
    %126 = buffer %115, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer49"} : <i10>
    %127 = buffer %125, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer52"} : <i10>
    %128 = addi %126, %127 {handshake.bb = 4 : ui32, handshake.name = "addi18"} : <i10>
    %129 = shli %87#0, %104#0 {handshake.bb = 4 : ui32, handshake.name = "shli5"} : <i64>
    %130 = trunci %129 {handshake.bb = 4 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %131 = shli %87#1, %101#0 {handshake.bb = 4 : ui32, handshake.name = "shli6"} : <i64>
    %132 = trunci %131 {handshake.bb = 4 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %133 = addi %130, %132 {handshake.bb = 4 : ui32, handshake.name = "addi19"} : <i10>
    %134 = buffer %85, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer41"} : <i10>
    %135 = buffer %133, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer54"} : <i10>
    %136 = addi %134, %135 {handshake.bb = 4 : ui32, handshake.name = "addi20"} : <i10>
    %137 = shli %93, %107#0 {handshake.bb = 4 : ui32, handshake.name = "shli7"} : <i64>
    %138 = trunci %137 {handshake.bb = 4 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %139 = addi %92, %138 {handshake.bb = 4 : ui32, handshake.name = "addi21"} : <i10>
    %140 = buffer %128, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer53"} : <i10>
    %141 = buffer %136, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer55"} : <i10>
    %142 = addi %140, %141 {handshake.bb = 4 : ui32, handshake.name = "addi0"} : <i10>
    %143 = buffer %139, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer56"} : <i10>
    %144 = addi %143, %65 {handshake.bb = 4 : ui32, handshake.name = "addi1"} : <i10>
    %145 = buffer %142, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer57"} : <i10>
    %146 = buffer %144, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer58"} : <i10>
    %147 = addi %145, %146 {handshake.bb = 4 : ui32, handshake.name = "addi2"} : <i10>
    %addressResult, %dataResult = load[%147] %outputs_0#0 {handshake.bb = 4 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %148 = cmpi eq, %dataResult, %69#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi0"} : <i32>
    %149:9 = fork [9] %148 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i1>
    %150 = buffer %73, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer33"} : <i3>
    %151 = buffer %149#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer59"} : <i1>
    %trueResult, %falseResult = cond_br %151, %150 {handshake.bb = 4 : ui32, handshake.name = "cond_br5"} : <i1>, <i3>
    %152 = buffer %80, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer37"} : <i3>
    %153 = buffer %152, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer38"} : <i3>
    %154 = buffer %149#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer60"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %154, %153 {handshake.bb = 4 : ui32, handshake.name = "cond_br6"} : <i1>, <i3>
    %155 = buffer %88, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer42"} : <i3>
    %156 = buffer %155, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer43"} : <i3>
    %157 = buffer %149#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer61"} : <i1>
    %trueResult_10, %falseResult_11 = cond_br %157, %156 {handshake.bb = 4 : ui32, handshake.name = "cond_br7"} : <i1>, <i3>
    %158 = buffer %64#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer29"} : <i3>
    %trueResult_12, %falseResult_13 = cond_br %149#6, %158 {handshake.bb = 4 : ui32, handshake.name = "cond_br8"} : <i1>, <i3>
    %159 = buffer %result_6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer46"} : <>
    %trueResult_14, %falseResult_15 = cond_br %149#8, %159 {handshake.bb = 4 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %160 = buffer %69#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer32"} : <i32>
    %161 = buffer %149#7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer62"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %161, %160 {handshake.bb = 4 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    sink %trueResult_16 {handshake.name = "sink0"} : <i32>
    %162 = buffer %76#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer35"} : <i3>
    %trueResult_18, %falseResult_19 = cond_br %149#0, %162 {handshake.bb = 4 : ui32, handshake.name = "cond_br11"} : <i1>, <i3>
    sink %trueResult_18 {handshake.name = "sink1"} : <i3>
    %163 = buffer %84#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer40"} : <i3>
    %trueResult_20, %falseResult_21 = cond_br %149#2, %163 {handshake.bb = 4 : ui32, handshake.name = "cond_br12"} : <i1>, <i3>
    sink %trueResult_20 {handshake.name = "sink2"} : <i3>
    %164 = buffer %91#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer45"} : <i3>
    %trueResult_22, %falseResult_23 = cond_br %149#4, %164 {handshake.bb = 4 : ui32, handshake.name = "cond_br13"} : <i1>, <i3>
    sink %trueResult_22 {handshake.name = "sink3"} : <i3>
    %165 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer63"} : <i3>
    %166:4 = fork [4] %165 {handshake.bb = 5 : ui32, handshake.name = "fork22"} : <i3>
    %167 = extui %166#0 {handshake.bb = 5 : ui32, handshake.name = "extui23"} : <i3> to <i10>
    %168 = extui %166#1 {handshake.bb = 5 : ui32, handshake.name = "extui24"} : <i3> to <i10>
    %169:4 = fork [4] %trueResult_8 {handshake.bb = 5 : ui32, handshake.name = "fork23"} : <i3>
    %170 = extui %169#0 {handshake.bb = 5 : ui32, handshake.name = "extui25"} : <i3> to <i10>
    %171 = extui %169#1 {handshake.bb = 5 : ui32, handshake.name = "extui26"} : <i3> to <i10>
    %172:4 = fork [4] %trueResult_10 {handshake.bb = 5 : ui32, handshake.name = "fork24"} : <i3>
    %173 = extui %172#0 {handshake.bb = 5 : ui32, handshake.name = "extui27"} : <i3> to <i10>
    %174 = extui %172#1 {handshake.bb = 5 : ui32, handshake.name = "extui28"} : <i3> to <i10>
    %175 = buffer %trueResult_12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer64"} : <i3>
    %176:2 = fork [2] %175 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <i3>
    %177 = extui %176#0 {handshake.bb = 5 : ui32, handshake.name = "extui29"} : <i3> to <i10>
    %178 = buffer %176#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer65"} : <i3>
    %179 = extui %178 {handshake.bb = 5 : ui32, handshake.name = "extui30"} : <i3> to <i10>
    %180 = source {handshake.bb = 5 : ui32, handshake.name = "source5"} : <>
    %181 = constant %180 {handshake.bb = 5 : ui32, handshake.name = "constant19", value = 5 : i64} : <>, <i64>
    %182:2 = fork [2] %181 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i64>
    %183 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %184 = constant %183 {handshake.bb = 5 : ui32, handshake.name = "constant20", value = 6 : i64} : <>, <i64>
    %185:2 = fork [2] %184 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i64>
    %186 = source {handshake.bb = 5 : ui32, handshake.name = "source7"} : <>
    %187 = constant %186 {handshake.bb = 5 : ui32, handshake.name = "constant21", value = 4 : i64} : <>, <i64>
    %188:4 = fork [4] %187 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i64>
    %189 = source {handshake.bb = 5 : ui32, handshake.name = "source8"} : <>
    %190 = constant %189 {handshake.bb = 5 : ui32, handshake.name = "constant22", value = 3 : i64} : <>, <i64>
    %191:4 = fork [4] %190 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <i64>
    %192 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %193 = constant %192 {handshake.bb = 5 : ui32, handshake.name = "constant23", value = 2 : i64} : <>, <i64>
    %194:4 = fork [4] %193 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i64>
    %195 = extui %166#3 {handshake.bb = 5 : ui32, handshake.name = "extui4"} : <i3> to <i64>
    %196:5 = fork [5] %195 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i64>
    %197 = extui %169#3 {handshake.bb = 5 : ui32, handshake.name = "extui5"} : <i3> to <i64>
    %198:2 = fork [2] %197 {handshake.bb = 5 : ui32, handshake.name = "fork32"} : <i64>
    %199 = extui %172#3 {handshake.bb = 5 : ui32, handshake.name = "extui6"} : <i3> to <i64>
    %200 = shli %196#4, %194#3 {handshake.bb = 5 : ui32, handshake.name = "shli8"} : <i64>
    %201 = trunci %200 {handshake.bb = 5 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %202 = shli %196#3, %191#3 {handshake.bb = 5 : ui32, handshake.name = "shli9"} : <i64>
    %203 = trunci %202 {handshake.bb = 5 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %204 = addi %201, %203 {handshake.bb = 5 : ui32, handshake.name = "addi22"} : <i10>
    %205 = buffer %204, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer66"} : <i10>
    %206 = addi %167, %205 {handshake.bb = 5 : ui32, handshake.name = "addi23"} : <i10>
    %207 = shli %196#2, %188#3 {handshake.bb = 5 : ui32, handshake.name = "shli10"} : <i64>
    %208 = trunci %207 {handshake.bb = 5 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %209 = shli %196#1, %182#1 {handshake.bb = 5 : ui32, handshake.name = "shli11"} : <i64>
    %210 = trunci %209 {handshake.bb = 5 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %211 = shli %196#0, %185#1 {handshake.bb = 5 : ui32, handshake.name = "shli12"} : <i64>
    %212 = trunci %211 {handshake.bb = 5 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %213 = addi %210, %212 {handshake.bb = 5 : ui32, handshake.name = "addi24"} : <i10>
    %214 = buffer %213, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer68"} : <i10>
    %215 = addi %208, %214 {handshake.bb = 5 : ui32, handshake.name = "addi25"} : <i10>
    %216 = buffer %206, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer67"} : <i10>
    %217 = buffer %215, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer69"} : <i10>
    %218 = addi %216, %217 {handshake.bb = 5 : ui32, handshake.name = "addi26"} : <i10>
    %219 = shli %198#1, %191#2 {handshake.bb = 5 : ui32, handshake.name = "shli13"} : <i64>
    %220 = trunci %219 {handshake.bb = 5 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %221 = shli %198#0, %188#2 {handshake.bb = 5 : ui32, handshake.name = "shli14"} : <i64>
    %222 = trunci %221 {handshake.bb = 5 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %223 = addi %220, %222 {handshake.bb = 5 : ui32, handshake.name = "addi27"} : <i10>
    %224 = buffer %223, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer71"} : <i10>
    %225 = addi %170, %224 {handshake.bb = 5 : ui32, handshake.name = "addi28"} : <i10>
    %226 = shli %199, %194#2 {handshake.bb = 5 : ui32, handshake.name = "shli15"} : <i64>
    %227 = trunci %226 {handshake.bb = 5 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %228 = addi %173, %227 {handshake.bb = 5 : ui32, handshake.name = "addi29"} : <i10>
    %229 = buffer %218, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer70"} : <i10>
    %230 = buffer %225, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer72"} : <i10>
    %231 = addi %229, %230 {handshake.bb = 5 : ui32, handshake.name = "addi3"} : <i10>
    %232 = buffer %228, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer73"} : <i10>
    %233 = addi %232, %177 {handshake.bb = 5 : ui32, handshake.name = "addi4"} : <i10>
    %234 = buffer %231, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer74"} : <i10>
    %235 = buffer %233, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer75"} : <i10>
    %236 = addi %234, %235 {handshake.bb = 5 : ui32, handshake.name = "addi5"} : <i10>
    %addressResult_24, %dataResult_25 = load[%236] %outputs {handshake.bb = 5 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i10>, <i32>, <i10>, <i32>
    %237 = extui %166#2 {handshake.bb = 5 : ui32, handshake.name = "extui8"} : <i3> to <i64>
    %238:5 = fork [5] %237 {handshake.bb = 5 : ui32, handshake.name = "fork33"} : <i64>
    %239 = extui %169#2 {handshake.bb = 5 : ui32, handshake.name = "extui9"} : <i3> to <i64>
    %240:2 = fork [2] %239 {handshake.bb = 5 : ui32, handshake.name = "fork34"} : <i64>
    %241 = extui %172#2 {handshake.bb = 5 : ui32, handshake.name = "extui10"} : <i3> to <i64>
    %242 = shli %238#4, %194#1 {handshake.bb = 5 : ui32, handshake.name = "shli16"} : <i64>
    %243 = trunci %242 {handshake.bb = 5 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %244 = shli %238#3, %191#1 {handshake.bb = 5 : ui32, handshake.name = "shli17"} : <i64>
    %245 = trunci %244 {handshake.bb = 5 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %246 = addi %243, %245 {handshake.bb = 5 : ui32, handshake.name = "addi30"} : <i10>
    %247 = buffer %246, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer76"} : <i10>
    %248 = addi %168, %247 {handshake.bb = 5 : ui32, handshake.name = "addi31"} : <i10>
    %249 = shli %238#2, %188#1 {handshake.bb = 5 : ui32, handshake.name = "shli18"} : <i64>
    %250 = trunci %249 {handshake.bb = 5 : ui32, handshake.name = "trunci18"} : <i64> to <i10>
    %251 = shli %238#1, %182#0 {handshake.bb = 5 : ui32, handshake.name = "shli19"} : <i64>
    %252 = trunci %251 {handshake.bb = 5 : ui32, handshake.name = "trunci19"} : <i64> to <i10>
    %253 = shli %238#0, %185#0 {handshake.bb = 5 : ui32, handshake.name = "shli20"} : <i64>
    %254 = trunci %253 {handshake.bb = 5 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %255 = addi %252, %254 {handshake.bb = 5 : ui32, handshake.name = "addi32"} : <i10>
    %256 = buffer %255, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer78"} : <i10>
    %257 = addi %250, %256 {handshake.bb = 5 : ui32, handshake.name = "addi33"} : <i10>
    %258 = buffer %248, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer77"} : <i10>
    %259 = buffer %257, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer79"} : <i10>
    %260 = addi %258, %259 {handshake.bb = 5 : ui32, handshake.name = "addi34"} : <i10>
    %261 = shli %240#1, %191#0 {handshake.bb = 5 : ui32, handshake.name = "shli21"} : <i64>
    %262 = trunci %261 {handshake.bb = 5 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %263 = shli %240#0, %188#0 {handshake.bb = 5 : ui32, handshake.name = "shli22"} : <i64>
    %264 = trunci %263 {handshake.bb = 5 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %265 = addi %262, %264 {handshake.bb = 5 : ui32, handshake.name = "addi35"} : <i10>
    %266 = buffer %265, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer81"} : <i10>
    %267 = addi %171, %266 {handshake.bb = 5 : ui32, handshake.name = "addi36"} : <i10>
    %268 = shli %241, %194#0 {handshake.bb = 5 : ui32, handshake.name = "shli23"} : <i64>
    %269 = trunci %268 {handshake.bb = 5 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %270 = addi %174, %269 {handshake.bb = 5 : ui32, handshake.name = "addi37"} : <i10>
    %271 = buffer %260, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer80"} : <i10>
    %272 = buffer %267, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer82"} : <i10>
    %273 = addi %271, %272 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i10>
    %274 = buffer %270, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer83"} : <i10>
    %275 = addi %274, %179 {handshake.bb = 5 : ui32, handshake.name = "addi7"} : <i10>
    %276 = buffer %273, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer84"} : <i10>
    %277 = buffer %275, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer85"} : <i10>
    %278 = addi %276, %277 {handshake.bb = 5 : ui32, handshake.name = "addi8"} : <i10>
    %addressResult_26, %dataResult_27 = load[%278] %outputs_0#1 {handshake.bb = 5 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %279 = addi %dataResult_25, %dataResult_27 {handshake.bb = 5 : ui32, handshake.name = "addi9"} : <i32>
    %280 = extui %falseResult_13 {handshake.bb = 6 : ui32, handshake.name = "extui31"} : <i3> to <i4>
    %281 = constant %283 {handshake.bb = 6 : ui32, handshake.name = "constant5", value = 1 : i4} : <>, <i4>
    %282 = source {handshake.bb = 6 : ui32, handshake.name = "source10"} : <>
    %283 = source {handshake.bb = 6 : ui32, handshake.name = "source11"} : <>
    %284 = buffer %280, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer89"} : <i4>
    %285 = addi %284, %281 {handshake.bb = 6 : ui32, handshake.name = "addi10"} : <i4>
    %286:2 = fork [2] %285 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i4>
    %287 = trunci %286#0 {handshake.bb = 6 : ui32, handshake.name = "trunci24"} : <i4> to <i3>
    %288 = constant %282 {handshake.bb = 6 : ui32, handshake.name = "constant6", value = 5 : i4} : <>, <i4>
    %289 = buffer %286#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer91"} : <i4>
    %290 = cmpi ult, %289, %288 {handshake.bb = 6 : ui32, handshake.name = "cmpi1"} : <i4>
    %291 = buffer %290, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer93"} : <i1>
    %292:9 = fork [9] %291 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i1>
    %293 = buffer %287, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer92"} : <i3>
    %trueResult_28, %falseResult_29 = cond_br %292#0, %293 {handshake.bb = 6 : ui32, handshake.name = "cond_br14"} : <i1>, <i3>
    sink %falseResult_29 {handshake.name = "sink6"} : <i3>
    %trueResult_30, %falseResult_31 = cond_br %292#7, %falseResult_17 {handshake.bb = 6 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %trueResult_32, %falseResult_33 = cond_br %292#2, %falseResult {handshake.bb = 6 : ui32, handshake.name = "cond_br16"} : <i1>, <i3>
    %294 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer86"} : <i3>
    %295 = buffer %292#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer94"} : <i1>
    %trueResult_34, %falseResult_35 = cond_br %295, %294 {handshake.bb = 6 : ui32, handshake.name = "cond_br17"} : <i1>, <i3>
    %296 = buffer %292#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer96"} : <i1>
    %trueResult_36, %falseResult_37 = cond_br %296, %falseResult_9 {handshake.bb = 6 : ui32, handshake.name = "cond_br18"} : <i1>, <i3>
    %297 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer87"} : <i3>
    %298 = buffer %292#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer95"} : <i1>
    %trueResult_38, %falseResult_39 = cond_br %298, %297 {handshake.bb = 6 : ui32, handshake.name = "cond_br19"} : <i1>, <i3>
    %trueResult_40, %falseResult_41 = cond_br %292#6, %falseResult_11 {handshake.bb = 6 : ui32, handshake.name = "cond_br20"} : <i1>, <i3>
    %299 = buffer %falseResult_23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer88"} : <i3>
    %trueResult_42, %falseResult_43 = cond_br %292#5, %299 {handshake.bb = 6 : ui32, handshake.name = "cond_br21"} : <i1>, <i3>
    sink %falseResult_43 {handshake.name = "sink7"} : <i3>
    %300 = buffer %falseResult_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer90"} : <>
    %301 = buffer %292#8, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer97"} : <i1>
    %trueResult_44, %falseResult_45 = cond_br %301, %300 {handshake.bb = 6 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %302 = buffer %falseResult_31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer98"} : <i32>
    %303 = buffer %falseResult_33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer100"} : <i3>
    %304 = buffer %falseResult_41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer101"} : <i3>
    %305 = extui %304 {handshake.bb = 7 : ui32, handshake.name = "extui32"} : <i3> to <i4>
    %306 = constant %308 {handshake.bb = 7 : ui32, handshake.name = "constant7", value = 1 : i4} : <>, <i4>
    %307 = source {handshake.bb = 7 : ui32, handshake.name = "source12"} : <>
    %308 = source {handshake.bb = 7 : ui32, handshake.name = "source13"} : <>
    %309 = addi %305, %306 {handshake.bb = 7 : ui32, handshake.name = "addi11"} : <i4>
    %310:2 = fork [2] %309 {handshake.bb = 7 : ui32, handshake.name = "fork37"} : <i4>
    %311 = buffer %310#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer102"} : <i4>
    %312 = trunci %311 {handshake.bb = 7 : ui32, handshake.name = "trunci25"} : <i4> to <i3>
    %313 = constant %307 {handshake.bb = 7 : ui32, handshake.name = "constant8", value = 5 : i4} : <>, <i4>
    %314 = cmpi ult, %310#1, %313 {handshake.bb = 7 : ui32, handshake.name = "cmpi2"} : <i4>
    %315:7 = fork [7] %314 {handshake.bb = 7 : ui32, handshake.name = "fork38"} : <i1>
    %316 = buffer %315#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer103"} : <i1>
    %trueResult_46, %falseResult_47 = cond_br %316, %312 {handshake.bb = 7 : ui32, handshake.name = "cond_br23"} : <i1>, <i3>
    sink %falseResult_47 {handshake.name = "sink9"} : <i3>
    %317 = buffer %315#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer106"} : <i1>
    %trueResult_48, %falseResult_49 = cond_br %317, %302 {handshake.bb = 7 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    %318 = buffer %315#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer105"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %318, %303 {handshake.bb = 7 : ui32, handshake.name = "cond_br25"} : <i1>, <i3>
    %319 = buffer %315#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer104"} : <i1>
    %trueResult_52, %falseResult_53 = cond_br %319, %falseResult_35 {handshake.bb = 7 : ui32, handshake.name = "cond_br26"} : <i1>, <i3>
    %trueResult_54, %falseResult_55 = cond_br %315#4, %falseResult_37 {handshake.bb = 7 : ui32, handshake.name = "cond_br27"} : <i1>, <i3>
    %trueResult_56, %falseResult_57 = cond_br %315#3, %falseResult_39 {handshake.bb = 7 : ui32, handshake.name = "cond_br28"} : <i1>, <i3>
    sink %falseResult_57 {handshake.name = "sink10"} : <i3>
    %trueResult_58, %falseResult_59 = cond_br %315#6, %falseResult_45 {handshake.bb = 7 : ui32, handshake.name = "cond_br29"} : <i1>, <>
    %320 = buffer %falseResult_53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer107"} : <i3>
    %321 = buffer %falseResult_55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer109"} : <i3>
    %322 = extui %321 {handshake.bb = 8 : ui32, handshake.name = "extui33"} : <i3> to <i4>
    %323 = constant %325 {handshake.bb = 8 : ui32, handshake.name = "constant9", value = 1 : i4} : <>, <i4>
    %324 = source {handshake.bb = 8 : ui32, handshake.name = "source14"} : <>
    %325 = source {handshake.bb = 8 : ui32, handshake.name = "source15"} : <>
    %326 = addi %322, %323 {handshake.bb = 8 : ui32, handshake.name = "addi12"} : <i4>
    %327 = buffer %326, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer114"} : <i4>
    %328:2 = fork [2] %327 {handshake.bb = 8 : ui32, handshake.name = "fork39"} : <i4>
    %329 = buffer %328#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer115"} : <i4>
    %330 = trunci %329 {handshake.bb = 8 : ui32, handshake.name = "trunci26"} : <i4> to <i3>
    %331 = constant %324 {handshake.bb = 8 : ui32, handshake.name = "constant10", value = 5 : i4} : <>, <i4>
    %332 = cmpi ult, %328#1, %331 {handshake.bb = 8 : ui32, handshake.name = "cmpi3"} : <i4>
    %333:5 = fork [5] %332 {handshake.bb = 8 : ui32, handshake.name = "fork40"} : <i1>
    %334 = buffer %333#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer116"} : <i1>
    %trueResult_60, %falseResult_61 = cond_br %334, %330 {handshake.bb = 8 : ui32, handshake.name = "cond_br30"} : <i1>, <i3>
    sink %falseResult_61 {handshake.name = "sink12"} : <i3>
    %335 = buffer %falseResult_49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer112"} : <i32>
    %336 = buffer %333#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer117"} : <i1>
    %trueResult_62, %falseResult_63 = cond_br %336, %335 {handshake.bb = 8 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    %trueResult_64, %falseResult_65 = cond_br %333#2, %falseResult_51 {handshake.bb = 8 : ui32, handshake.name = "cond_br32"} : <i1>, <i3>
    %trueResult_66, %falseResult_67 = cond_br %333#1, %320 {handshake.bb = 8 : ui32, handshake.name = "cond_br33"} : <i1>, <i3>
    sink %falseResult_67 {handshake.name = "sink13"} : <i3>
    %337 = buffer %falseResult_59, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer113"} : <>
    %338 = buffer %333#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer118"} : <i1>
    %trueResult_68, %falseResult_69 = cond_br %338, %337 {handshake.bb = 8 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %339 = buffer %falseResult_65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer120"} : <i3>
    %340 = extui %339 {handshake.bb = 9 : ui32, handshake.name = "extui34"} : <i3> to <i4>
    %341 = constant %345 {handshake.bb = 9 : ui32, handshake.name = "constant33", value = 1 : i4} : <>, <i4>
    %342 = buffer %falseResult_69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer123"} : <>
    %343:2 = fork [2] %342 {handshake.bb = 9 : ui32, handshake.name = "fork41"} : <>
    %344 = source {handshake.bb = 9 : ui32, handshake.name = "source16"} : <>
    %345 = source {handshake.bb = 9 : ui32, handshake.name = "source17"} : <>
    %346 = buffer %340, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer122"} : <i4>
    %347 = addi %346, %341 {handshake.bb = 9 : ui32, handshake.name = "addi13"} : <i4>
    %348:2 = fork [2] %347 {handshake.bb = 9 : ui32, handshake.name = "fork42"} : <i4>
    %349 = buffer %348#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer124"} : <i4>
    %350 = trunci %349 {handshake.bb = 9 : ui32, handshake.name = "trunci27"} : <i4> to <i3>
    %351 = constant %344 {handshake.bb = 9 : ui32, handshake.name = "constant34", value = 5 : i4} : <>, <i4>
    %352 = cmpi ult, %348#1, %351 {handshake.bb = 9 : ui32, handshake.name = "cmpi4"} : <i4>
    %353:4 = fork [4] %352 {handshake.bb = 9 : ui32, handshake.name = "fork43"} : <i1>
    %354 = buffer %353#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer125"} : <i1>
    %trueResult_70, %falseResult_71 = cond_br %354, %350 {handshake.bb = 9 : ui32, handshake.name = "cond_br35"} : <i1>, <i3>
    sink %falseResult_71 {handshake.name = "sink15"} : <i3>
    %355 = buffer %353#1, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer126"} : <i1>
    %trueResult_72, %falseResult_73 = cond_br %355, %falseResult_63 {handshake.bb = 9 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    sink %falseResult_73 {handshake.name = "sink16"} : <i32>
    %356 = buffer %353#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer127"} : <i1>
    %trueResult_74, %falseResult_75 = cond_br %356, %343#1 {handshake.bb = 9 : ui32, handshake.name = "cond_br37"} : <i1>, <>
    %357 = constant %343#0 {handshake.bb = 9 : ui32, handshake.name = "constant35", value = true} : <>, <i1>
    %358 = buffer %353#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer128"} : <i1>
    %trueResult_76, %falseResult_77 = cond_br %358, %357 {handshake.bb = 9 : ui32, handshake.name = "cond_br38"} : <i1>, <i1>
    sink %trueResult_76 {handshake.name = "sink17"} : <i1>
    %359 = buffer %falseResult_77, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer130"} : <i1>
    %360 = extsi %359 {handshake.bb = 9 : ui32, handshake.name = "extsi0"} : <i1> to <i32>
    %361 = mux %index_79 [%279, %360] {handshake.bb = 10 : ui32, handshake.name = "mux20"} : <i1>, [<i32>, <i32>] to <i32>
    %result_78, %index_79 = control_merge [%trueResult_14, %falseResult_75]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %362:2 = fork [2] %result_78 {handshake.bb = 10 : ui32, handshake.name = "fork44"} : <>
    end {handshake.bb = 10 : ui32, handshake.name = "end0"} %361, %memEnd_1, %memEnd, %0#1 : <i32>, <>, <>, <>
  }
}

