module {
  handshake.func @countnegative(%arg0: memref<400xi32>, %arg1: memref<4xi32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["Array", "result", "Array_start", "result_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.000000e+00 : f64, "1" = 1.000000e+00 : f64, "2" = 5.000000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32, 5 : ui32, 2 : ui32], "1" = [4 : ui32, 5 : ui32, 2 : ui32], "2" = [2 : ui32, 4 : ui32, 5 : ui32, 6 : ui32, 1 : ui32]}>, resNames = ["Array_end", "result_end", "end"]} {
    %0:3 = fork [3] %arg4 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg1 : memref<4xi32>] %arg3 (%149, %addressResult_51, %dataResult_52, %addressResult_53, %dataResult_54, %addressResult_55, %dataResult_56, %addressResult_57, %dataResult_58) %148#5 {connectedBlocks = [7 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "10": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "9": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller2"} :    (!handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>) -> ()
    %outputs:3, %memEnd_0 = mem_controller[%arg0 : memref<400xi32>] %arg2 (%addressResult, %addressResult_17, %addressResult_19) %148#4 {connectedBlocks = [2 : i32, 3 : i32, 4 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i9>, !handshake.channel<i9>, !handshake.channel<i9>) -> (!handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2:2 = fork [2] %1 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i1>
    %3 = extui %2#1 {handshake.bb = 0 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %4:4 = fork [4] %3 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i32>
    %5 = extui %2#0 {handshake.bb = 1 : ui32, handshake.name = "extui7"} : <i1> to <i5>
    %6 = mux %13#1 [%4#0, %trueResult_39] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %7 = mux %13#2 [%4#1, %trueResult_41] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %8 = mux %13#0 [%5, %trueResult_43] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i5>, <i5>] to <i5>
    %9 = buffer %8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i5>
    %10:2 = fork [2] %9 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i5>
    %11 = mux %13#3 [%4#2, %trueResult_45] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %12 = mux %13#4 [%4#3, %trueResult_47] {handshake.bb = 1 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%0#2, %trueResult_49]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %13:5 = fork [5] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %14:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %15 = buffer %6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %16 = buffer %7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %17 = constant %14#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %18 = extui %17 {handshake.bb = 2 : ui32, handshake.name = "extui8"} : <i1> to <i5>
    %19 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %20 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %21 = mux %37#3 [%15, %trueResult_23] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %22 = mux %37#4 [%16, %trueResult_25] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %23 = mux %37#2 [%18, %trueResult_27] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i5>, <i5>] to <i5>
    %24 = buffer %23, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i5>
    %25:2 = fork [2] %24 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i5>
    %26 = extui %25#0 {handshake.bb = 2 : ui32, handshake.name = "extui9"} : <i5> to <i9>
    %27 = buffer %37#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i1>
    %28 = mux %27 [%19, %trueResult_29] {handshake.bb = 2 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %29 = buffer %37#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i1>
    %30 = mux %29 [%20, %trueResult_31] {handshake.bb = 2 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %31 = mux %37#1 [%10#1, %trueResult_33] {handshake.bb = 2 : ui32, handshake.name = "mux10"} : <i1>, [<i5>, <i5>] to <i5>
    %32 = mux %37#0 [%10#0, %trueResult_35] {handshake.bb = 2 : ui32, handshake.name = "mux11"} : <i1>, [<i5>, <i5>] to <i5>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i5>
    %34:2 = fork [2] %33 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i5>
    %35 = extui %34#1 {handshake.bb = 2 : ui32, handshake.name = "extui10"} : <i5> to <i64>
    %36:2 = fork [2] %35 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i64>
    %result_1, %index_2 = control_merge [%14#1, %trueResult_37]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %37:7 = fork [7] %index_2 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i1>
    %38 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %39 = constant %38 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = -1 : i32} : <>, <i32>
    %40 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %41 = constant %40 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 4 : i64} : <>, <i64>
    %42 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %43 = constant %42 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 2 : i64} : <>, <i64>
    %44 = shli %36#0, %43 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %45 = trunci %44 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i9>
    %46 = shli %36#1, %41 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %47 = trunci %46 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i9>
    %48 = addi %45, %47 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i9>
    %49 = addi %48, %26 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i9>
    %addressResult, %dataResult = load[%49] %outputs#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i9>, <i32>, <i9>, <i32>
    %50 = cmpi sgt, %dataResult, %39 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i32>
    %51:8 = fork [8] %50 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i1>
    %52 = buffer %31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i5>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i5>
    %trueResult, %falseResult = cond_br %51#1, %53 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i5>
    %54 = buffer %34#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i5>
    %trueResult_3, %falseResult_4 = cond_br %51#0, %54 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i5>
    %55 = buffer %21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i32>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %trueResult_5, %falseResult_6 = cond_br %51#7, %56 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %57 = buffer %22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i32>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %trueResult_7, %falseResult_8 = cond_br %51#6, %58 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %59 = buffer %25#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i5>
    %trueResult_9, %falseResult_10 = cond_br %51#2, %59 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i5>
    %60 = buffer %28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %62 = buffer %51#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i1>
    %trueResult_11, %falseResult_12 = cond_br %62, %61 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %63 = buffer %30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i32>
    %64 = buffer %63, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %65 = buffer %51#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i1>
    %trueResult_13, %falseResult_14 = cond_br %65, %64 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %66 = buffer %result_1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <>
    %trueResult_15, %falseResult_16 = cond_br %51#3, %66 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %67:2 = fork [2] %trueResult {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i5>
    %68:2 = fork [2] %trueResult_9 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i5>
    %69 = extui %68#0 {handshake.bb = 3 : ui32, handshake.name = "extui11"} : <i5> to <i9>
    %70 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %71 = constant %70 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 1 : i32} : <>, <i32>
    %72 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %73 = constant %72 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 4 : i64} : <>, <i64>
    %74 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %75 = constant %74 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 2 : i64} : <>, <i64>
    %76 = extui %67#1 {handshake.bb = 3 : ui32, handshake.name = "extui2"} : <i5> to <i64>
    %77:2 = fork [2] %76 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i64>
    %78 = shli %77#1, %75 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %79 = trunci %78 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i64> to <i9>
    %80 = shli %77#0, %73 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i64>
    %81 = trunci %80 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i64> to <i9>
    %82 = addi %79, %81 {handshake.bb = 3 : ui32, handshake.name = "addi10"} : <i9>
    %83 = addi %82, %69 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i9>
    %addressResult_17, %dataResult_18 = load[%83] %outputs#1 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i9>, <i32>, <i9>, <i32>
    %84 = addi %trueResult_11, %dataResult_18 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %85 = addi %trueResult_7, %71 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %86:2 = fork [2] %falseResult {handshake.bb = 4 : ui32, handshake.name = "fork14"} : <i5>
    %87:2 = fork [2] %falseResult_10 {handshake.bb = 4 : ui32, handshake.name = "fork15"} : <i5>
    %88 = extui %87#0 {handshake.bb = 4 : ui32, handshake.name = "extui12"} : <i5> to <i9>
    %89 = source {handshake.bb = 4 : ui32, handshake.name = "source6"} : <>
    %90 = constant %89 {handshake.bb = 4 : ui32, handshake.name = "constant18", value = 1 : i32} : <>, <i32>
    %91 = source {handshake.bb = 4 : ui32, handshake.name = "source7"} : <>
    %92 = constant %91 {handshake.bb = 4 : ui32, handshake.name = "constant19", value = 4 : i64} : <>, <i64>
    %93 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %94 = constant %93 {handshake.bb = 4 : ui32, handshake.name = "constant20", value = 2 : i64} : <>, <i64>
    %95 = extui %86#1 {handshake.bb = 4 : ui32, handshake.name = "extui4"} : <i5> to <i64>
    %96:2 = fork [2] %95 {handshake.bb = 4 : ui32, handshake.name = "fork16"} : <i64>
    %97 = shli %96#1, %94 {handshake.bb = 4 : ui32, handshake.name = "shli4"} : <i64>
    %98 = trunci %97 {handshake.bb = 4 : ui32, handshake.name = "trunci4"} : <i64> to <i9>
    %99 = shli %96#0, %92 {handshake.bb = 4 : ui32, handshake.name = "shli5"} : <i64>
    %100 = trunci %99 {handshake.bb = 4 : ui32, handshake.name = "trunci5"} : <i64> to <i9>
    %101 = addi %98, %100 {handshake.bb = 4 : ui32, handshake.name = "addi11"} : <i9>
    %102 = addi %101, %88 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i9>
    %addressResult_19, %dataResult_20 = load[%102] %outputs#2 {handshake.bb = 4 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i9>, <i32>, <i9>, <i32>
    %103 = addi %falseResult_14, %dataResult_20 {handshake.bb = 4 : ui32, handshake.name = "addi5"} : <i32>
    %104 = addi %falseResult_6, %90 {handshake.bb = 4 : ui32, handshake.name = "addi6"} : <i32>
    %105 = buffer %117#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer31"} : <i1>
    %106 = mux %105 [%trueResult_13, %103] {handshake.bb = 5 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %107 = buffer %117#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer32"} : <i1>
    %108 = mux %107 [%84, %falseResult_12] {handshake.bb = 5 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %109 = mux %117#5 [%85, %falseResult_8] {handshake.bb = 5 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %110 = mux %117#6 [%trueResult_5, %104] {handshake.bb = 5 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %111 = mux %117#1 [%67#0, %86#0] {handshake.bb = 5 : ui32, handshake.name = "mux16"} : <i1>, [<i5>, <i5>] to <i5>
    %112 = mux %117#0 [%trueResult_3, %falseResult_4] {handshake.bb = 5 : ui32, handshake.name = "mux17"} : <i1>, [<i5>, <i5>] to <i5>
    %113 = mux %117#2 [%68#1, %87#1] {handshake.bb = 5 : ui32, handshake.name = "mux18"} : <i1>, [<i5>, <i5>] to <i5>
    %114 = buffer %113, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer30"} : <i5>
    %115 = extui %114 {handshake.bb = 5 : ui32, handshake.name = "extui13"} : <i5> to <i6>
    %116 = constant %119 {handshake.bb = 5 : ui32, handshake.name = "constant5", value = 1 : i6} : <>, <i6>
    %result_21, %index_22 = control_merge [%trueResult_15, %falseResult_16]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %117:7 = fork [7] %index_22 {handshake.bb = 5 : ui32, handshake.name = "fork17"} : <i1>
    %118 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %119 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %120 = addi %115, %116 {handshake.bb = 5 : ui32, handshake.name = "addi7"} : <i6>
    %121:2 = fork [2] %120 {handshake.bb = 5 : ui32, handshake.name = "fork18"} : <i6>
    %122 = trunci %121#0 {handshake.bb = 5 : ui32, handshake.name = "trunci6"} : <i6> to <i5>
    %123 = constant %118 {handshake.bb = 5 : ui32, handshake.name = "constant6", value = 20 : i6} : <>, <i6>
    %124 = cmpi ult, %121#1, %123 {handshake.bb = 5 : ui32, handshake.name = "cmpi1"} : <i6>
    %125:8 = fork [8] %124 {handshake.bb = 5 : ui32, handshake.name = "fork19"} : <i1>
    %126 = buffer %110, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer27"} : <i32>
    %trueResult_23, %falseResult_24 = cond_br %125#3, %126 {handshake.bb = 5 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %127 = buffer %109, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer26"} : <i32>
    %trueResult_25, %falseResult_26 = cond_br %125#4, %127 {handshake.bb = 5 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_27, %falseResult_28 = cond_br %125#0, %122 {handshake.bb = 5 : ui32, handshake.name = "cond_br13"} : <i1>, <i5>
    sink %falseResult_28 {handshake.name = "sink2"} : <i5>
    %128 = buffer %108, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer25"} : <i32>
    %129 = buffer %125#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer33"} : <i1>
    %trueResult_29, %falseResult_30 = cond_br %129, %128 {handshake.bb = 5 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %130 = buffer %106, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer24"} : <i32>
    %131 = buffer %125#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer34"} : <i1>
    %trueResult_31, %falseResult_32 = cond_br %131, %130 {handshake.bb = 5 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %132 = buffer %111, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer28"} : <i5>
    %trueResult_33, %falseResult_34 = cond_br %125#2, %132 {handshake.bb = 5 : ui32, handshake.name = "cond_br16"} : <i1>, <i5>
    %133 = buffer %112, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer29"} : <i5>
    %trueResult_35, %falseResult_36 = cond_br %125#1, %133 {handshake.bb = 5 : ui32, handshake.name = "cond_br17"} : <i1>, <i5>
    sink %falseResult_36 {handshake.name = "sink3"} : <i5>
    %trueResult_37, %falseResult_38 = cond_br %125#7, %result_21 {handshake.bb = 5 : ui32, handshake.name = "cond_br18"} : <i1>, <>
    %134 = buffer %falseResult_34, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer35"} : <i5>
    %135 = extui %134 {handshake.bb = 6 : ui32, handshake.name = "extui14"} : <i5> to <i6>
    %136 = constant %139 {handshake.bb = 6 : ui32, handshake.name = "constant7", value = 1 : i6} : <>, <i6>
    %137 = buffer %falseResult_38, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer36"} : <>
    %138 = source {handshake.bb = 6 : ui32, handshake.name = "source11"} : <>
    %139 = source {handshake.bb = 6 : ui32, handshake.name = "source12"} : <>
    %140 = addi %135, %136 {handshake.bb = 6 : ui32, handshake.name = "addi8"} : <i6>
    %141:2 = fork [2] %140 {handshake.bb = 6 : ui32, handshake.name = "fork20"} : <i6>
    %142 = trunci %141#0 {handshake.bb = 6 : ui32, handshake.name = "trunci7"} : <i6> to <i5>
    %143 = constant %138 {handshake.bb = 6 : ui32, handshake.name = "constant8", value = 20 : i6} : <>, <i6>
    %144 = cmpi ult, %141#1, %143 {handshake.bb = 6 : ui32, handshake.name = "cmpi2"} : <i6>
    %145:6 = fork [6] %144 {handshake.bb = 6 : ui32, handshake.name = "fork21"} : <i1>
    %146 = buffer %falseResult_24, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer38"} : <i32>
    %trueResult_39, %falseResult_40 = cond_br %145#1, %146 {handshake.bb = 6 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    %147 = buffer %falseResult_26, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer37"} : <i32>
    %trueResult_41, %falseResult_42 = cond_br %145#2, %147 {handshake.bb = 6 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %trueResult_43, %falseResult_44 = cond_br %145#0, %142 {handshake.bb = 6 : ui32, handshake.name = "cond_br21"} : <i1>, <i5>
    sink %falseResult_44 {handshake.name = "sink5"} : <i5>
    %trueResult_45, %falseResult_46 = cond_br %145#3, %falseResult_30 {handshake.bb = 6 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %trueResult_47, %falseResult_48 = cond_br %145#4, %falseResult_32 {handshake.bb = 6 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    %trueResult_49, %falseResult_50 = cond_br %145#5, %137 {handshake.bb = 6 : ui32, handshake.name = "cond_br24"} : <i1>, <>
    %148:7 = fork [7] %falseResult_50 {handshake.bb = 7 : ui32, handshake.name = "fork22"} : <>
    %149 = constant %148#6 {handshake.bb = 7 : ui32, handshake.name = "constant2", value = 4 : i32} : <>, <i32>
    %150 = constant %148#0 {handshake.bb = 7 : ui32, handshake.name = "constant9", value = 0 : i2} : <>, <i2>
    %addressResult_51, %dataResult_52 = store[%150] %falseResult_46 {handshake.bb = 7 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i2>, <i32>, <i2>, <i32>
    %151 = constant %148#1 {handshake.bb = 7 : ui32, handshake.name = "constant10", value = 1 : i2} : <>, <i2>
    %addressResult_53, %dataResult_54 = store[%151] %falseResult_42 {handshake.bb = 7 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store4"} : <i2>, <i32>, <i2>, <i32>
    %152 = constant %148#3 {handshake.bb = 7 : ui32, handshake.name = "constant29", value = -2 : i2} : <>, <i2>
    %addressResult_55, %dataResult_56 = store[%152] %falseResult_48 {handshake.bb = 7 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store5"} : <i2>, <i32>, <i2>, <i32>
    %153 = constant %148#2 {handshake.bb = 7 : ui32, handshake.name = "constant30", value = -1 : i2} : <>, <i2>
    %addressResult_57, %dataResult_58 = store[%153] %falseResult_40 {handshake.bb = 7 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store6"} : <i2>, <i32>, <i2>, <i32>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %memEnd_0, %memEnd, %0#1 : <>, <>, <>
  }
}

