module {
  handshake.func @countnegative(%arg0: memref<400xi32>, %arg1: memref<4xi32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["Array", "result", "Array_start", "result_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.33333332999999998 : f64, "1" = 0.16666666999999999 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["Array_end", "result_end", "end"]} {
    %0:3 = fork [3] %arg4 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg1 : memref<4xi32>] %arg3 (%155, %addressResult_29, %dataResult_30, %addressResult_31, %dataResult_32, %addressResult_33, %dataResult_34, %addressResult_35, %dataResult_36) %154#5 {connectedBlocks = [4 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "10": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "9": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller2"} :    (!handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>) -> ()
    %outputs, %memEnd_0 = mem_controller[%arg0 : memref<400xi32>] %arg2 (%addressResult) %154#4 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i9>) -> !handshake.channel<i32>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2:2 = fork [2] %1 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i1>
    %3 = extui %2#1 {handshake.bb = 0 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %4:4 = fork [4] %3 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i32>
    %5 = extui %2#0 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i1> to <i5>
    %6 = buffer %18#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %7 = mux %6 [%4#0, %trueResult_17] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %8 = buffer %18#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %9 = mux %8 [%4#1, %trueResult_19] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %10 = mux %18#0 [%5, %trueResult_21] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i5>, <i5>] to <i5>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i5>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i5>
    %13:2 = fork [2] %12 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i5>
    %14 = buffer %18#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %15 = mux %14 [%4#2, %trueResult_23] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %16 = buffer %18#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %17 = mux %16 [%4#3, %trueResult_25] {handshake.bb = 1 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%0#2, %trueResult_27]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %18:5 = fork [5] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %19:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %20 = buffer %7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %21 = buffer %9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %22 = buffer %21, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %23 = constant %19#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %24 = extui %23 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i1> to <i5>
    %25 = buffer %15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %26 = buffer %25, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %27 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %28 = buffer %20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %29 = buffer %68#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer33"} : <i1>
    %30 = mux %29 [%28, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %31 = buffer %30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i32>
    %33:2 = fork [2] %32 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %34 = buffer %68#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer34"} : <i1>
    %35 = mux %34 [%22, %trueResult_3] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %36 = buffer %35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i32>
    %37 = buffer %36, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i32>
    %38:2 = fork [2] %37 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i32>
    %39 = buffer %trueResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer61"} : <i5>
    %40 = mux %68#2 [%24, %39] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i5>, <i5>] to <i5>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i5>
    %42:2 = fork [2] %41 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i5>
    %43 = buffer %42#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i5>
    %44 = extui %43 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i5> to <i9>
    %45 = extui %42#1 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i5> to <i6>
    %46 = constant %71#0 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i6} : <>, <i6>
    %47 = buffer %68#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer35"} : <i1>
    %48 = mux %47 [%26, %trueResult_7] {handshake.bb = 2 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i32>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i32>
    %51:2 = fork [2] %50 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i32>
    %52 = buffer %27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i32>
    %53 = buffer %68#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer36"} : <i1>
    %54 = mux %53 [%52, %trueResult_9] {handshake.bb = 2 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i32>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i32>
    %57:2 = fork [2] %56 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %58 = buffer %68#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer32"} : <i1>
    %59 = mux %58 [%13#1, %trueResult_11] {handshake.bb = 2 : ui32, handshake.name = "mux10"} : <i1>, [<i5>, <i5>] to <i5>
    %60 = buffer %68#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer31"} : <i1>
    %61 = buffer %trueResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer62"} : <i5>
    %62 = mux %60 [%13#0, %61] {handshake.bb = 2 : ui32, handshake.name = "mux11"} : <i1>, [<i5>, <i5>] to <i5>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i5>
    %64 = buffer %63, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <i5>
    %65:2 = fork [2] %64 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i5>
    %66 = extui %65#1 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i5> to <i64>
    %67:2 = fork [2] %66 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %result_1, %index_2 = control_merge [%19#1, %trueResult_15]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %68:7 = fork [7] %index_2 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i1>
    %69 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %70 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %71:2 = fork [2] %70 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <>
    %72 = buffer %71#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer37"} : <>
    %73 = constant %72 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 1 : i32} : <>, <i32>
    %74:2 = fork [2] %73 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i32>
    %75 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %76 = constant %75 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = -1 : i32} : <>, <i32>
    %77 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %78 = constant %77 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 4 : i64} : <>, <i64>
    %79 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %80 = constant %79 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 2 : i64} : <>, <i64>
    %81 = shli %67#0, %80 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %82 = trunci %81 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i9>
    %83 = shli %67#1, %78 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %84 = trunci %83 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i9>
    %85 = addi %82, %84 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i9>
    %86 = buffer %85, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer39"} : <i9>
    %87 = addi %86, %44 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i9>
    %addressResult, %dataResult = load[%87] %outputs {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i9>, <i32>, <i9>, <i32>
    %88:3 = fork [3] %dataResult {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i32>
    %89 = cmpi sgt, %88#0, %76 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i32>
    %90 = buffer %89, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer40"} : <i1>
    %91:4 = fork [4] %90 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i1>
    %92 = addi %51#1, %88#1 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %93 = buffer %74#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer38"} : <i32>
    %94 = addi %38#1, %93 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %95 = addi %57#1, %88#2 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i32>
    %96 = addi %33#1, %74#0 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i32>
    %97 = buffer %95, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer43"} : <i32>
    %98 = select %91#3[%57#0, %97] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %99 = buffer %51#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i32>
    %100 = buffer %92, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer41"} : <i32>
    %101 = select %91#2[%100, %99] {handshake.bb = 2 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %102 = buffer %94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer42"} : <i32>
    %103 = select %91#1[%102, %38#0] {handshake.bb = 2 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %104 = buffer %96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer44"} : <i32>
    %105 = select %91#0[%33#0, %104] {handshake.bb = 2 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %106 = buffer %45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i6>
    %107 = addi %106, %46 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i6>
    %108 = buffer %107, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer49"} : <i6>
    %109:2 = fork [2] %108 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i6>
    %110 = trunci %109#0 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i6> to <i5>
    %111 = constant %69 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 20 : i6} : <>, <i6>
    %112 = cmpi ult, %109#1, %111 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i6>
    %113 = buffer %112, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer50"} : <i1>
    %114:8 = fork [8] %113 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <i1>
    %115 = buffer %105, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer48"} : <i32>
    %116 = buffer %114#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer52"} : <i1>
    %117 = buffer %116, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer53"} : <i1>
    %trueResult, %falseResult = cond_br %117, %115 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    %118 = buffer %103, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer47"} : <i32>
    %119 = buffer %114#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer54"} : <i1>
    %120 = buffer %119, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer55"} : <i1>
    %trueResult_3, %falseResult_4 = cond_br %120, %118 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %trueResult_5, %falseResult_6 = cond_br %114#0, %110 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i5>
    sink %falseResult_6 {handshake.name = "sink0"} : <i5>
    %121 = buffer %101, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer46"} : <i32>
    %122 = buffer %114#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer56"} : <i1>
    %123 = buffer %122, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer57"} : <i1>
    %trueResult_7, %falseResult_8 = cond_br %123, %121 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %124 = buffer %98, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer45"} : <i32>
    %125 = buffer %114#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer58"} : <i1>
    %126 = buffer %125, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer59"} : <i1>
    %trueResult_9, %falseResult_10 = cond_br %126, %124 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %127 = buffer %59, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i5>
    %128 = buffer %127, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i5>
    %129 = buffer %114#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer51"} : <i1>
    %trueResult_11, %falseResult_12 = cond_br %129, %128 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i5>
    %trueResult_13, %falseResult_14 = cond_br %114#1, %65#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <i5>
    sink %falseResult_14 {handshake.name = "sink1"} : <i5>
    %130 = buffer %result_1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <>
    %131 = buffer %114#7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer60"} : <i1>
    %trueResult_15, %falseResult_16 = cond_br %131, %130 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %132 = buffer %falseResult_12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer67"} : <i5>
    %133 = extui %132 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i5> to <i6>
    %134 = constant %136 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 1 : i6} : <>, <i6>
    %135 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %136 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %137 = addi %133, %134 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i6>
    %138 = buffer %137, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer68"} : <i6>
    %139:2 = fork [2] %138 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i6>
    %140 = trunci %139#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i6> to <i5>
    %141 = constant %135 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = 20 : i6} : <>, <i6>
    %142 = cmpi ult, %139#1, %141 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i6>
    %143 = buffer %142, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer70"} : <i1>
    %144:6 = fork [6] %143 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i1>
    %145 = buffer %falseResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer66"} : <i32>
    %146 = buffer %144#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer71"} : <i1>
    %trueResult_17, %falseResult_18 = cond_br %146, %145 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    %147 = buffer %falseResult_4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer65"} : <i32>
    %148 = buffer %144#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer72"} : <i1>
    %trueResult_19, %falseResult_20 = cond_br %148, %147 {handshake.bb = 3 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %149 = buffer %140, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer69"} : <i5>
    %trueResult_21, %falseResult_22 = cond_br %144#0, %149 {handshake.bb = 3 : ui32, handshake.name = "cond_br12"} : <i1>, <i5>
    sink %falseResult_22 {handshake.name = "sink3"} : <i5>
    %150 = buffer %falseResult_8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer64"} : <i32>
    %151 = buffer %144#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer73"} : <i1>
    %trueResult_23, %falseResult_24 = cond_br %151, %150 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %152 = buffer %falseResult_10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer63"} : <i32>
    %153 = buffer %144#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer74"} : <i1>
    %trueResult_25, %falseResult_26 = cond_br %153, %152 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_27, %falseResult_28 = cond_br %144#5, %falseResult_16 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %154:7 = fork [7] %falseResult_28 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <>
    %155 = constant %154#6 {handshake.bb = 4 : ui32, handshake.name = "constant2", value = 4 : i32} : <>, <i32>
    %156 = constant %154#0 {handshake.bb = 4 : ui32, handshake.name = "constant9", value = 0 : i2} : <>, <i2>
    %addressResult_29, %dataResult_30 = store[%156] %falseResult_24 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i2>, <i32>, <i2>, <i32>
    %157 = constant %154#1 {handshake.bb = 4 : ui32, handshake.name = "constant10", value = 1 : i2} : <>, <i2>
    %addressResult_31, %dataResult_32 = store[%157] %falseResult_20 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store2"} : <i2>, <i32>, <i2>, <i32>
    %158 = constant %154#3 {handshake.bb = 4 : ui32, handshake.name = "constant23", value = -2 : i2} : <>, <i2>
    %addressResult_33, %dataResult_34 = store[%158] %falseResult_26 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i2>, <i32>, <i2>, <i32>
    %159 = constant %154#2 {handshake.bb = 4 : ui32, handshake.name = "constant24", value = -1 : i2} : <>, <i2>
    %addressResult_35, %dataResult_36 = store[%159] %falseResult_18 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store4"} : <i2>, <i32>, <i2>, <i32>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd_0, %memEnd, %0#1 : <>, <>, <>
  }
}

