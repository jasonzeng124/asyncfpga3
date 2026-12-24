module {
  handshake.func @countnegative(%arg0: memref<400xi32>, %arg1: memref<4xi32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["Array", "result", "Array_start", "result_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["Array_end", "result_end", "end"]} {
    %0:3 = fork [3] %arg4 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg1 : memref<4xi32>] %arg3 (%182, %addressResult_29, %dataResult_30, %addressResult_31, %dataResult_32, %addressResult_33, %dataResult_34, %addressResult_35, %dataResult_36) %181#5 {connectedBlocks = [4 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "10": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "9": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller2"} :    (!handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>) -> ()
    %outputs, %memEnd_0 = mem_controller[%arg0 : memref<400xi32>] %arg2 (%addressResult) %181#4 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i9>) -> !handshake.channel<i32>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2:2 = fork [2] %1 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i1>
    %3 = extui %2#1 {handshake.bb = 0 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %4:4 = fork [4] %3 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i32>
    %5 = extui %2#0 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i1> to <i5>
    %6 = buffer %trueResult_17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer95"} : <i32>
    %7 = mux %19#1 [%4#0, %6] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %8 = buffer %trueResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer96"} : <i32>
    %9 = mux %19#2 [%4#1, %8] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %10 = buffer %trueResult_21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer97"} : <i5>
    %11 = mux %19#0 [%5, %10] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i5>, <i5>] to <i5>
    %12:2 = fork [2] %11 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i5>
    %13 = buffer %trueResult_23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer98"} : <i32>
    %14 = mux %19#3 [%4#2, %13] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %15 = buffer %trueResult_25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer99"} : <i32>
    %16 = mux %19#4 [%4#3, %15] {handshake.bb = 1 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %17 = buffer %trueResult_27, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer100"} : <>
    %result, %index = control_merge [%0#2, %17]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %18 = buffer %index, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer68"} : <i1>
    %19:5 = fork [5] %18 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %20 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <>
    %21:2 = fork [2] %20 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %22 = buffer %7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i32>
    %23 = buffer %9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i32>
    %24 = constant %21#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %25 = buffer %24, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer71"} : <i1>
    %26 = extui %25 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i1> to <i5>
    %27 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <i32>
    %28 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i32>
    %29 = buffer %12#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <i5>
    %30 = buffer %12#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i5>
    %31 = buffer %75#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i1>
    %32 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer53"} : <i32>
    %33 = buffer %22, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer69"} : <i32>
    %34 = mux %31 [%33, %32] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer0"} : <i32>
    %36:2 = fork [2] %35 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %37 = buffer %75#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i1>
    %38 = buffer %trueResult_3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer54"} : <i32>
    %39 = buffer %23, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer70"} : <i32>
    %40 = mux %37 [%39, %38] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i32>
    %42:2 = fork [2] %41 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i32>
    %43 = buffer %75#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i1>
    %44 = buffer %trueResult_5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer55"} : <i5>
    %45 = mux %43 [%26, %44] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i5>, <i5>] to <i5>
    %46 = buffer %45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i5>
    %47:2 = fork [2] %46 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i5>
    %48 = buffer %47#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i5>
    %49 = extui %48 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i5> to <i9>
    %50 = extui %47#1 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i5> to <i6>
    %51 = constant %78#0 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i6} : <>, <i6>
    %52 = buffer %75#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i1>
    %53 = buffer %trueResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer56"} : <i32>
    %54 = buffer %27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer72"} : <i32>
    %55 = mux %52 [%54, %53] {handshake.bb = 2 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %57:2 = fork [2] %56 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i32>
    %58 = buffer %75#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i1>
    %59 = buffer %trueResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer57"} : <i32>
    %60 = buffer %28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer73"} : <i32>
    %61 = mux %58 [%60, %59] {handshake.bb = 2 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %63:2 = fork [2] %62 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %64 = buffer %75#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i1>
    %65 = buffer %trueResult_11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer58"} : <i5>
    %66 = mux %64 [%29, %65] {handshake.bb = 2 : ui32, handshake.name = "mux10"} : <i1>, [<i5>, <i5>] to <i5>
    %67 = buffer %75#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i1>
    %68 = buffer %trueResult_13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer59"} : <i5>
    %69 = mux %67 [%30, %68] {handshake.bb = 2 : ui32, handshake.name = "mux11"} : <i1>, [<i5>, <i5>] to <i5>
    %70 = buffer %69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i5>
    %71:2 = fork [2] %70 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i5>
    %72 = extui %71#1 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i5> to <i64>
    %73:2 = fork [2] %72 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %74 = buffer %trueResult_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer60"} : <>
    %result_1, %index_2 = control_merge [%21#1, %74]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %75:7 = fork [7] %index_2 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i1>
    %76 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %77 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %78:2 = fork [2] %77 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <>
    %79 = buffer %78#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <>
    %80 = constant %79 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 1 : i32} : <>, <i32>
    %81:2 = fork [2] %80 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i32>
    %82 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %83 = constant %82 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = -1 : i32} : <>, <i32>
    %84 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %85 = constant %84 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 4 : i64} : <>, <i64>
    %86 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %87 = constant %86 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 2 : i64} : <>, <i64>
    %88 = shli %73#0, %87 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %89 = trunci %88 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i9>
    %90 = shli %73#1, %85 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %91 = buffer %90, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i64>
    %92 = trunci %91 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i9>
    %93 = buffer %89, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i9>
    %94 = addi %93, %92 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i9>
    %95 = buffer %94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <i9>
    %96 = addi %95, %49 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i9>
    %97 = buffer %96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <i9>
    %addressResult, %dataResult = load[%97] %outputs {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i9>, <i32>, <i9>, <i32>
    %98 = buffer %dataResult, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer31"} : <i32>
    %99:3 = fork [3] %98 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i32>
    %100 = cmpi sgt, %99#0, %83 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i32>
    %101 = buffer %100, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer33"} : <i1>
    %102:4 = fork [4] %101 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i1>
    %103 = buffer %57#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %104 = buffer %99#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer32"} : <i32>
    %105 = addi %103, %104 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %106 = buffer %42#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i32>
    %107 = addi %106, %81#1 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %108 = buffer %63#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %109 = addi %108, %99#2 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i32>
    %110 = buffer %36#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i32>
    %111 = addi %110, %81#0 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i32>
    %112 = buffer %63#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i32>
    %113 = buffer %109, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer36"} : <i32>
    %114 = select %102#3[%112, %113] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %115 = buffer %57#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i32>
    %116 = buffer %105, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer34"} : <i32>
    %117 = select %102#2[%116, %115] {handshake.bb = 2 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %118 = buffer %42#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i32>
    %119 = buffer %107, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer35"} : <i32>
    %120 = select %102#1[%119, %118] {handshake.bb = 2 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %121 = buffer %36#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <i32>
    %122 = buffer %111, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer37"} : <i32>
    %123 = select %102#0[%121, %122] {handshake.bb = 2 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %124 = buffer %50, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i6>
    %125 = addi %124, %51 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i6>
    %126 = buffer %125, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer42"} : <i6>
    %127:2 = fork [2] %126 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i6>
    %128 = buffer %127#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer43"} : <i6>
    %129 = trunci %128 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i6> to <i5>
    %130 = constant %76 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 20 : i6} : <>, <i6>
    %131 = cmpi ult, %127#1, %130 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i6>
    %132 = buffer %131, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer44"} : <i1>
    %133:8 = fork [8] %132 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <i1>
    %134 = buffer %123, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer41"} : <i32>
    %135 = buffer %133#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer48"} : <i1>
    %trueResult, %falseResult = cond_br %135, %134 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    %136 = buffer %120, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer40"} : <i32>
    %137 = buffer %133#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer49"} : <i1>
    %trueResult_3, %falseResult_4 = cond_br %137, %136 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %138 = buffer %133#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer45"} : <i1>
    %trueResult_5, %falseResult_6 = cond_br %138, %129 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i5>
    sink %falseResult_6 {handshake.name = "sink0"} : <i5>
    %139 = buffer %117, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer39"} : <i32>
    %140 = buffer %133#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer50"} : <i1>
    %trueResult_7, %falseResult_8 = cond_br %140, %139 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %141 = buffer %114, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer38"} : <i32>
    %142 = buffer %133#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer51"} : <i1>
    %trueResult_9, %falseResult_10 = cond_br %142, %141 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %143 = buffer %66, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i5>
    %144 = buffer %133#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer47"} : <i1>
    %trueResult_11, %falseResult_12 = cond_br %144, %143 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i5>
    %145 = buffer %71#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i5>
    %146 = buffer %133#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer46"} : <i1>
    %trueResult_13, %falseResult_14 = cond_br %146, %145 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <i5>
    sink %falseResult_14 {handshake.name = "sink1"} : <i5>
    %147 = buffer %result_1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <>
    %148 = buffer %133#7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer52"} : <i1>
    %trueResult_15, %falseResult_16 = cond_br %148, %147 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %149 = buffer %falseResult_10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer77"} : <i32>
    %150 = buffer %falseResult_8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer76"} : <i32>
    %151 = buffer %falseResult_4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer75"} : <i32>
    %152 = buffer %falseResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer74"} : <i32>
    %153 = buffer %falseResult_12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer78"} : <i5>
    %154 = extui %153 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i5> to <i6>
    %155 = constant %158 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 1 : i6} : <>, <i6>
    %156 = buffer %falseResult_16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer79"} : <>
    %157 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %158 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %159 = buffer %154, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer84"} : <i6>
    %160 = addi %159, %155 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i6>
    %161 = buffer %160, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer86"} : <i6>
    %162:2 = fork [2] %161 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i6>
    %163 = trunci %162#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i6> to <i5>
    %164 = constant %157 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = 20 : i6} : <>, <i6>
    %165 = buffer %162#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer87"} : <i6>
    %166 = cmpi ult, %165, %164 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i6>
    %167 = buffer %166, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer89"} : <i1>
    %168:6 = fork [6] %167 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i1>
    %169 = buffer %152, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer83"} : <i32>
    %170 = buffer %168#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer91"} : <i1>
    %trueResult_17, %falseResult_18 = cond_br %170, %169 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    %171 = buffer %151, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer82"} : <i32>
    %172 = buffer %168#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer92"} : <i1>
    %trueResult_19, %falseResult_20 = cond_br %172, %171 {handshake.bb = 3 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %173 = buffer %163, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer88"} : <i5>
    %174 = buffer %168#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer90"} : <i1>
    %trueResult_21, %falseResult_22 = cond_br %174, %173 {handshake.bb = 3 : ui32, handshake.name = "cond_br12"} : <i1>, <i5>
    sink %falseResult_22 {handshake.name = "sink3"} : <i5>
    %175 = buffer %150, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer81"} : <i32>
    %176 = buffer %168#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer93"} : <i1>
    %trueResult_23, %falseResult_24 = cond_br %176, %175 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %177 = buffer %149, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer80"} : <i32>
    %178 = buffer %168#4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer94"} : <i1>
    %trueResult_25, %falseResult_26 = cond_br %178, %177 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %179 = buffer %156, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer85"} : <>
    %trueResult_27, %falseResult_28 = cond_br %168#5, %179 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %180 = buffer %falseResult_28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer109"} : <>
    %181:7 = fork [7] %180 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <>
    %182 = constant %181#6 {handshake.bb = 4 : ui32, handshake.name = "constant2", value = 4 : i32} : <>, <i32>
    %183 = constant %181#0 {handshake.bb = 4 : ui32, handshake.name = "constant9", value = 0 : i2} : <>, <i2>
    %184 = buffer %falseResult_24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer103"} : <i32>
    %185 = buffer %184, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer104"} : <i32>
    %addressResult_29, %dataResult_30 = store[%183] %185 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i2>, <i32>, <i2>, <i32>
    %186 = constant %181#1 {handshake.bb = 4 : ui32, handshake.name = "constant10", value = 1 : i2} : <>, <i2>
    %187 = buffer %falseResult_20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer105"} : <i32>
    %188 = buffer %187, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer106"} : <i32>
    %addressResult_31, %dataResult_32 = store[%186] %188 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store2"} : <i2>, <i32>, <i2>, <i32>
    %189 = constant %181#3 {handshake.bb = 4 : ui32, handshake.name = "constant23", value = -2 : i2} : <>, <i2>
    %190 = buffer %falseResult_26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer101"} : <i32>
    %191 = buffer %190, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer102"} : <i32>
    %addressResult_33, %dataResult_34 = store[%189] %191 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i2>, <i32>, <i2>, <i32>
    %192 = constant %181#2 {handshake.bb = 4 : ui32, handshake.name = "constant24", value = -1 : i2} : <>, <i2>
    %193 = buffer %falseResult_18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer107"} : <i32>
    %194 = buffer %193, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer108"} : <i32>
    %addressResult_35, %dataResult_36 = store[%192] %194 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store4"} : <i2>, <i32>, <i2>, <i32>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd_0, %memEnd, %0#1 : <>, <>, <>
  }
}

