module {
  handshake.func @countnegative(%arg0: memref<400xi32>, %arg1: memref<4xi32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["Array", "result", "Array_start", "result_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32, 5 : ui32, 2 : ui32], "1" = [4 : ui32, 5 : ui32, 2 : ui32], "2" = [2 : ui32, 4 : ui32, 5 : ui32, 6 : ui32, 1 : ui32]}>, resNames = ["Array_end", "result_end", "end"]} {
    %0:3 = fork [3] %arg4 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg1 : memref<4xi32>] %arg3 (%144, %addressResult_51, %dataResult_52, %addressResult_53, %dataResult_54, %addressResult_55, %dataResult_56, %addressResult_57, %dataResult_58) %143#5 {connectedBlocks = [7 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "10": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "9": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller2"} :    (!handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>) -> ()
    %outputs:3, %memEnd_0 = mem_controller[%arg0 : memref<400xi32>] %arg2 (%addressResult, %addressResult_17, %addressResult_19) %143#4 {connectedBlocks = [2 : i32, 3 : i32, 4 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i9>, !handshake.channel<i9>, !handshake.channel<i9>) -> (!handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2:2 = fork [2] %1 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i1>
    %3 = extui %2#1 {handshake.bb = 0 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %4:4 = fork [4] %3 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i32>
    %5 = extui %2#0 {handshake.bb = 1 : ui32, handshake.name = "extui7"} : <i1> to <i5>
    %6 = mux %13#1 [%4#0, %trueResult_39] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %7 = mux %13#2 [%4#1, %trueResult_41] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %8 = mux %13#0 [%5, %trueResult_43] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i5>, <i5>] to <i5>
    %9:2 = fork [2] %8 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i5>
    %10 = mux %13#3 [%4#2, %trueResult_45] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %11 = buffer %13#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i1>
    %12 = mux %11 [%4#3, %trueResult_47] {handshake.bb = 1 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%0#2, %trueResult_49]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %13:5 = fork [5] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %14:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %15 = constant %14#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %16 = buffer %15, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <i1>
    %17 = extui %16 {handshake.bb = 2 : ui32, handshake.name = "extui8"} : <i1> to <i5>
    %18 = buffer %10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i32>
    %19 = mux %36#3 [%6, %trueResult_23] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %20 = buffer %36#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i1>
    %21 = mux %20 [%7, %trueResult_25] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %22 = mux %36#2 [%17, %trueResult_27] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i5>, <i5>] to <i5>
    %23:2 = fork [2] %22 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i5>
    %24 = extui %23#0 {handshake.bb = 2 : ui32, handshake.name = "extui9"} : <i5> to <i9>
    %25 = buffer %36#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i1>
    %26 = buffer %trueResult_29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i32>
    %27 = buffer %26, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i32>
    %28 = mux %25 [%18, %27] {handshake.bb = 2 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %29 = buffer %36#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i1>
    %30 = mux %29 [%12, %trueResult_31] {handshake.bb = 2 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %31 = mux %36#1 [%9#1, %trueResult_33] {handshake.bb = 2 : ui32, handshake.name = "mux10"} : <i1>, [<i5>, <i5>] to <i5>
    %32 = mux %36#0 [%9#0, %trueResult_35] {handshake.bb = 2 : ui32, handshake.name = "mux11"} : <i1>, [<i5>, <i5>] to <i5>
    %33:2 = fork [2] %32 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i5>
    %34 = extui %33#1 {handshake.bb = 2 : ui32, handshake.name = "extui10"} : <i5> to <i64>
    %35:2 = fork [2] %34 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i64>
    %result_1, %index_2 = control_merge [%14#1, %trueResult_37]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %36:7 = fork [7] %index_2 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i1>
    %37 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %38 = constant %37 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = -1 : i32} : <>, <i32>
    %39 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %40 = constant %39 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 4 : i64} : <>, <i64>
    %41 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %42 = constant %41 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 2 : i64} : <>, <i64>
    %43 = shli %35#0, %42 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %44 = trunci %43 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i9>
    %45 = shli %35#1, %40 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %46 = trunci %45 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i9>
    %47 = addi %44, %46 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i9>
    %48 = addi %47, %24 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i9>
    %addressResult, %dataResult = load[%48] %outputs#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i9>, <i32>, <i9>, <i32>
    %49 = cmpi sgt, %dataResult, %38 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i32>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i1>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i1>
    %52:8 = fork [8] %51 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i1>
    %53 = buffer %31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i5>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i5>
    %trueResult, %falseResult = cond_br %52#1, %54 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i5>
    %55 = buffer %33#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i5>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i5>
    %trueResult_3, %falseResult_4 = cond_br %52#0, %56 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i5>
    %57 = buffer %19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer0"} : <i32>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <i32>
    %trueResult_5, %falseResult_6 = cond_br %52#7, %58 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %59 = buffer %21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i32>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i32>
    %trueResult_7, %falseResult_8 = cond_br %52#6, %60 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %61 = buffer %23#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i5>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i5>
    %trueResult_9, %falseResult_10 = cond_br %52#2, %62 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i5>
    %trueResult_11, %falseResult_12 = cond_br %52#5, %28 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %63 = buffer %30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %64 = buffer %63, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i32>
    %65 = buffer %52#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i1>
    %trueResult_13, %falseResult_14 = cond_br %65, %64 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %66 = buffer %result_1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <>
    %67 = buffer %66, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <>
    %trueResult_15, %falseResult_16 = cond_br %52#3, %67 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %68:2 = fork [2] %trueResult {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i5>
    %69:2 = fork [2] %trueResult_9 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i5>
    %70 = extui %69#0 {handshake.bb = 3 : ui32, handshake.name = "extui11"} : <i5> to <i9>
    %71 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %72 = constant %71 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 1 : i32} : <>, <i32>
    %73 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %74 = constant %73 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 4 : i64} : <>, <i64>
    %75 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %76 = constant %75 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 2 : i64} : <>, <i64>
    %77 = extui %68#1 {handshake.bb = 3 : ui32, handshake.name = "extui2"} : <i5> to <i64>
    %78:2 = fork [2] %77 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i64>
    %79 = shli %78#1, %76 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %80 = trunci %79 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i64> to <i9>
    %81 = shli %78#0, %74 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i64>
    %82 = trunci %81 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i64> to <i9>
    %83 = addi %80, %82 {handshake.bb = 3 : ui32, handshake.name = "addi10"} : <i9>
    %84 = addi %83, %70 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i9>
    %addressResult_17, %dataResult_18 = load[%84] %outputs#1 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i9>, <i32>, <i9>, <i32>
    %85 = buffer %trueResult_11, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %86 = addi %85, %dataResult_18 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %87 = addi %trueResult_7, %72 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %88:2 = fork [2] %falseResult {handshake.bb = 4 : ui32, handshake.name = "fork14"} : <i5>
    %89:2 = fork [2] %falseResult_10 {handshake.bb = 4 : ui32, handshake.name = "fork15"} : <i5>
    %90 = extui %89#0 {handshake.bb = 4 : ui32, handshake.name = "extui12"} : <i5> to <i9>
    %91 = source {handshake.bb = 4 : ui32, handshake.name = "source6"} : <>
    %92 = constant %91 {handshake.bb = 4 : ui32, handshake.name = "constant18", value = 1 : i32} : <>, <i32>
    %93 = source {handshake.bb = 4 : ui32, handshake.name = "source7"} : <>
    %94 = constant %93 {handshake.bb = 4 : ui32, handshake.name = "constant19", value = 4 : i64} : <>, <i64>
    %95 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %96 = constant %95 {handshake.bb = 4 : ui32, handshake.name = "constant20", value = 2 : i64} : <>, <i64>
    %97 = extui %88#1 {handshake.bb = 4 : ui32, handshake.name = "extui4"} : <i5> to <i64>
    %98:2 = fork [2] %97 {handshake.bb = 4 : ui32, handshake.name = "fork16"} : <i64>
    %99 = shli %98#1, %96 {handshake.bb = 4 : ui32, handshake.name = "shli4"} : <i64>
    %100 = trunci %99 {handshake.bb = 4 : ui32, handshake.name = "trunci4"} : <i64> to <i9>
    %101 = shli %98#0, %94 {handshake.bb = 4 : ui32, handshake.name = "shli5"} : <i64>
    %102 = trunci %101 {handshake.bb = 4 : ui32, handshake.name = "trunci5"} : <i64> to <i9>
    %103 = addi %100, %102 {handshake.bb = 4 : ui32, handshake.name = "addi11"} : <i9>
    %104 = addi %103, %90 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i9>
    %addressResult_19, %dataResult_20 = load[%104] %outputs#2 {handshake.bb = 4 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i9>, <i32>, <i9>, <i32>
    %105 = addi %falseResult_14, %dataResult_20 {handshake.bb = 4 : ui32, handshake.name = "addi5"} : <i32>
    %106 = addi %falseResult_6, %92 {handshake.bb = 4 : ui32, handshake.name = "addi6"} : <i32>
    %107 = buffer %118#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer22"} : <i1>
    %108 = mux %107 [%trueResult_13, %105] {handshake.bb = 5 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %109 = buffer %118#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer23"} : <i1>
    %110 = mux %109 [%86, %falseResult_12] {handshake.bb = 5 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %111 = mux %118#5 [%87, %falseResult_8] {handshake.bb = 5 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %112 = mux %118#6 [%trueResult_5, %106] {handshake.bb = 5 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %113 = mux %118#1 [%68#0, %88#0] {handshake.bb = 5 : ui32, handshake.name = "mux16"} : <i1>, [<i5>, <i5>] to <i5>
    %114 = mux %118#0 [%trueResult_3, %falseResult_4] {handshake.bb = 5 : ui32, handshake.name = "mux17"} : <i1>, [<i5>, <i5>] to <i5>
    %115 = mux %118#2 [%69#1, %89#1] {handshake.bb = 5 : ui32, handshake.name = "mux18"} : <i1>, [<i5>, <i5>] to <i5>
    %116 = extui %115 {handshake.bb = 5 : ui32, handshake.name = "extui13"} : <i5> to <i6>
    %117 = constant %120 {handshake.bb = 5 : ui32, handshake.name = "constant5", value = 1 : i6} : <>, <i6>
    %result_21, %index_22 = control_merge [%trueResult_15, %falseResult_16]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %118:7 = fork [7] %index_22 {handshake.bb = 5 : ui32, handshake.name = "fork17"} : <i1>
    %119 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %120 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %121 = addi %116, %117 {handshake.bb = 5 : ui32, handshake.name = "addi7"} : <i6>
    %122:2 = fork [2] %121 {handshake.bb = 5 : ui32, handshake.name = "fork18"} : <i6>
    %123 = trunci %122#0 {handshake.bb = 5 : ui32, handshake.name = "trunci6"} : <i6> to <i5>
    %124 = constant %119 {handshake.bb = 5 : ui32, handshake.name = "constant6", value = 20 : i6} : <>, <i6>
    %125 = cmpi ult, %122#1, %124 {handshake.bb = 5 : ui32, handshake.name = "cmpi1"} : <i6>
    %126:8 = fork [8] %125 {handshake.bb = 5 : ui32, handshake.name = "fork19"} : <i1>
    %trueResult_23, %falseResult_24 = cond_br %126#3, %112 {handshake.bb = 5 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_25, %falseResult_26 = cond_br %126#4, %111 {handshake.bb = 5 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_27, %falseResult_28 = cond_br %126#0, %123 {handshake.bb = 5 : ui32, handshake.name = "cond_br13"} : <i1>, <i5>
    sink %falseResult_28 {handshake.name = "sink2"} : <i5>
    %127 = buffer %126#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer24"} : <i1>
    %trueResult_29, %falseResult_30 = cond_br %127, %110 {handshake.bb = 5 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %128 = buffer %126#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer25"} : <i1>
    %trueResult_31, %falseResult_32 = cond_br %128, %108 {handshake.bb = 5 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %trueResult_33, %falseResult_34 = cond_br %126#2, %113 {handshake.bb = 5 : ui32, handshake.name = "cond_br16"} : <i1>, <i5>
    %trueResult_35, %falseResult_36 = cond_br %126#1, %114 {handshake.bb = 5 : ui32, handshake.name = "cond_br17"} : <i1>, <i5>
    sink %falseResult_36 {handshake.name = "sink3"} : <i5>
    %129 = buffer %result_21, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer21"} : <>
    %trueResult_37, %falseResult_38 = cond_br %126#7, %129 {handshake.bb = 5 : ui32, handshake.name = "cond_br18"} : <i1>, <>
    %130 = buffer %falseResult_34, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer31"} : <i5>
    %131 = extui %130 {handshake.bb = 6 : ui32, handshake.name = "extui14"} : <i5> to <i6>
    %132 = constant %134 {handshake.bb = 6 : ui32, handshake.name = "constant7", value = 1 : i6} : <>, <i6>
    %133 = source {handshake.bb = 6 : ui32, handshake.name = "source11"} : <>
    %134 = source {handshake.bb = 6 : ui32, handshake.name = "source12"} : <>
    %135 = addi %131, %132 {handshake.bb = 6 : ui32, handshake.name = "addi8"} : <i6>
    %136:2 = fork [2] %135 {handshake.bb = 6 : ui32, handshake.name = "fork20"} : <i6>
    %137 = trunci %136#0 {handshake.bb = 6 : ui32, handshake.name = "trunci7"} : <i6> to <i5>
    %138 = constant %133 {handshake.bb = 6 : ui32, handshake.name = "constant8", value = 20 : i6} : <>, <i6>
    %139 = cmpi ult, %136#1, %138 {handshake.bb = 6 : ui32, handshake.name = "cmpi2"} : <i6>
    %140:6 = fork [6] %139 {handshake.bb = 6 : ui32, handshake.name = "fork21"} : <i1>
    %trueResult_39, %falseResult_40 = cond_br %140#1, %falseResult_24 {handshake.bb = 6 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    %trueResult_41, %falseResult_42 = cond_br %140#2, %falseResult_26 {handshake.bb = 6 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %trueResult_43, %falseResult_44 = cond_br %140#0, %137 {handshake.bb = 6 : ui32, handshake.name = "cond_br21"} : <i1>, <i5>
    sink %falseResult_44 {handshake.name = "sink5"} : <i5>
    %141 = buffer %falseResult_30, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer32"} : <i32>
    %trueResult_45, %falseResult_46 = cond_br %140#3, %141 {handshake.bb = 6 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %142 = buffer %140#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer33"} : <i1>
    %trueResult_47, %falseResult_48 = cond_br %142, %falseResult_32 {handshake.bb = 6 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    %trueResult_49, %falseResult_50 = cond_br %140#5, %falseResult_38 {handshake.bb = 6 : ui32, handshake.name = "cond_br24"} : <i1>, <>
    %143:7 = fork [7] %falseResult_50 {handshake.bb = 7 : ui32, handshake.name = "fork22"} : <>
    %144 = constant %143#6 {handshake.bb = 7 : ui32, handshake.name = "constant2", value = 4 : i32} : <>, <i32>
    %145 = constant %143#0 {handshake.bb = 7 : ui32, handshake.name = "constant9", value = 0 : i2} : <>, <i2>
    %addressResult_51, %dataResult_52 = store[%145] %falseResult_46 {handshake.bb = 7 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i2>, <i32>, <i2>, <i32>
    %146 = constant %143#1 {handshake.bb = 7 : ui32, handshake.name = "constant10", value = 1 : i2} : <>, <i2>
    %addressResult_53, %dataResult_54 = store[%146] %falseResult_42 {handshake.bb = 7 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store4"} : <i2>, <i32>, <i2>, <i32>
    %147 = constant %143#3 {handshake.bb = 7 : ui32, handshake.name = "constant29", value = -2 : i2} : <>, <i2>
    %addressResult_55, %dataResult_56 = store[%147] %falseResult_48 {handshake.bb = 7 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store5"} : <i2>, <i32>, <i2>, <i32>
    %148 = constant %143#2 {handshake.bb = 7 : ui32, handshake.name = "constant30", value = -1 : i2} : <>, <i2>
    %addressResult_57, %dataResult_58 = store[%148] %falseResult_40 {handshake.bb = 7 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store6"} : <i2>, <i32>, <i2>, <i32>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %memEnd_0, %memEnd, %0#1 : <>, <>, <>
  }
}

