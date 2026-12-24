module {
  handshake.func @countnegative(%arg0: memref<400xi32>, %arg1: memref<4xi32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["Array", "result", "Array_start", "result_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 5.000000e-01 : f64, "1" = 5.000000e-01 : f64, "2" = 0.33333332999999998 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32, 5 : ui32, 2 : ui32], "1" = [4 : ui32, 5 : ui32, 2 : ui32], "2" = [2 : ui32, 4 : ui32, 5 : ui32, 6 : ui32, 1 : ui32]}>, resNames = ["Array_end", "result_end", "end"]} {
    %0:3 = fork [3] %arg4 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg1 : memref<4xi32>] %arg3 (%174, %addressResult_51, %dataResult_52, %addressResult_53, %dataResult_54, %addressResult_55, %dataResult_56, %addressResult_57, %dataResult_58) %173#5 {connectedBlocks = [7 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "10": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "9": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller2"} :    (!handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>) -> ()
    %outputs:3, %memEnd_0 = mem_controller[%arg0 : memref<400xi32>] %arg2 (%addressResult, %addressResult_17, %addressResult_19) %173#4 {connectedBlocks = [2 : i32, 3 : i32, 4 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i9>, !handshake.channel<i9>, !handshake.channel<i9>) -> (!handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2:2 = fork [2] %1 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i1>
    %3 = extui %2#1 {handshake.bb = 0 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %4:4 = fork [4] %3 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i32>
    %5 = extui %2#0 {handshake.bb = 1 : ui32, handshake.name = "extui7"} : <i1> to <i5>
    %6 = buffer %16#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i1>
    %7 = buffer %trueResult_39, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i32>
    %8 = mux %6 [%4#0, %7] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %9 = buffer %16#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i1>
    %10 = mux %9 [%4#1, %trueResult_41] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %11 = mux %16#0 [%5, %trueResult_43] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i5>, <i5>] to <i5>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i5>
    %13:2 = fork [2] %12 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i5>
    %14 = mux %16#3 [%4#2, %trueResult_45] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %15 = mux %16#4 [%4#3, %trueResult_47] {handshake.bb = 1 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%0#2, %trueResult_49]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %16:5 = fork [5] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %17:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %18 = buffer %8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %19 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %20 = constant %17#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %21 = extui %20 {handshake.bb = 2 : ui32, handshake.name = "extui8"} : <i1> to <i5>
    %22 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %23 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %24 = buffer %42#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i1>
    %25 = mux %24 [%18, %trueResult_23] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %26 = buffer %42#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i1>
    %27 = mux %26 [%19, %trueResult_25] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %28 = mux %42#2 [%21, %trueResult_27] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i5>, <i5>] to <i5>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i5>
    %30:2 = fork [2] %29 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i5>
    %31 = extui %30#0 {handshake.bb = 2 : ui32, handshake.name = "extui9"} : <i5> to <i9>
    %32 = buffer %22, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i32>
    %33 = buffer %42#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i1>
    %34 = mux %33 [%32, %trueResult_29] {handshake.bb = 2 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %35 = mux %42#6 [%23, %trueResult_31] {handshake.bb = 2 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %36 = mux %42#1 [%13#1, %trueResult_33] {handshake.bb = 2 : ui32, handshake.name = "mux10"} : <i1>, [<i5>, <i5>] to <i5>
    %37 = mux %42#0 [%13#0, %trueResult_35] {handshake.bb = 2 : ui32, handshake.name = "mux11"} : <i1>, [<i5>, <i5>] to <i5>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i5>
    %39:2 = fork [2] %38 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i5>
    %40 = extui %39#1 {handshake.bb = 2 : ui32, handshake.name = "extui10"} : <i5> to <i64>
    %41:2 = fork [2] %40 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i64>
    %result_1, %index_2 = control_merge [%17#1, %trueResult_37]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %42:7 = fork [7] %index_2 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i1>
    %43 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %44 = constant %43 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = -1 : i32} : <>, <i32>
    %45 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %46 = constant %45 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 4 : i64} : <>, <i64>
    %47 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %48 = constant %47 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 2 : i64} : <>, <i64>
    %49 = shli %41#0, %48 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %50 = trunci %49 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i9>
    %51 = shli %41#1, %46 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %52 = trunci %51 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i9>
    %53 = addi %50, %52 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i9>
    %54 = addi %53, %31 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i9>
    %addressResult, %dataResult = load[%54] %outputs#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i9>, <i32>, <i9>, <i32>
    %55 = cmpi sgt, %dataResult, %44 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i32>
    %56:8 = fork [8] %55 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i1>
    %57 = buffer %36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i5>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i5>
    %trueResult, %falseResult = cond_br %56#1, %58 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i5>
    %59 = buffer %39#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i5>
    %trueResult_3, %falseResult_4 = cond_br %56#0, %59 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i5>
    %60 = buffer %25, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %trueResult_5, %falseResult_6 = cond_br %56#7, %60 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %61 = buffer %27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i32>
    %63 = buffer %56#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i1>
    %trueResult_7, %falseResult_8 = cond_br %63, %62 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %64 = buffer %30#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i5>
    %trueResult_9, %falseResult_10 = cond_br %56#2, %64 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i5>
    %65 = buffer %34, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i32>
    %66 = buffer %56#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i1>
    %trueResult_11, %falseResult_12 = cond_br %66, %65 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %67 = buffer %35, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i32>
    %69 = buffer %56#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i1>
    %trueResult_13, %falseResult_14 = cond_br %69, %68 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %70 = buffer %result_1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <>
    %trueResult_15, %falseResult_16 = cond_br %56#3, %70 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %71 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i5>
    %72:2 = fork [2] %71 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i5>
    %73 = buffer %trueResult_3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i5>
    %74:2 = fork [2] %trueResult_9 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i5>
    %75 = buffer %74#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i5>
    %76 = extui %75 {handshake.bb = 3 : ui32, handshake.name = "extui11"} : <i5> to <i9>
    %77 = buffer %trueResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %78 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %79 = constant %78 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 1 : i32} : <>, <i32>
    %80 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %81 = constant %80 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 4 : i64} : <>, <i64>
    %82 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %83 = constant %82 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 2 : i64} : <>, <i64>
    %84 = extui %72#1 {handshake.bb = 3 : ui32, handshake.name = "extui2"} : <i5> to <i64>
    %85:2 = fork [2] %84 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i64>
    %86 = shli %85#1, %83 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %87 = trunci %86 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i64> to <i9>
    %88 = shli %85#0, %81 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i64>
    %89 = trunci %88 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i64> to <i9>
    %90 = addi %87, %89 {handshake.bb = 3 : ui32, handshake.name = "addi10"} : <i9>
    %91 = addi %90, %76 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i9>
    %addressResult_17, %dataResult_18 = load[%91] %outputs#1 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i9>, <i32>, <i9>, <i32>
    %92 = buffer %trueResult_11, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i32>
    %93 = addi %92, %dataResult_18 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %94 = addi %trueResult_7, %79 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %95:2 = fork [2] %falseResult {handshake.bb = 4 : ui32, handshake.name = "fork14"} : <i5>
    %96:2 = fork [2] %falseResult_10 {handshake.bb = 4 : ui32, handshake.name = "fork15"} : <i5>
    %97 = extui %96#0 {handshake.bb = 4 : ui32, handshake.name = "extui12"} : <i5> to <i9>
    %98 = source {handshake.bb = 4 : ui32, handshake.name = "source6"} : <>
    %99 = constant %98 {handshake.bb = 4 : ui32, handshake.name = "constant18", value = 1 : i32} : <>, <i32>
    %100 = source {handshake.bb = 4 : ui32, handshake.name = "source7"} : <>
    %101 = constant %100 {handshake.bb = 4 : ui32, handshake.name = "constant19", value = 4 : i64} : <>, <i64>
    %102 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %103 = constant %102 {handshake.bb = 4 : ui32, handshake.name = "constant20", value = 2 : i64} : <>, <i64>
    %104 = extui %95#1 {handshake.bb = 4 : ui32, handshake.name = "extui4"} : <i5> to <i64>
    %105:2 = fork [2] %104 {handshake.bb = 4 : ui32, handshake.name = "fork16"} : <i64>
    %106 = shli %105#1, %103 {handshake.bb = 4 : ui32, handshake.name = "shli4"} : <i64>
    %107 = trunci %106 {handshake.bb = 4 : ui32, handshake.name = "trunci4"} : <i64> to <i9>
    %108 = shli %105#0, %101 {handshake.bb = 4 : ui32, handshake.name = "shli5"} : <i64>
    %109 = trunci %108 {handshake.bb = 4 : ui32, handshake.name = "trunci5"} : <i64> to <i9>
    %110 = addi %107, %109 {handshake.bb = 4 : ui32, handshake.name = "addi11"} : <i9>
    %111 = addi %110, %97 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i9>
    %addressResult_19, %dataResult_20 = load[%111] %outputs#2 {handshake.bb = 4 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i9>, <i32>, <i9>, <i32>
    %112 = buffer %falseResult_14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer35"} : <i32>
    %113 = addi %112, %dataResult_20 {handshake.bb = 4 : ui32, handshake.name = "addi5"} : <i32>
    %114 = addi %falseResult_6, %99 {handshake.bb = 4 : ui32, handshake.name = "addi6"} : <i32>
    %115 = buffer %95#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer33"} : <i5>
    %116 = buffer %falseResult_4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer34"} : <i5>
    %117 = buffer %133#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer48"} : <i1>
    %118 = mux %117 [%77, %113] {handshake.bb = 5 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %119 = buffer %133#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer49"} : <i1>
    %120 = mux %119 [%93, %falseResult_12] {handshake.bb = 5 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %121 = buffer %94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer32"} : <i32>
    %122 = buffer %133#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer50"} : <i1>
    %123 = mux %122 [%121, %falseResult_8] {handshake.bb = 5 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %124 = mux %133#6 [%trueResult_5, %114] {handshake.bb = 5 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %125 = buffer %133#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer47"} : <i1>
    %126 = mux %125 [%72#0, %115] {handshake.bb = 5 : ui32, handshake.name = "mux16"} : <i1>, [<i5>, <i5>] to <i5>
    %127 = buffer %133#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer46"} : <i1>
    %128 = mux %127 [%73, %116] {handshake.bb = 5 : ui32, handshake.name = "mux17"} : <i1>, [<i5>, <i5>] to <i5>
    %129 = mux %133#2 [%74#1, %96#1] {handshake.bb = 5 : ui32, handshake.name = "mux18"} : <i1>, [<i5>, <i5>] to <i5>
    %130 = buffer %129, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer44"} : <i5>
    %131 = extui %130 {handshake.bb = 5 : ui32, handshake.name = "extui13"} : <i5> to <i6>
    %132 = constant %135 {handshake.bb = 5 : ui32, handshake.name = "constant5", value = 1 : i6} : <>, <i6>
    %result_21, %index_22 = control_merge [%trueResult_15, %falseResult_16]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %133:7 = fork [7] %index_22 {handshake.bb = 5 : ui32, handshake.name = "fork17"} : <i1>
    %134 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %135 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %136 = addi %131, %132 {handshake.bb = 5 : ui32, handshake.name = "addi7"} : <i6>
    %137:2 = fork [2] %136 {handshake.bb = 5 : ui32, handshake.name = "fork18"} : <i6>
    %138 = buffer %137#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer51"} : <i6>
    %139 = trunci %138 {handshake.bb = 5 : ui32, handshake.name = "trunci6"} : <i6> to <i5>
    %140 = constant %134 {handshake.bb = 5 : ui32, handshake.name = "constant6", value = 20 : i6} : <>, <i6>
    %141 = buffer %137#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer52"} : <i6>
    %142 = cmpi ult, %141, %140 {handshake.bb = 5 : ui32, handshake.name = "cmpi1"} : <i6>
    %143:8 = fork [8] %142 {handshake.bb = 5 : ui32, handshake.name = "fork19"} : <i1>
    %144 = buffer %124, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer40"} : <i32>
    %145 = buffer %144, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer41"} : <i32>
    %146 = buffer %143#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer53"} : <i1>
    %trueResult_23, %falseResult_24 = cond_br %146, %145 {handshake.bb = 5 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %147 = buffer %123, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer39"} : <i32>
    %148 = buffer %143#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer54"} : <i1>
    %trueResult_25, %falseResult_26 = cond_br %148, %147 {handshake.bb = 5 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_27, %falseResult_28 = cond_br %143#0, %139 {handshake.bb = 5 : ui32, handshake.name = "cond_br13"} : <i1>, <i5>
    sink %falseResult_28 {handshake.name = "sink2"} : <i5>
    %149 = buffer %120, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer37"} : <i32>
    %150 = buffer %149, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer38"} : <i32>
    %151 = buffer %143#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer55"} : <i1>
    %trueResult_29, %falseResult_30 = cond_br %151, %150 {handshake.bb = 5 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %152 = buffer %118, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer36"} : <i32>
    %153 = buffer %143#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer56"} : <i1>
    %trueResult_31, %falseResult_32 = cond_br %153, %152 {handshake.bb = 5 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %154 = buffer %126, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer42"} : <i5>
    %trueResult_33, %falseResult_34 = cond_br %143#2, %154 {handshake.bb = 5 : ui32, handshake.name = "cond_br16"} : <i1>, <i5>
    %155 = buffer %128, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer43"} : <i5>
    %trueResult_35, %falseResult_36 = cond_br %143#1, %155 {handshake.bb = 5 : ui32, handshake.name = "cond_br17"} : <i1>, <i5>
    sink %falseResult_36 {handshake.name = "sink3"} : <i5>
    %156 = buffer %result_21, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer45"} : <>
    %trueResult_37, %falseResult_38 = cond_br %143#7, %156 {handshake.bb = 5 : ui32, handshake.name = "cond_br18"} : <i1>, <>
    %157 = extui %falseResult_34 {handshake.bb = 6 : ui32, handshake.name = "extui14"} : <i5> to <i6>
    %158 = constant %161 {handshake.bb = 6 : ui32, handshake.name = "constant7", value = 1 : i6} : <>, <i6>
    %159 = buffer %falseResult_38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer57"} : <>
    %160 = source {handshake.bb = 6 : ui32, handshake.name = "source11"} : <>
    %161 = source {handshake.bb = 6 : ui32, handshake.name = "source12"} : <>
    %162 = addi %157, %158 {handshake.bb = 6 : ui32, handshake.name = "addi8"} : <i6>
    %163:2 = fork [2] %162 {handshake.bb = 6 : ui32, handshake.name = "fork20"} : <i6>
    %164 = trunci %163#0 {handshake.bb = 6 : ui32, handshake.name = "trunci7"} : <i6> to <i5>
    %165 = constant %160 {handshake.bb = 6 : ui32, handshake.name = "constant8", value = 20 : i6} : <>, <i6>
    %166 = buffer %163#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer60"} : <i6>
    %167 = cmpi ult, %166, %165 {handshake.bb = 6 : ui32, handshake.name = "cmpi2"} : <i6>
    %168:6 = fork [6] %167 {handshake.bb = 6 : ui32, handshake.name = "fork21"} : <i1>
    %trueResult_39, %falseResult_40 = cond_br %168#1, %falseResult_24 {handshake.bb = 6 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    %169 = buffer %falseResult_26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer59"} : <i32>
    %170 = buffer %168#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer62"} : <i1>
    %trueResult_41, %falseResult_42 = cond_br %170, %169 {handshake.bb = 6 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %171 = buffer %164, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer61"} : <i5>
    %trueResult_43, %falseResult_44 = cond_br %168#0, %171 {handshake.bb = 6 : ui32, handshake.name = "cond_br21"} : <i1>, <i5>
    sink %falseResult_44 {handshake.name = "sink5"} : <i5>
    %trueResult_45, %falseResult_46 = cond_br %168#3, %falseResult_30 {handshake.bb = 6 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %172 = buffer %falseResult_32, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer58"} : <i32>
    %trueResult_47, %falseResult_48 = cond_br %168#4, %172 {handshake.bb = 6 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    %trueResult_49, %falseResult_50 = cond_br %168#5, %159 {handshake.bb = 6 : ui32, handshake.name = "cond_br24"} : <i1>, <>
    %173:7 = fork [7] %falseResult_50 {handshake.bb = 7 : ui32, handshake.name = "fork22"} : <>
    %174 = constant %173#6 {handshake.bb = 7 : ui32, handshake.name = "constant2", value = 4 : i32} : <>, <i32>
    %175 = constant %173#0 {handshake.bb = 7 : ui32, handshake.name = "constant9", value = 0 : i2} : <>, <i2>
    %addressResult_51, %dataResult_52 = store[%175] %falseResult_46 {handshake.bb = 7 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i2>, <i32>, <i2>, <i32>
    %176 = constant %173#1 {handshake.bb = 7 : ui32, handshake.name = "constant10", value = 1 : i2} : <>, <i2>
    %addressResult_53, %dataResult_54 = store[%176] %falseResult_42 {handshake.bb = 7 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store4"} : <i2>, <i32>, <i2>, <i32>
    %177 = constant %173#3 {handshake.bb = 7 : ui32, handshake.name = "constant29", value = -2 : i2} : <>, <i2>
    %addressResult_55, %dataResult_56 = store[%177] %falseResult_48 {handshake.bb = 7 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store5"} : <i2>, <i32>, <i2>, <i32>
    %178 = constant %173#2 {handshake.bb = 7 : ui32, handshake.name = "constant30", value = -1 : i2} : <>, <i2>
    %addressResult_57, %dataResult_58 = store[%178] %falseResult_40 {handshake.bb = 7 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store6"} : <i2>, <i32>, <i2>, <i32>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %memEnd_0, %memEnd, %0#1 : <>, <>, <>
  }
}

