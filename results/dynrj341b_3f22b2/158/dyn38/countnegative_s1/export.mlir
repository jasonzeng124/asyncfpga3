module {
  handshake.func @countnegative(%arg0: memref<400xi32>, %arg1: memref<4xi32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["Array", "result", "Array_start", "result_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["Array_end", "result_end", "end"]} {
    %0:3 = fork [3] %arg4 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg1 : memref<4xi32>] %arg3 (%151, %addressResult_29, %dataResult_30, %addressResult_31, %dataResult_32, %addressResult_33, %dataResult_34, %addressResult_35, %dataResult_36) %150#5 {connectedBlocks = [4 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "10": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "9": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller2"} :    (!handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>) -> ()
    %outputs, %memEnd_0 = mem_controller[%arg0 : memref<400xi32>] %arg2 (%addressResult) %150#4 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i9>) -> !handshake.channel<i32>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2:2 = fork [2] %1 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i1>
    %3 = extui %2#1 {handshake.bb = 0 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %4:4 = fork [4] %3 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i32>
    %5 = extui %2#0 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i1> to <i5>
    %6 = buffer %trueResult_17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i32>
    %7 = mux %18#1 [%4#0, %6] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %8 = mux %18#2 [%4#1, %trueResult_19] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %9 = buffer %trueResult_21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer68"} : <i5>
    %10 = mux %18#0 [%5, %9] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i5>, <i5>] to <i5>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i5>
    %12:2 = fork [2] %11 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i5>
    %13 = buffer %trueResult_23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer69"} : <i32>
    %14 = mux %18#3 [%4#2, %13] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %15 = mux %18#4 [%4#3, %trueResult_25] {handshake.bb = 1 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %16 = buffer %trueResult_27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer70"} : <>
    %result, %index = control_merge [%0#2, %16]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %17 = buffer %index, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i1>
    %18:5 = fork [5] %17 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %19 = buffer %result, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <>
    %20:2 = fork [2] %19 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %21 = buffer %8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i32>
    %22 = constant %20#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %23 = extui %22 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i1> to <i5>
    %24 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i32>
    %25 = buffer %67#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i1>
    %26 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer40"} : <i32>
    %27 = buffer %7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer52"} : <i32>
    %28 = mux %25 [%27, %26] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer0"} : <i32>
    %30:2 = fork [2] %29 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %31 = buffer %67#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i1>
    %32 = buffer %trueResult_3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer41"} : <i32>
    %33 = buffer %21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer53"} : <i32>
    %34 = mux %31 [%33, %32] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <i32>
    %36:2 = fork [2] %35 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i32>
    %37 = buffer %67#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i1>
    %38 = buffer %trueResult_5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer42"} : <i5>
    %39 = mux %37 [%23, %38] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i5>, <i5>] to <i5>
    %40:2 = fork [2] %39 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i5>
    %41 = buffer %40#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i5>
    %42 = extui %41 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i5> to <i9>
    %43 = extui %40#1 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i5> to <i6>
    %44 = constant %70#0 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i6} : <>, <i6>
    %45 = buffer %67#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i1>
    %46 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer54"} : <i32>
    %47 = mux %45 [%46, %trueResult_7] {handshake.bb = 2 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i32>
    %49:2 = fork [2] %48 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i32>
    %50 = buffer %67#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i1>
    %51 = buffer %trueResult_9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer43"} : <i32>
    %52 = mux %50 [%24, %51] {handshake.bb = 2 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i32>
    %54:2 = fork [2] %53 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %55 = buffer %67#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i1>
    %56 = buffer %trueResult_11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer44"} : <i5>
    %57 = mux %55 [%12#1, %56] {handshake.bb = 2 : ui32, handshake.name = "mux10"} : <i1>, [<i5>, <i5>] to <i5>
    %58 = buffer %67#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i1>
    %59 = buffer %trueResult_13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer45"} : <i5>
    %60 = buffer %12#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer55"} : <i5>
    %61 = mux %58 [%60, %59] {handshake.bb = 2 : ui32, handshake.name = "mux11"} : <i1>, [<i5>, <i5>] to <i5>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i5>
    %63:2 = fork [2] %62 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i5>
    %64 = extui %63#1 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i5> to <i64>
    %65:2 = fork [2] %64 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %66 = buffer %trueResult_15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer46"} : <>
    %result_1, %index_2 = control_merge [%20#1, %66]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %67:7 = fork [7] %index_2 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i1>
    %68 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %69 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %70:2 = fork [2] %69 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <>
    %71 = buffer %70#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <>
    %72 = constant %71 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 1 : i32} : <>, <i32>
    %73 = buffer %72, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i32>
    %74:2 = fork [2] %73 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i32>
    %75 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %76 = constant %75 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = -1 : i32} : <>, <i32>
    %77 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %78 = constant %77 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 4 : i64} : <>, <i64>
    %79 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %80 = constant %79 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 2 : i64} : <>, <i64>
    %81 = buffer %65#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i64>
    %82 = shli %81, %80 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %83 = trunci %82 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i9>
    %84 = buffer %65#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i64>
    %85 = shli %84, %78 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %86 = trunci %85 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i9>
    %87 = buffer %83, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i9>
    %88 = buffer %86, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i9>
    %89 = addi %87, %88 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i9>
    %90 = addi %89, %42 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i9>
    %91 = buffer %90, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i9>
    %addressResult, %dataResult = load[%91] %outputs {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i9>, <i32>, <i9>, <i32>
    %92 = buffer %dataResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i32>
    %93:3 = fork [3] %92 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i32>
    %94 = cmpi sgt, %93#0, %76 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i32>
    %95 = buffer %94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i1>
    %96:4 = fork [4] %95 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i1>
    %97 = buffer %93#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i32>
    %98 = addi %49#1, %97 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %99 = addi %36#1, %74#1 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %100 = buffer %54#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %101 = addi %100, %93#2 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i32>
    %102 = addi %30#1, %74#0 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i32>
    %103 = buffer %54#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i32>
    %104 = buffer %101, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <i32>
    %105 = select %96#3[%103, %104] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %106 = buffer %98, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i32>
    %107 = select %96#2[%106, %49#0] {handshake.bb = 2 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %108 = select %96#1[%99, %36#0] {handshake.bb = 2 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %109 = select %96#0[%30#0, %102] {handshake.bb = 2 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %110 = addi %43, %44 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i6>
    %111:2 = fork [2] %110 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i6>
    %112 = buffer %111#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer31"} : <i6>
    %113 = trunci %112 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i6> to <i5>
    %114 = constant %68 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 20 : i6} : <>, <i6>
    %115 = buffer %111#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer32"} : <i6>
    %116 = cmpi ult, %115, %114 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i6>
    %117 = buffer %116, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer33"} : <i1>
    %118:8 = fork [8] %117 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <i1>
    %119 = buffer %118#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer36"} : <i1>
    %trueResult, %falseResult = cond_br %119, %109 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    %120 = buffer %118#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer37"} : <i1>
    %trueResult_3, %falseResult_4 = cond_br %120, %108 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %121 = buffer %118#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer34"} : <i1>
    %trueResult_5, %falseResult_6 = cond_br %121, %113 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i5>
    sink %falseResult_6 {handshake.name = "sink0"} : <i5>
    %122 = buffer %107, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <i32>
    %123 = buffer %118#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer38"} : <i1>
    %trueResult_7, %falseResult_8 = cond_br %123, %122 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %124 = buffer %118#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer39"} : <i1>
    %trueResult_9, %falseResult_10 = cond_br %124, %105 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %125 = buffer %57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i5>
    %trueResult_11, %falseResult_12 = cond_br %118#2, %125 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i5>
    %126 = buffer %63#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i5>
    %127 = buffer %118#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer35"} : <i1>
    %trueResult_13, %falseResult_14 = cond_br %127, %126 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <i5>
    sink %falseResult_14 {handshake.name = "sink1"} : <i5>
    %128 = buffer %result_1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <>
    %trueResult_15, %falseResult_16 = cond_br %118#7, %128 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %129 = buffer %falseResult_10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer58"} : <i32>
    %130 = buffer %falseResult_4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer57"} : <i32>
    %131 = buffer %falseResult, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer56"} : <i32>
    %132 = extui %falseResult_12 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i5> to <i6>
    %133 = constant %135 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 1 : i6} : <>, <i6>
    %134 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %135 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %136 = buffer %132, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer62"} : <i6>
    %137 = addi %136, %133 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i6>
    %138 = buffer %137, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer63"} : <i6>
    %139:2 = fork [2] %138 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i6>
    %140 = trunci %139#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i6> to <i5>
    %141 = constant %134 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = 20 : i6} : <>, <i6>
    %142 = cmpi ult, %139#1, %141 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i6>
    %143 = buffer %142, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer64"} : <i1>
    %144:6 = fork [6] %143 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i1>
    %145 = buffer %131, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer61"} : <i32>
    %trueResult_17, %falseResult_18 = cond_br %144#1, %145 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    %146 = buffer %130, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer60"} : <i32>
    %trueResult_19, %falseResult_20 = cond_br %144#2, %146 {handshake.bb = 3 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_21, %falseResult_22 = cond_br %144#0, %140 {handshake.bb = 3 : ui32, handshake.name = "cond_br12"} : <i1>, <i5>
    sink %falseResult_22 {handshake.name = "sink3"} : <i5>
    %147 = buffer %144#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer65"} : <i1>
    %trueResult_23, %falseResult_24 = cond_br %147, %falseResult_8 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %148 = buffer %129, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer59"} : <i32>
    %149 = buffer %144#4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer66"} : <i1>
    %trueResult_25, %falseResult_26 = cond_br %149, %148 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_27, %falseResult_28 = cond_br %144#5, %falseResult_16 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %150:7 = fork [7] %falseResult_28 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <>
    %151 = constant %150#6 {handshake.bb = 4 : ui32, handshake.name = "constant2", value = 4 : i32} : <>, <i32>
    %152 = constant %150#0 {handshake.bb = 4 : ui32, handshake.name = "constant9", value = 0 : i2} : <>, <i2>
    %addressResult_29, %dataResult_30 = store[%152] %falseResult_24 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i2>, <i32>, <i2>, <i32>
    %153 = constant %150#1 {handshake.bb = 4 : ui32, handshake.name = "constant10", value = 1 : i2} : <>, <i2>
    %addressResult_31, %dataResult_32 = store[%153] %falseResult_20 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store2"} : <i2>, <i32>, <i2>, <i32>
    %154 = constant %150#3 {handshake.bb = 4 : ui32, handshake.name = "constant23", value = -2 : i2} : <>, <i2>
    %addressResult_33, %dataResult_34 = store[%154] %falseResult_26 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i2>, <i32>, <i2>, <i32>
    %155 = constant %150#2 {handshake.bb = 4 : ui32, handshake.name = "constant24", value = -1 : i2} : <>, <i2>
    %addressResult_35, %dataResult_36 = store[%155] %falseResult_18 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store4"} : <i2>, <i32>, <i2>, <i32>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd_0, %memEnd, %0#1 : <>, <>, <>
  }
}

