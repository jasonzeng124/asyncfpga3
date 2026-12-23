module {
  handshake.func @countnegative(%arg0: memref<400xi32>, %arg1: memref<4xi32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["Array", "result", "Array_start", "result_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.33333332999999998 : f64, "1" = 0.33333332999999998 : f64, "2" = 0.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32, 5 : ui32, 2 : ui32], "1" = [4 : ui32, 5 : ui32, 2 : ui32], "2" = [2 : ui32, 4 : ui32, 5 : ui32, 6 : ui32, 1 : ui32]}>, resNames = ["Array_end", "result_end", "end"]} {
    %0:3 = fork [3] %arg4 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg1 : memref<4xi32>] %arg3 (%189, %addressResult_51, %dataResult_52, %addressResult_53, %dataResult_54, %addressResult_55, %dataResult_56, %addressResult_57, %dataResult_58) %188#5 {connectedBlocks = [7 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "10": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "9": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller2"} :    (!handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>) -> ()
    %outputs:3, %memEnd_0 = mem_controller[%arg0 : memref<400xi32>] %arg2 (%addressResult, %addressResult_17, %addressResult_19) %188#4 {connectedBlocks = [2 : i32, 3 : i32, 4 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i9>, !handshake.channel<i9>, !handshake.channel<i9>) -> (!handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2:2 = fork [2] %1 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i1>
    %3 = extui %2#1 {handshake.bb = 0 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %4:4 = fork [4] %3 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i32>
    %5 = extui %2#0 {handshake.bb = 1 : ui32, handshake.name = "extui7"} : <i1> to <i5>
    %6 = mux %15#1 [%4#0, %trueResult_39] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %7 = mux %15#2 [%4#1, %trueResult_41] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %8 = mux %15#0 [%5, %trueResult_43] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i5>, <i5>] to <i5>
    %9 = buffer %8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i5>
    %10:2 = fork [2] %9 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i5>
    %11 = buffer %15#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %12 = mux %11 [%4#2, %trueResult_45] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %13 = buffer %15#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %14 = mux %13 [%4#3, %trueResult_47] {handshake.bb = 1 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%0#2, %trueResult_49]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %15:5 = fork [5] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %16:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %17 = buffer %6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %18 = buffer %7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %20 = constant %16#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %21 = extui %20 {handshake.bb = 2 : ui32, handshake.name = "extui8"} : <i1> to <i5>
    %22 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %23 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %24 = buffer %10#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i5>
    %25 = buffer %17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %26 = buffer %50#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <i1>
    %27 = buffer %trueResult_23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer70"} : <i32>
    %28 = mux %26 [%25, %27] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %29 = mux %50#4 [%19, %trueResult_25] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %30 = mux %50#2 [%21, %trueResult_27] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i5>, <i5>] to <i5>
    %31 = buffer %30, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i5>
    %32:2 = fork [2] %31 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i5>
    %33 = buffer %32#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i5>
    %34 = extui %33 {handshake.bb = 2 : ui32, handshake.name = "extui9"} : <i5> to <i9>
    %35 = buffer %22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i32>
    %36 = buffer %50#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <i1>
    %37 = mux %36 [%35, %trueResult_29] {handshake.bb = 2 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %38 = buffer %23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %39 = buffer %50#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer31"} : <i1>
    %40 = mux %39 [%38, %trueResult_31] {handshake.bb = 2 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %41 = buffer %24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i5>
    %42 = buffer %trueResult_33, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer74"} : <i5>
    %43 = mux %50#1 [%41, %42] {handshake.bb = 2 : ui32, handshake.name = "mux10"} : <i1>, [<i5>, <i5>] to <i5>
    %44 = buffer %10#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i5>
    %45 = mux %50#0 [%44, %trueResult_35] {handshake.bb = 2 : ui32, handshake.name = "mux11"} : <i1>, [<i5>, <i5>] to <i5>
    %46 = buffer %45, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i5>
    %47:2 = fork [2] %46 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i5>
    %48 = extui %47#1 {handshake.bb = 2 : ui32, handshake.name = "extui10"} : <i5> to <i64>
    %49:2 = fork [2] %48 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i64>
    %result_1, %index_2 = control_merge [%16#1, %trueResult_37]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %50:7 = fork [7] %index_2 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i1>
    %51 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %52 = constant %51 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = -1 : i32} : <>, <i32>
    %53 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %54 = constant %53 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 4 : i64} : <>, <i64>
    %55 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %56 = constant %55 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 2 : i64} : <>, <i64>
    %57 = shli %49#0, %56 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer32"} : <i64>
    %59 = trunci %58 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i9>
    %60 = shli %49#1, %54 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer33"} : <i64>
    %62 = trunci %61 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i9>
    %63 = addi %59, %62 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i9>
    %64 = addi %63, %34 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i9>
    %addressResult, %dataResult = load[%64] %outputs#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i9>, <i32>, <i9>, <i32>
    %65 = cmpi sgt, %dataResult, %52 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i32>
    %66:8 = fork [8] %65 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i1>
    %67 = buffer %43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i5>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i5>
    %trueResult, %falseResult = cond_br %66#1, %68 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i5>
    %69 = buffer %47#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i5>
    %trueResult_3, %falseResult_4 = cond_br %66#0, %69 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i5>
    %70 = buffer %28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %71 = buffer %70, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i32>
    %trueResult_5, %falseResult_6 = cond_br %66#7, %71 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %72 = buffer %29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i32>
    %73 = buffer %72, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i32>
    %trueResult_7, %falseResult_8 = cond_br %66#6, %73 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %74 = buffer %32#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i5>
    %trueResult_9, %falseResult_10 = cond_br %66#2, %74 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i5>
    %75 = buffer %37, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i32>
    %trueResult_11, %falseResult_12 = cond_br %66#5, %75 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %76 = buffer %40, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i32>
    %77 = buffer %76, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i32>
    %trueResult_13, %falseResult_14 = cond_br %66#4, %77 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %78 = buffer %result_1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <>
    %trueResult_15, %falseResult_16 = cond_br %66#3, %78 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %79 = buffer %trueResult, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i5>
    %80:2 = fork [2] %79 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i5>
    %81 = buffer %trueResult_3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i5>
    %82:2 = fork [2] %trueResult_9 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i5>
    %83 = extui %82#0 {handshake.bb = 3 : ui32, handshake.name = "extui11"} : <i5> to <i9>
    %84 = buffer %trueResult_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i32>
    %85 = buffer %trueResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i32>
    %86 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %87 = constant %86 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 1 : i32} : <>, <i32>
    %88 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %89 = constant %88 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 4 : i64} : <>, <i64>
    %90 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %91 = constant %90 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 2 : i64} : <>, <i64>
    %92 = extui %80#1 {handshake.bb = 3 : ui32, handshake.name = "extui2"} : <i5> to <i64>
    %93:2 = fork [2] %92 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i64>
    %94 = shli %93#1, %91 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %95 = trunci %94 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i64> to <i9>
    %96 = shli %93#0, %89 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i64>
    %97 = trunci %96 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i64> to <i9>
    %98 = addi %95, %97 {handshake.bb = 3 : ui32, handshake.name = "addi10"} : <i9>
    %99 = buffer %83, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer45"} : <i9>
    %100 = addi %98, %99 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i9>
    %101 = buffer %100, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer47"} : <i9>
    %addressResult_17, %dataResult_18 = load[%101] %outputs#1 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i9>, <i32>, <i9>, <i32>
    %102 = addi %84, %dataResult_18 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %103 = addi %trueResult_7, %87 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %104 = buffer %trueResult_5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <i32>
    %105 = buffer %82#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <i5>
    %106 = buffer %trueResult_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer46"} : <>
    %107 = buffer %falseResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer35"} : <i5>
    %108:2 = fork [2] %107 {handshake.bb = 4 : ui32, handshake.name = "fork14"} : <i5>
    %109 = buffer %falseResult_4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer37"} : <i5>
    %110 = buffer %falseResult_6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer38"} : <i32>
    %111:2 = fork [2] %falseResult_10 {handshake.bb = 4 : ui32, handshake.name = "fork15"} : <i5>
    %112 = buffer %111#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer49"} : <i5>
    %113 = extui %112 {handshake.bb = 4 : ui32, handshake.name = "extui12"} : <i5> to <i9>
    %114 = buffer %falseResult_12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer40"} : <i32>
    %115 = buffer %falseResult_14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer42"} : <i32>
    %116 = source {handshake.bb = 4 : ui32, handshake.name = "source6"} : <>
    %117 = constant %116 {handshake.bb = 4 : ui32, handshake.name = "constant18", value = 1 : i32} : <>, <i32>
    %118 = source {handshake.bb = 4 : ui32, handshake.name = "source7"} : <>
    %119 = constant %118 {handshake.bb = 4 : ui32, handshake.name = "constant19", value = 4 : i64} : <>, <i64>
    %120 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %121 = constant %120 {handshake.bb = 4 : ui32, handshake.name = "constant20", value = 2 : i64} : <>, <i64>
    %122 = extui %108#1 {handshake.bb = 4 : ui32, handshake.name = "extui4"} : <i5> to <i64>
    %123:2 = fork [2] %122 {handshake.bb = 4 : ui32, handshake.name = "fork16"} : <i64>
    %124 = shli %123#1, %121 {handshake.bb = 4 : ui32, handshake.name = "shli4"} : <i64>
    %125 = trunci %124 {handshake.bb = 4 : ui32, handshake.name = "trunci4"} : <i64> to <i9>
    %126 = shli %123#0, %119 {handshake.bb = 4 : ui32, handshake.name = "shli5"} : <i64>
    %127 = trunci %126 {handshake.bb = 4 : ui32, handshake.name = "trunci5"} : <i64> to <i9>
    %128 = buffer %125, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer51"} : <i9>
    %129 = buffer %127, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer52"} : <i9>
    %130 = addi %128, %129 {handshake.bb = 4 : ui32, handshake.name = "addi11"} : <i9>
    %131 = addi %130, %113 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i9>
    %addressResult_19, %dataResult_20 = load[%131] %outputs#2 {handshake.bb = 4 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i9>, <i32>, <i9>, <i32>
    %132 = addi %115, %dataResult_20 {handshake.bb = 4 : ui32, handshake.name = "addi5"} : <i32>
    %133 = addi %110, %117 {handshake.bb = 4 : ui32, handshake.name = "addi6"} : <i32>
    %134 = buffer %falseResult_16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer50"} : <>
    %135 = buffer %151#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer63"} : <i1>
    %136 = mux %135 [%85, %132] {handshake.bb = 5 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %137 = buffer %151#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer64"} : <i1>
    %138 = mux %137 [%102, %114] {handshake.bb = 5 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %139 = buffer %103, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer48"} : <i32>
    %140 = buffer %falseResult_8, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer53"} : <i32>
    %141 = mux %151#5 [%139, %140] {handshake.bb = 5 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %142 = buffer %151#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer65"} : <i1>
    %143 = mux %142 [%104, %133] {handshake.bb = 5 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %144 = mux %151#1 [%80#0, %108#0] {handshake.bb = 5 : ui32, handshake.name = "mux16"} : <i1>, [<i5>, <i5>] to <i5>
    %145 = mux %151#0 [%81, %109] {handshake.bb = 5 : ui32, handshake.name = "mux17"} : <i1>, [<i5>, <i5>] to <i5>
    %146 = buffer %111#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer54"} : <i5>
    %147 = mux %151#2 [%105, %146] {handshake.bb = 5 : ui32, handshake.name = "mux18"} : <i1>, [<i5>, <i5>] to <i5>
    %148 = buffer %147, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer61"} : <i5>
    %149 = extui %148 {handshake.bb = 5 : ui32, handshake.name = "extui13"} : <i5> to <i6>
    %150 = constant %153 {handshake.bb = 5 : ui32, handshake.name = "constant5", value = 1 : i6} : <>, <i6>
    %result_21, %index_22 = control_merge [%106, %134]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %151:7 = fork [7] %index_22 {handshake.bb = 5 : ui32, handshake.name = "fork17"} : <i1>
    %152 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %153 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %154 = addi %149, %150 {handshake.bb = 5 : ui32, handshake.name = "addi7"} : <i6>
    %155:2 = fork [2] %154 {handshake.bb = 5 : ui32, handshake.name = "fork18"} : <i6>
    %156 = trunci %155#0 {handshake.bb = 5 : ui32, handshake.name = "trunci6"} : <i6> to <i5>
    %157 = constant %152 {handshake.bb = 5 : ui32, handshake.name = "constant6", value = 20 : i6} : <>, <i6>
    %158 = cmpi ult, %155#1, %157 {handshake.bb = 5 : ui32, handshake.name = "cmpi1"} : <i6>
    %159:8 = fork [8] %158 {handshake.bb = 5 : ui32, handshake.name = "fork19"} : <i1>
    %160 = buffer %143, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer58"} : <i32>
    %trueResult_23, %falseResult_24 = cond_br %159#3, %160 {handshake.bb = 5 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %161 = buffer %141, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer57"} : <i32>
    %162 = buffer %159#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer67"} : <i1>
    %trueResult_25, %falseResult_26 = cond_br %162, %161 {handshake.bb = 5 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_27, %falseResult_28 = cond_br %159#0, %156 {handshake.bb = 5 : ui32, handshake.name = "cond_br13"} : <i1>, <i5>
    sink %falseResult_28 {handshake.name = "sink2"} : <i5>
    %163 = buffer %138, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer56"} : <i32>
    %164 = buffer %159#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer68"} : <i1>
    %trueResult_29, %falseResult_30 = cond_br %164, %163 {handshake.bb = 5 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %165 = buffer %136, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer55"} : <i32>
    %166 = buffer %159#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer69"} : <i1>
    %trueResult_31, %falseResult_32 = cond_br %166, %165 {handshake.bb = 5 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %167 = buffer %144, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer59"} : <i5>
    %trueResult_33, %falseResult_34 = cond_br %159#2, %167 {handshake.bb = 5 : ui32, handshake.name = "cond_br16"} : <i1>, <i5>
    %168 = buffer %145, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer60"} : <i5>
    %169 = buffer %159#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer66"} : <i1>
    %trueResult_35, %falseResult_36 = cond_br %169, %168 {handshake.bb = 5 : ui32, handshake.name = "cond_br17"} : <i1>, <i5>
    sink %falseResult_36 {handshake.name = "sink3"} : <i5>
    %170 = buffer %result_21, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer62"} : <>
    %trueResult_37, %falseResult_38 = cond_br %159#7, %170 {handshake.bb = 5 : ui32, handshake.name = "cond_br18"} : <i1>, <>
    %171 = buffer %falseResult_32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer73"} : <i32>
    %172 = buffer %falseResult_26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer72"} : <i32>
    %173 = buffer %falseResult_24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer71"} : <i32>
    %174 = extui %falseResult_34 {handshake.bb = 6 : ui32, handshake.name = "extui14"} : <i5> to <i6>
    %175 = constant %177 {handshake.bb = 6 : ui32, handshake.name = "constant7", value = 1 : i6} : <>, <i6>
    %176 = source {handshake.bb = 6 : ui32, handshake.name = "source11"} : <>
    %177 = source {handshake.bb = 6 : ui32, handshake.name = "source12"} : <>
    %178 = buffer %174, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer77"} : <i6>
    %179 = addi %178, %175 {handshake.bb = 6 : ui32, handshake.name = "addi8"} : <i6>
    %180:2 = fork [2] %179 {handshake.bb = 6 : ui32, handshake.name = "fork20"} : <i6>
    %181 = trunci %180#0 {handshake.bb = 6 : ui32, handshake.name = "trunci7"} : <i6> to <i5>
    %182 = constant %176 {handshake.bb = 6 : ui32, handshake.name = "constant8", value = 20 : i6} : <>, <i6>
    %183 = cmpi ult, %180#1, %182 {handshake.bb = 6 : ui32, handshake.name = "cmpi2"} : <i6>
    %184:6 = fork [6] %183 {handshake.bb = 6 : ui32, handshake.name = "fork21"} : <i1>
    %185 = buffer %173, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer76"} : <i32>
    %trueResult_39, %falseResult_40 = cond_br %184#1, %185 {handshake.bb = 6 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    %trueResult_41, %falseResult_42 = cond_br %184#2, %172 {handshake.bb = 6 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %trueResult_43, %falseResult_44 = cond_br %184#0, %181 {handshake.bb = 6 : ui32, handshake.name = "cond_br21"} : <i1>, <i5>
    sink %falseResult_44 {handshake.name = "sink5"} : <i5>
    %186 = buffer %falseResult_30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer75"} : <i32>
    %trueResult_45, %falseResult_46 = cond_br %184#3, %186 {handshake.bb = 6 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %187 = buffer %184#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer78"} : <i1>
    %trueResult_47, %falseResult_48 = cond_br %187, %171 {handshake.bb = 6 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    %trueResult_49, %falseResult_50 = cond_br %184#5, %falseResult_38 {handshake.bb = 6 : ui32, handshake.name = "cond_br24"} : <i1>, <>
    %188:7 = fork [7] %falseResult_50 {handshake.bb = 7 : ui32, handshake.name = "fork22"} : <>
    %189 = constant %188#6 {handshake.bb = 7 : ui32, handshake.name = "constant2", value = 4 : i32} : <>, <i32>
    %190 = constant %188#0 {handshake.bb = 7 : ui32, handshake.name = "constant9", value = 0 : i2} : <>, <i2>
    %addressResult_51, %dataResult_52 = store[%190] %falseResult_46 {handshake.bb = 7 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i2>, <i32>, <i2>, <i32>
    %191 = constant %188#1 {handshake.bb = 7 : ui32, handshake.name = "constant10", value = 1 : i2} : <>, <i2>
    %addressResult_53, %dataResult_54 = store[%191] %falseResult_42 {handshake.bb = 7 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store4"} : <i2>, <i32>, <i2>, <i32>
    %192 = constant %188#3 {handshake.bb = 7 : ui32, handshake.name = "constant29", value = -2 : i2} : <>, <i2>
    %addressResult_55, %dataResult_56 = store[%192] %falseResult_48 {handshake.bb = 7 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store5"} : <i2>, <i32>, <i2>, <i32>
    %193 = constant %188#2 {handshake.bb = 7 : ui32, handshake.name = "constant30", value = -1 : i2} : <>, <i2>
    %addressResult_57, %dataResult_58 = store[%193] %falseResult_40 {handshake.bb = 7 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store6"} : <i2>, <i32>, <i2>, <i32>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %memEnd_0, %memEnd, %0#1 : <>, <>, <>
  }
}

