module {
  handshake.func @countnegative(%arg0: memref<400xi32>, %arg1: memref<4xi32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["Array", "result", "Array_start", "result_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.250000e-01 : f64, "1" = 0.11111111 : f64, "2" = 0.076923077000000006 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32, 5 : ui32, 2 : ui32], "1" = [4 : ui32, 5 : ui32, 2 : ui32], "2" = [2 : ui32, 4 : ui32, 5 : ui32, 6 : ui32, 1 : ui32]}>, resNames = ["Array_end", "result_end", "end"]} {
    %0:3 = fork [3] %arg4 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg1 : memref<4xi32>] %arg3 (%216, %addressResult_51, %dataResult_52, %addressResult_53, %dataResult_54, %addressResult_55, %dataResult_56, %addressResult_57, %dataResult_58) %215#5 {connectedBlocks = [7 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "10": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "9": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller2"} :    (!handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>) -> ()
    %outputs:3, %memEnd_0 = mem_controller[%arg0 : memref<400xi32>] %arg2 (%addressResult, %addressResult_17, %addressResult_19) %215#4 {connectedBlocks = [2 : i32, 3 : i32, 4 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i9>, !handshake.channel<i9>, !handshake.channel<i9>) -> (!handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2:2 = fork [2] %1 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i1>
    %3 = extui %2#1 {handshake.bb = 0 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %4:4 = fork [4] %3 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i32>
    %5 = extui %2#0 {handshake.bb = 1 : ui32, handshake.name = "extui7"} : <i1> to <i5>
    %6 = mux %15#1 [%4#0, %trueResult_39] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %7 = mux %15#2 [%4#1, %trueResult_41] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %8 = buffer %trueResult_43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer105"} : <i5>
    %9 = mux %15#0 [%5, %8] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i5>, <i5>] to <i5>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i5>
    %11:2 = fork [2] %10 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i5>
    %12 = mux %15#3 [%4#2, %trueResult_45] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %13 = buffer %15#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %14 = mux %13 [%4#3, %trueResult_47] {handshake.bb = 1 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%0#2, %trueResult_49]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %15:5 = fork [5] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %16:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %17 = buffer %6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %19 = buffer %7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %21 = buffer %16#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <>
    %22 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %23 = extui %22 {handshake.bb = 2 : ui32, handshake.name = "extui8"} : <i1> to <i5>
    %24 = buffer %12, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %25 = buffer %24, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %26 = buffer %14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %27 = buffer %26, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i32>
    %28 = buffer %11#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i5>
    %29 = buffer %11#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i5>
    %30 = buffer %trueResult_23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer85"} : <i32>
    %31 = mux %54#3 [%18, %30] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %32 = buffer %trueResult_25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer87"} : <i32>
    %33 = mux %54#4 [%20, %32] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %34 = buffer %trueResult_27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer89"} : <i5>
    %35 = mux %54#2 [%23, %34] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i5>, <i5>] to <i5>
    %36 = buffer %35, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i5>
    %37:2 = fork [2] %36 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i5>
    %38 = buffer %37#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i5>
    %39 = extui %38 {handshake.bb = 2 : ui32, handshake.name = "extui9"} : <i5> to <i9>
    %40 = buffer %25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i32>
    %41 = buffer %54#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer32"} : <i1>
    %42 = buffer %trueResult_29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer90"} : <i32>
    %43 = mux %41 [%40, %42] {handshake.bb = 2 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %44 = buffer %54#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer33"} : <i1>
    %45 = buffer %trueResult_31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer91"} : <i32>
    %46 = mux %44 [%27, %45] {handshake.bb = 2 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %47 = mux %54#1 [%28, %trueResult_33] {handshake.bb = 2 : ui32, handshake.name = "mux10"} : <i1>, [<i5>, <i5>] to <i5>
    %48 = mux %54#0 [%29, %trueResult_35] {handshake.bb = 2 : ui32, handshake.name = "mux11"} : <i1>, [<i5>, <i5>] to <i5>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i5>
    %50:2 = fork [2] %49 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i5>
    %51 = extui %50#1 {handshake.bb = 2 : ui32, handshake.name = "extui10"} : <i5> to <i64>
    %52:2 = fork [2] %51 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i64>
    %result_1, %index_2 = control_merge [%16#1, %trueResult_37]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %53 = buffer %index_2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer31"} : <i1>
    %54:7 = fork [7] %53 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i1>
    %55 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %56 = constant %55 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = -1 : i32} : <>, <i32>
    %57 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %58 = constant %57 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 4 : i64} : <>, <i64>
    %59 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %60 = constant %59 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 2 : i64} : <>, <i64>
    %61 = shli %52#0, %60 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer34"} : <i64>
    %63 = trunci %62 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i9>
    %64 = buffer %52#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <i64>
    %65 = shli %64, %58 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %66 = trunci %65 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i9>
    %67 = addi %63, %66 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i9>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer35"} : <i9>
    %69 = addi %68, %39 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i9>
    %addressResult, %dataResult = load[%69] %outputs#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i9>, <i32>, <i9>, <i32>
    %70 = cmpi sgt, %dataResult, %56 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i32>
    %71 = buffer %70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer36"} : <i1>
    %72:8 = fork [8] %71 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i1>
    %73 = buffer %47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i5>
    %74 = buffer %73, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i5>
    %trueResult, %falseResult = cond_br %72#1, %74 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i5>
    %75 = buffer %50#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i5>
    %trueResult_3, %falseResult_4 = cond_br %72#0, %75 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i5>
    %76 = buffer %31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %77 = buffer %76, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i32>
    %trueResult_5, %falseResult_6 = cond_br %72#7, %77 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %78 = buffer %33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i32>
    %79 = buffer %78, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i32>
    %trueResult_7, %falseResult_8 = cond_br %72#6, %79 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %80 = buffer %37#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i5>
    %trueResult_9, %falseResult_10 = cond_br %72#2, %80 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i5>
    %81 = buffer %43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i32>
    %82 = buffer %81, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i32>
    %trueResult_11, %falseResult_12 = cond_br %72#5, %82 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %83 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i32>
    %84 = buffer %83, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i32>
    %trueResult_13, %falseResult_14 = cond_br %72#4, %84 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %85 = buffer %result_1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <>
    %trueResult_15, %falseResult_16 = cond_br %72#3, %85 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %86 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i5>
    %87:2 = fork [2] %86 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i5>
    %88 = buffer %trueResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <i5>
    %89:2 = fork [2] %88 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i5>
    %90 = buffer %89#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <i5>
    %91 = extui %90 {handshake.bb = 3 : ui32, handshake.name = "extui11"} : <i5> to <i9>
    %92 = buffer %trueResult_15, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <>
    %93 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %94 = constant %93 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 1 : i32} : <>, <i32>
    %95 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %96 = constant %95 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 4 : i64} : <>, <i64>
    %97 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %98 = constant %97 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 2 : i64} : <>, <i64>
    %99 = extui %87#1 {handshake.bb = 3 : ui32, handshake.name = "extui2"} : <i5> to <i64>
    %100:2 = fork [2] %99 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i64>
    %101 = shli %100#1, %98 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %102 = trunci %101 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i64> to <i9>
    %103 = shli %100#0, %96 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i64>
    %104 = trunci %103 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i64> to <i9>
    %105 = addi %102, %104 {handshake.bb = 3 : ui32, handshake.name = "addi10"} : <i9>
    %106 = buffer %105, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer46"} : <i9>
    %107 = addi %106, %91 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i9>
    %addressResult_17, %dataResult_18 = load[%107] %outputs#1 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i9>, <i32>, <i9>, <i32>
    %108 = buffer %trueResult_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer45"} : <i32>
    %109 = addi %108, %dataResult_18 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %110 = buffer %trueResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <i32>
    %111 = addi %110, %94 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %112 = buffer %trueResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i32>
    %113:2 = fork [2] %falseResult {handshake.bb = 4 : ui32, handshake.name = "fork14"} : <i5>
    %114 = buffer %falseResult_10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer37"} : <i5>
    %115:2 = fork [2] %114 {handshake.bb = 4 : ui32, handshake.name = "fork15"} : <i5>
    %116 = extui %115#0 {handshake.bb = 4 : ui32, handshake.name = "extui12"} : <i5> to <i9>
    %117 = buffer %falseResult_16, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer39"} : <>
    %118 = source {handshake.bb = 4 : ui32, handshake.name = "source6"} : <>
    %119 = constant %118 {handshake.bb = 4 : ui32, handshake.name = "constant18", value = 1 : i32} : <>, <i32>
    %120 = source {handshake.bb = 4 : ui32, handshake.name = "source7"} : <>
    %121 = constant %120 {handshake.bb = 4 : ui32, handshake.name = "constant19", value = 4 : i64} : <>, <i64>
    %122 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %123 = constant %122 {handshake.bb = 4 : ui32, handshake.name = "constant20", value = 2 : i64} : <>, <i64>
    %124 = extui %113#1 {handshake.bb = 4 : ui32, handshake.name = "extui4"} : <i5> to <i64>
    %125 = buffer %124, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer58"} : <i64>
    %126:2 = fork [2] %125 {handshake.bb = 4 : ui32, handshake.name = "fork16"} : <i64>
    %127 = shli %126#1, %123 {handshake.bb = 4 : ui32, handshake.name = "shli4"} : <i64>
    %128 = trunci %127 {handshake.bb = 4 : ui32, handshake.name = "trunci4"} : <i64> to <i9>
    %129 = shli %126#0, %121 {handshake.bb = 4 : ui32, handshake.name = "shli5"} : <i64>
    %130 = trunci %129 {handshake.bb = 4 : ui32, handshake.name = "trunci5"} : <i64> to <i9>
    %131 = addi %128, %130 {handshake.bb = 4 : ui32, handshake.name = "addi11"} : <i9>
    %132 = buffer %116, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer55"} : <i9>
    %133 = buffer %131, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer59"} : <i9>
    %134 = addi %133, %132 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i9>
    %addressResult_19, %dataResult_20 = load[%134] %outputs#2 {handshake.bb = 4 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i9>, <i32>, <i9>, <i32>
    %135 = buffer %falseResult_14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer57"} : <i32>
    %136 = addi %135, %dataResult_20 {handshake.bb = 4 : ui32, handshake.name = "addi5"} : <i32>
    %137 = buffer %falseResult_6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer53"} : <i32>
    %138 = addi %137, %119 {handshake.bb = 4 : ui32, handshake.name = "addi6"} : <i32>
    %139 = buffer %falseResult_12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer56"} : <i32>
    %140 = buffer %falseResult_8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer54"} : <i32>
    %141 = buffer %113#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer51"} : <i5>
    %142 = buffer %falseResult_4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer52"} : <i5>
    %143 = buffer %trueResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer47"} : <i32>
    %144 = buffer %136, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer60"} : <i32>
    %145 = buffer %164#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer76"} : <i1>
    %146 = mux %145 [%143, %144] {handshake.bb = 5 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %147 = buffer %109, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer48"} : <i32>
    %148 = buffer %164#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer77"} : <i1>
    %149 = mux %148 [%147, %139] {handshake.bb = 5 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %150 = buffer %111, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer49"} : <i32>
    %151 = buffer %164#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer78"} : <i1>
    %152 = mux %151 [%150, %140] {handshake.bb = 5 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %153 = buffer %138, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer61"} : <i32>
    %154 = mux %164#6 [%112, %153] {handshake.bb = 5 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %155 = mux %164#1 [%87#0, %141] {handshake.bb = 5 : ui32, handshake.name = "mux16"} : <i1>, [<i5>, <i5>] to <i5>
    %156 = buffer %trueResult_3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer50"} : <i5>
    %157 = mux %164#0 [%156, %142] {handshake.bb = 5 : ui32, handshake.name = "mux17"} : <i1>, [<i5>, <i5>] to <i5>
    %158 = buffer %115#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer62"} : <i5>
    %159 = mux %164#2 [%89#1, %158] {handshake.bb = 5 : ui32, handshake.name = "mux18"} : <i1>, [<i5>, <i5>] to <i5>
    %160 = buffer %159, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer73"} : <i5>
    %161 = buffer %160, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer74"} : <i5>
    %162 = extui %161 {handshake.bb = 5 : ui32, handshake.name = "extui13"} : <i5> to <i6>
    %163 = constant %166 {handshake.bb = 5 : ui32, handshake.name = "constant5", value = 1 : i6} : <>, <i6>
    %result_21, %index_22 = control_merge [%92, %117]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %164:7 = fork [7] %index_22 {handshake.bb = 5 : ui32, handshake.name = "fork17"} : <i1>
    %165 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %166 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %167 = addi %162, %163 {handshake.bb = 5 : ui32, handshake.name = "addi7"} : <i6>
    %168 = buffer %167, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer79"} : <i6>
    %169:2 = fork [2] %168 {handshake.bb = 5 : ui32, handshake.name = "fork18"} : <i6>
    %170 = trunci %169#0 {handshake.bb = 5 : ui32, handshake.name = "trunci6"} : <i6> to <i5>
    %171 = constant %165 {handshake.bb = 5 : ui32, handshake.name = "constant6", value = 20 : i6} : <>, <i6>
    %172 = cmpi ult, %169#1, %171 {handshake.bb = 5 : ui32, handshake.name = "cmpi1"} : <i6>
    %173:8 = fork [8] %172 {handshake.bb = 5 : ui32, handshake.name = "fork19"} : <i1>
    %174 = buffer %154, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer67"} : <i32>
    %175 = buffer %174, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer68"} : <i32>
    %trueResult_23, %falseResult_24 = cond_br %173#3, %175 {handshake.bb = 5 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %176 = buffer %152, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer66"} : <i32>
    %trueResult_25, %falseResult_26 = cond_br %173#4, %176 {handshake.bb = 5 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_27, %falseResult_28 = cond_br %173#0, %170 {handshake.bb = 5 : ui32, handshake.name = "cond_br13"} : <i1>, <i5>
    sink %falseResult_28 {handshake.name = "sink2"} : <i5>
    %177 = buffer %149, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer64"} : <i32>
    %178 = buffer %177, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer65"} : <i32>
    %179 = buffer %173#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer82"} : <i1>
    %trueResult_29, %falseResult_30 = cond_br %179, %178 {handshake.bb = 5 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %180 = buffer %146, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer63"} : <i32>
    %181 = buffer %173#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer83"} : <i1>
    %trueResult_31, %falseResult_32 = cond_br %181, %180 {handshake.bb = 5 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %182 = buffer %155, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer69"} : <i5>
    %183 = buffer %182, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer70"} : <i5>
    %184 = buffer %173#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer81"} : <i1>
    %trueResult_33, %falseResult_34 = cond_br %184, %183 {handshake.bb = 5 : ui32, handshake.name = "cond_br16"} : <i1>, <i5>
    %185 = buffer %157, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer71"} : <i5>
    %186 = buffer %185, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer72"} : <i5>
    %187 = buffer %173#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer80"} : <i1>
    %trueResult_35, %falseResult_36 = cond_br %187, %186 {handshake.bb = 5 : ui32, handshake.name = "cond_br17"} : <i1>, <i5>
    sink %falseResult_36 {handshake.name = "sink3"} : <i5>
    %188 = buffer %result_21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer75"} : <>
    %189 = buffer %173#7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer84"} : <i1>
    %trueResult_37, %falseResult_38 = cond_br %189, %188 {handshake.bb = 5 : ui32, handshake.name = "cond_br18"} : <i1>, <>
    %190 = buffer %falseResult_32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer92"} : <i32>
    %191 = buffer %falseResult_26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer88"} : <i32>
    %192 = buffer %falseResult_24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer86"} : <i32>
    %193 = buffer %falseResult_34, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer97"} : <i5>
    %194 = extui %193 {handshake.bb = 6 : ui32, handshake.name = "extui14"} : <i5> to <i6>
    %195 = constant %197 {handshake.bb = 6 : ui32, handshake.name = "constant7", value = 1 : i6} : <>, <i6>
    %196 = source {handshake.bb = 6 : ui32, handshake.name = "source11"} : <>
    %197 = source {handshake.bb = 6 : ui32, handshake.name = "source12"} : <>
    %198 = addi %194, %195 {handshake.bb = 6 : ui32, handshake.name = "addi8"} : <i6>
    %199:2 = fork [2] %198 {handshake.bb = 6 : ui32, handshake.name = "fork20"} : <i6>
    %200 = trunci %199#0 {handshake.bb = 6 : ui32, handshake.name = "trunci7"} : <i6> to <i5>
    %201 = constant %196 {handshake.bb = 6 : ui32, handshake.name = "constant8", value = 20 : i6} : <>, <i6>
    %202 = buffer %199#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer98"} : <i6>
    %203 = cmpi ult, %202, %201 {handshake.bb = 6 : ui32, handshake.name = "cmpi2"} : <i6>
    %204:6 = fork [6] %203 {handshake.bb = 6 : ui32, handshake.name = "fork21"} : <i1>
    %205 = buffer %192, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer96"} : <i32>
    %206 = buffer %204#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer100"} : <i1>
    %trueResult_39, %falseResult_40 = cond_br %206, %205 {handshake.bb = 6 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    %207 = buffer %191, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer95"} : <i32>
    %208 = buffer %204#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer101"} : <i1>
    %trueResult_41, %falseResult_42 = cond_br %208, %207 {handshake.bb = 6 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %209 = buffer %200, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer99"} : <i5>
    %trueResult_43, %falseResult_44 = cond_br %204#0, %209 {handshake.bb = 6 : ui32, handshake.name = "cond_br21"} : <i1>, <i5>
    sink %falseResult_44 {handshake.name = "sink5"} : <i5>
    %210 = buffer %falseResult_30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer94"} : <i32>
    %211 = buffer %204#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer102"} : <i1>
    %trueResult_45, %falseResult_46 = cond_br %211, %210 {handshake.bb = 6 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %212 = buffer %190, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer93"} : <i32>
    %213 = buffer %204#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer103"} : <i1>
    %trueResult_47, %falseResult_48 = cond_br %213, %212 {handshake.bb = 6 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    %214 = buffer %204#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer104"} : <i1>
    %trueResult_49, %falseResult_50 = cond_br %214, %falseResult_38 {handshake.bb = 6 : ui32, handshake.name = "cond_br24"} : <i1>, <>
    %215:7 = fork [7] %falseResult_50 {handshake.bb = 7 : ui32, handshake.name = "fork22"} : <>
    %216 = constant %215#6 {handshake.bb = 7 : ui32, handshake.name = "constant2", value = 4 : i32} : <>, <i32>
    %217 = constant %215#0 {handshake.bb = 7 : ui32, handshake.name = "constant9", value = 0 : i2} : <>, <i2>
    %addressResult_51, %dataResult_52 = store[%217] %falseResult_46 {handshake.bb = 7 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i2>, <i32>, <i2>, <i32>
    %218 = constant %215#1 {handshake.bb = 7 : ui32, handshake.name = "constant10", value = 1 : i2} : <>, <i2>
    %addressResult_53, %dataResult_54 = store[%218] %falseResult_42 {handshake.bb = 7 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store4"} : <i2>, <i32>, <i2>, <i32>
    %219 = constant %215#3 {handshake.bb = 7 : ui32, handshake.name = "constant29", value = -2 : i2} : <>, <i2>
    %addressResult_55, %dataResult_56 = store[%219] %falseResult_48 {handshake.bb = 7 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store5"} : <i2>, <i32>, <i2>, <i32>
    %220 = constant %215#2 {handshake.bb = 7 : ui32, handshake.name = "constant30", value = -1 : i2} : <>, <i2>
    %addressResult_57, %dataResult_58 = store[%220] %falseResult_40 {handshake.bb = 7 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store6"} : <i2>, <i32>, <i2>, <i32>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %memEnd_0, %memEnd, %0#1 : <>, <>, <>
  }
}

