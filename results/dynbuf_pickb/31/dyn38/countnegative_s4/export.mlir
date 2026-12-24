module {
  handshake.func @countnegative(%arg0: memref<400xi32>, %arg1: memref<4xi32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["Array", "result", "Array_start", "result_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["Array_end", "result_end", "end"]} {
    %0:3 = fork [3] %arg4 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg1 : memref<4xi32>] %arg3 (%98, %addressResult_29, %dataResult_30, %addressResult_31, %dataResult_32, %addressResult_33, %dataResult_34, %addressResult_35, %dataResult_36) %97#5 {connectedBlocks = [4 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "10": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "9": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller2"} :    (!handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>) -> ()
    %outputs, %memEnd_0 = mem_controller[%arg0 : memref<400xi32>] %arg2 (%addressResult) %97#4 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i9>) -> !handshake.channel<i32>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2:2 = fork [2] %1 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i1>
    %3 = extui %2#1 {handshake.bb = 0 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %4:4 = fork [4] %3 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i32>
    %5 = extui %2#0 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i1> to <i5>
    %6 = mux %12#1 [%4#0, %trueResult_17] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %7 = mux %12#2 [%4#1, %trueResult_19] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %8 = mux %12#0 [%5, %trueResult_21] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i5>, <i5>] to <i5>
    %9:2 = fork [2] %8 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i5>
    %10 = mux %12#3 [%4#2, %trueResult_23] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %11 = mux %12#4 [%4#3, %trueResult_25] {handshake.bb = 1 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%0#2, %trueResult_27]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %12:5 = fork [5] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %13:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %14 = constant %13#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %15 = extui %14 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i1> to <i5>
    %16 = buffer %13#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <>
    %17 = mux %43#3 [%6, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer0"} : <i32>
    %19:2 = fork [2] %18 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %20 = mux %43#4 [%7, %trueResult_3] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <i32>
    %22:2 = fork [2] %21 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i32>
    %23 = mux %43#2 [%15, %trueResult_5] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i5>, <i5>] to <i5>
    %24:2 = fork [2] %23 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i5>
    %25 = extui %24#0 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i5> to <i9>
    %26 = buffer %24#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i5>
    %27 = extui %26 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i5> to <i6>
    %28 = constant %46#0 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i6} : <>, <i6>
    %29 = mux %43#5 [%10, %trueResult_7] {handshake.bb = 2 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i32>
    %31:2 = fork [2] %30 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i32>
    %32 = mux %43#6 [%11, %trueResult_9] {handshake.bb = 2 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i32>
    %34:2 = fork [2] %33 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %35 = buffer %trueResult_11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i5>
    %36 = mux %43#1 [%9#1, %35] {handshake.bb = 2 : ui32, handshake.name = "mux10"} : <i1>, [<i5>, <i5>] to <i5>
    %37 = mux %43#0 [%9#0, %trueResult_13] {handshake.bb = 2 : ui32, handshake.name = "mux11"} : <i1>, [<i5>, <i5>] to <i5>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i5>
    %39:2 = fork [2] %38 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i5>
    %40 = extui %39#1 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i5> to <i64>
    %41:2 = fork [2] %40 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %42 = buffer %trueResult_15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <>
    %result_1, %index_2 = control_merge [%16, %42]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %43:7 = fork [7] %index_2 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i1>
    %44 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %45 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %46:2 = fork [2] %45 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <>
    %47 = constant %46#1 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 1 : i32} : <>, <i32>
    %48:2 = fork [2] %47 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i32>
    %49 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %50 = constant %49 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = -1 : i32} : <>, <i32>
    %51 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %52 = constant %51 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 4 : i64} : <>, <i64>
    %53 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %54 = constant %53 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 2 : i64} : <>, <i64>
    %55 = shli %41#0, %54 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %56 = trunci %55 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i9>
    %57 = shli %41#1, %52 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %58 = trunci %57 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i9>
    %59 = addi %56, %58 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i9>
    %60 = addi %59, %25 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i9>
    %addressResult, %dataResult = load[%60] %outputs {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i9>, <i32>, <i9>, <i32>
    %61:3 = fork [3] %dataResult {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i32>
    %62 = cmpi sgt, %61#0, %50 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i32>
    %63:4 = fork [4] %62 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i1>
    %64 = addi %31#1, %61#1 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %65 = addi %22#1, %48#1 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %66 = addi %34#1, %61#2 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i32>
    %67 = addi %19#1, %48#0 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i32>
    %68 = select %63#3[%34#0, %66] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %69 = select %63#2[%64, %31#0] {handshake.bb = 2 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %70 = select %63#1[%65, %22#0] {handshake.bb = 2 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %71 = select %63#0[%19#0, %67] {handshake.bb = 2 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %72 = addi %27, %28 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i6>
    %73 = buffer %72, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i6>
    %74:2 = fork [2] %73 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i6>
    %75 = trunci %74#0 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i6> to <i5>
    %76 = constant %44 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 20 : i6} : <>, <i6>
    %77 = cmpi ult, %74#1, %76 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i6>
    %78:8 = fork [8] %77 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <i1>
    %79 = buffer %71, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %trueResult, %falseResult = cond_br %78#3, %79 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    %80 = buffer %70, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %trueResult_3, %falseResult_4 = cond_br %78#4, %80 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %trueResult_5, %falseResult_6 = cond_br %78#0, %75 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i5>
    sink %falseResult_6 {handshake.name = "sink0"} : <i5>
    %81 = buffer %69, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i32>
    %trueResult_7, %falseResult_8 = cond_br %78#5, %81 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %82 = buffer %68, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %trueResult_9, %falseResult_10 = cond_br %78#6, %82 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %83 = buffer %36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i5>
    %trueResult_11, %falseResult_12 = cond_br %78#2, %83 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i5>
    %84 = buffer %39#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i5>
    %trueResult_13, %falseResult_14 = cond_br %78#1, %84 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <i5>
    sink %falseResult_14 {handshake.name = "sink1"} : <i5>
    %85 = buffer %result_1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <>
    %trueResult_15, %falseResult_16 = cond_br %78#7, %85 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %86 = extui %falseResult_12 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i5> to <i6>
    %87 = constant %89 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 1 : i6} : <>, <i6>
    %88 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %89 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %90 = buffer %86, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i6>
    %91 = addi %90, %87 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i6>
    %92:2 = fork [2] %91 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i6>
    %93 = trunci %92#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i6> to <i5>
    %94 = constant %88 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = 20 : i6} : <>, <i6>
    %95 = cmpi ult, %92#1, %94 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i6>
    %96:6 = fork [6] %95 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i1>
    %trueResult_17, %falseResult_18 = cond_br %96#1, %falseResult {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_19, %falseResult_20 = cond_br %96#2, %falseResult_4 {handshake.bb = 3 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_21, %falseResult_22 = cond_br %96#0, %93 {handshake.bb = 3 : ui32, handshake.name = "cond_br12"} : <i1>, <i5>
    sink %falseResult_22 {handshake.name = "sink3"} : <i5>
    %trueResult_23, %falseResult_24 = cond_br %96#3, %falseResult_8 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %trueResult_25, %falseResult_26 = cond_br %96#4, %falseResult_10 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_27, %falseResult_28 = cond_br %96#5, %falseResult_16 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %97:7 = fork [7] %falseResult_28 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <>
    %98 = constant %97#6 {handshake.bb = 4 : ui32, handshake.name = "constant2", value = 4 : i32} : <>, <i32>
    %99 = constant %97#0 {handshake.bb = 4 : ui32, handshake.name = "constant9", value = 0 : i2} : <>, <i2>
    %addressResult_29, %dataResult_30 = store[%99] %falseResult_24 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i2>, <i32>, <i2>, <i32>
    %100 = constant %97#1 {handshake.bb = 4 : ui32, handshake.name = "constant10", value = 1 : i2} : <>, <i2>
    %addressResult_31, %dataResult_32 = store[%100] %falseResult_20 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store2"} : <i2>, <i32>, <i2>, <i32>
    %101 = constant %97#3 {handshake.bb = 4 : ui32, handshake.name = "constant23", value = -2 : i2} : <>, <i2>
    %addressResult_33, %dataResult_34 = store[%101] %falseResult_26 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i2>, <i32>, <i2>, <i32>
    %102 = constant %97#2 {handshake.bb = 4 : ui32, handshake.name = "constant24", value = -1 : i2} : <>, <i2>
    %addressResult_35, %dataResult_36 = store[%102] %falseResult_18 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store4"} : <i2>, <i32>, <i2>, <i32>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd_0, %memEnd, %0#1 : <>, <>, <>
  }
}

