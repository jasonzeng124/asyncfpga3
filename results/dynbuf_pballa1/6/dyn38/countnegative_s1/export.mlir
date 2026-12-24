module {
  handshake.func @countnegative(%arg0: memref<400xi32>, %arg1: memref<4xi32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["Array", "result", "Array_start", "result_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 5.000000e-01 : f64, "1" = 2.500000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["Array_end", "result_end", "end"]} {
    %0:3 = fork [3] %arg4 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg1 : memref<4xi32>] %arg3 (%138, %addressResult_29, %dataResult_30, %addressResult_31, %dataResult_32, %addressResult_33, %dataResult_34, %addressResult_35, %dataResult_36) %137#5 {connectedBlocks = [4 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "10": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "9": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller2"} :    (!handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>) -> ()
    %outputs, %memEnd_0 = mem_controller[%arg0 : memref<400xi32>] %arg2 (%addressResult) %137#4 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i9>) -> !handshake.channel<i32>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2:2 = fork [2] %1 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i1>
    %3 = extui %2#1 {handshake.bb = 0 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %4:4 = fork [4] %3 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i32>
    %5 = extui %2#0 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i1> to <i5>
    %6 = buffer %16#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %7 = buffer %trueResult_17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i32>
    %8 = mux %6 [%4#0, %7] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %9 = mux %16#2 [%4#1, %trueResult_19] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %10 = mux %16#0 [%5, %trueResult_21] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i5>, <i5>] to <i5>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i5>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i5>
    %13:2 = fork [2] %12 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i5>
    %14 = mux %16#3 [%4#2, %trueResult_23] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %15 = mux %16#4 [%4#3, %trueResult_25] {handshake.bb = 1 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%0#2, %trueResult_27]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %16:5 = fork [5] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %17 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <>
    %18:2 = fork [2] %17 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %19 = buffer %8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %20 = buffer %9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %22 = constant %18#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %23 = extui %22 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i1> to <i5>
    %24 = buffer %14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %25 = buffer %24, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %26 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %27 = buffer %64#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i1>
    %28 = buffer %27, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <i1>
    %29 = mux %28 [%19, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %31 = buffer %30, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %32:2 = fork [2] %31 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %33 = buffer %64#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <i1>
    %34 = mux %33 [%21, %trueResult_3] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %36 = buffer %35, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i32>
    %37:2 = fork [2] %36 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i32>
    %38 = buffer %trueResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer51"} : <i5>
    %39 = mux %64#2 [%23, %38] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i5>, <i5>] to <i5>
    %40 = buffer %39, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i5>
    %41:2 = fork [2] %40 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i5>
    %42 = buffer %41#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i5>
    %43 = extui %42 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i5> to <i9>
    %44 = extui %41#1 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i5> to <i6>
    %45 = constant %67#0 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i6} : <>, <i6>
    %46 = buffer %64#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer31"} : <i1>
    %47 = buffer %46, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer32"} : <i1>
    %48 = mux %47 [%25, %trueResult_7] {handshake.bb = 2 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i32>
    %50:2 = fork [2] %49 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i32>
    %51 = buffer %26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i32>
    %52 = buffer %64#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer33"} : <i1>
    %53 = buffer %trueResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer52"} : <i32>
    %54 = mux %52 [%51, %53] {handshake.bb = 2 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i32>
    %56:2 = fork [2] %55 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %57 = mux %64#1 [%13#1, %trueResult_11] {handshake.bb = 2 : ui32, handshake.name = "mux10"} : <i1>, [<i5>, <i5>] to <i5>
    %58 = buffer %trueResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer54"} : <i5>
    %59 = mux %64#0 [%13#0, %58] {handshake.bb = 2 : ui32, handshake.name = "mux11"} : <i1>, [<i5>, <i5>] to <i5>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i5>
    %61:2 = fork [2] %60 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i5>
    %62 = extui %61#1 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i5> to <i64>
    %63:2 = fork [2] %62 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %result_1, %index_2 = control_merge [%18#1, %trueResult_15]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %64:7 = fork [7] %index_2 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i1>
    %65 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %66 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %67:2 = fork [2] %66 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <>
    %68 = buffer %67#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer34"} : <>
    %69 = constant %68 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 1 : i32} : <>, <i32>
    %70:2 = fork [2] %69 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i32>
    %71 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %72 = constant %71 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = -1 : i32} : <>, <i32>
    %73 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %74 = constant %73 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 4 : i64} : <>, <i64>
    %75 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %76 = constant %75 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 2 : i64} : <>, <i64>
    %77 = shli %63#0, %76 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %78 = trunci %77 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i9>
    %79 = shli %63#1, %74 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %80 = trunci %79 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i9>
    %81 = addi %78, %80 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i9>
    %82 = buffer %81, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer35"} : <i9>
    %83 = addi %82, %43 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i9>
    %addressResult, %dataResult = load[%83] %outputs {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i9>, <i32>, <i9>, <i32>
    %84:3 = fork [3] %dataResult {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i32>
    %85 = cmpi sgt, %84#0, %72 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i32>
    %86:4 = fork [4] %85 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i1>
    %87 = buffer %50#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i32>
    %88 = addi %87, %84#1 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %89 = addi %37#1, %70#1 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %90 = buffer %56#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i32>
    %91 = addi %90, %84#2 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i32>
    %92 = addi %32#1, %70#0 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i32>
    %93 = select %86#3[%56#0, %91] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %94 = buffer %50#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i32>
    %95 = select %86#2[%88, %94] {handshake.bb = 2 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %96 = select %86#1[%89, %37#0] {handshake.bb = 2 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %97 = buffer %32#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i32>
    %98 = buffer %86#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer36"} : <i1>
    %99 = buffer %92, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer37"} : <i32>
    %100 = select %98[%97, %99] {handshake.bb = 2 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %101 = addi %44, %45 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i6>
    %102 = buffer %101, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer40"} : <i6>
    %103:2 = fork [2] %102 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i6>
    %104 = trunci %103#0 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i6> to <i5>
    %105 = constant %65 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 20 : i6} : <>, <i6>
    %106 = cmpi ult, %103#1, %105 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i6>
    %107:8 = fork [8] %106 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <i1>
    %108 = buffer %107#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer43"} : <i1>
    %109 = buffer %108, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer44"} : <i1>
    %trueResult, %falseResult = cond_br %109, %100 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    %110 = buffer %96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer39"} : <i32>
    %111 = buffer %107#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer45"} : <i1>
    %trueResult_3, %falseResult_4 = cond_br %111, %110 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %112 = buffer %104, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer41"} : <i5>
    %trueResult_5, %falseResult_6 = cond_br %107#0, %112 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i5>
    sink %falseResult_6 {handshake.name = "sink0"} : <i5>
    %113 = buffer %95, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer38"} : <i32>
    %114 = buffer %107#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer46"} : <i1>
    %115 = buffer %114, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer47"} : <i1>
    %trueResult_7, %falseResult_8 = cond_br %115, %113 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %116 = buffer %107#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer48"} : <i1>
    %trueResult_9, %falseResult_10 = cond_br %116, %93 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %117 = buffer %57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i5>
    %118 = buffer %117, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i5>
    %119 = buffer %107#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer42"} : <i1>
    %trueResult_11, %falseResult_12 = cond_br %119, %118 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i5>
    %120 = buffer %61#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i5>
    %trueResult_13, %falseResult_14 = cond_br %107#1, %120 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <i5>
    sink %falseResult_14 {handshake.name = "sink1"} : <i5>
    %121 = buffer %result_1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <>
    %122 = buffer %107#7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer49"} : <i1>
    %trueResult_15, %falseResult_16 = cond_br %122, %121 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %123 = buffer %falseResult_10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer53"} : <i32>
    %124 = buffer %falseResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer50"} : <i32>
    %125 = extui %falseResult_12 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i5> to <i6>
    %126 = constant %128 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 1 : i6} : <>, <i6>
    %127 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %128 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %129 = addi %125, %126 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i6>
    %130 = buffer %129, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer55"} : <i6>
    %131:2 = fork [2] %130 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i6>
    %132 = trunci %131#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i6> to <i5>
    %133 = constant %127 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = 20 : i6} : <>, <i6>
    %134 = cmpi ult, %131#1, %133 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i6>
    %135:6 = fork [6] %134 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i1>
    %136 = buffer %135#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer56"} : <i1>
    %trueResult_17, %falseResult_18 = cond_br %136, %124 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_19, %falseResult_20 = cond_br %135#2, %falseResult_4 {handshake.bb = 3 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_21, %falseResult_22 = cond_br %135#0, %132 {handshake.bb = 3 : ui32, handshake.name = "cond_br12"} : <i1>, <i5>
    sink %falseResult_22 {handshake.name = "sink3"} : <i5>
    %trueResult_23, %falseResult_24 = cond_br %135#3, %falseResult_8 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %trueResult_25, %falseResult_26 = cond_br %135#4, %123 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_27, %falseResult_28 = cond_br %135#5, %falseResult_16 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %137:7 = fork [7] %falseResult_28 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <>
    %138 = constant %137#6 {handshake.bb = 4 : ui32, handshake.name = "constant2", value = 4 : i32} : <>, <i32>
    %139 = constant %137#0 {handshake.bb = 4 : ui32, handshake.name = "constant9", value = 0 : i2} : <>, <i2>
    %addressResult_29, %dataResult_30 = store[%139] %falseResult_24 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i2>, <i32>, <i2>, <i32>
    %140 = constant %137#1 {handshake.bb = 4 : ui32, handshake.name = "constant10", value = 1 : i2} : <>, <i2>
    %addressResult_31, %dataResult_32 = store[%140] %falseResult_20 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store2"} : <i2>, <i32>, <i2>, <i32>
    %141 = constant %137#3 {handshake.bb = 4 : ui32, handshake.name = "constant23", value = -2 : i2} : <>, <i2>
    %addressResult_33, %dataResult_34 = store[%141] %falseResult_26 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i2>, <i32>, <i2>, <i32>
    %142 = constant %137#2 {handshake.bb = 4 : ui32, handshake.name = "constant24", value = -1 : i2} : <>, <i2>
    %addressResult_35, %dataResult_36 = store[%142] %falseResult_18 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store4"} : <i2>, <i32>, <i2>, <i32>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd_0, %memEnd, %0#1 : <>, <>, <>
  }
}

