module {
  handshake.func @countnegative(%arg0: memref<400xi32>, %arg1: memref<4xi32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["Array", "result", "Array_start", "result_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.16666666999999999 : f64, "1" = 2.000000e-01 : f64, "2" = 0.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32, 5 : ui32, 2 : ui32], "1" = [4 : ui32, 5 : ui32, 2 : ui32], "2" = [2 : ui32, 4 : ui32, 5 : ui32, 6 : ui32, 1 : ui32]}>, resNames = ["Array_end", "result_end", "end"]} {
    %0:3 = fork [3] %arg4 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg1 : memref<4xi32>] %arg3 (%188, %addressResult_51, %dataResult_52, %addressResult_53, %dataResult_54, %addressResult_55, %dataResult_56, %addressResult_57, %dataResult_58) %187#5 {connectedBlocks = [7 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "10": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "9": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller2"} :    (!handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>) -> ()
    %outputs:3, %memEnd_0 = mem_controller[%arg0 : memref<400xi32>] %arg2 (%addressResult, %addressResult_17, %addressResult_19) %187#4 {connectedBlocks = [2 : i32, 3 : i32, 4 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i9>, !handshake.channel<i9>, !handshake.channel<i9>) -> (!handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2:2 = fork [2] %1 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i1>
    %3 = extui %2#1 {handshake.bb = 0 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %4:4 = fork [4] %3 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i32>
    %5 = extui %2#0 {handshake.bb = 1 : ui32, handshake.name = "extui7"} : <i1> to <i5>
    %6 = mux %15#1 [%4#0, %trueResult_39] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %7 = mux %15#2 [%4#1, %trueResult_41] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %8 = mux %15#0 [%5, %trueResult_43] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i5>, <i5>] to <i5>
    %9 = buffer %8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i5>
    %10:2 = fork [2] %9 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i5>
    %11 = mux %15#3 [%4#2, %trueResult_45] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %12 = buffer %15#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %13 = mux %12 [%4#3, %trueResult_47] {handshake.bb = 1 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %14 = buffer %trueResult_49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer77"} : <>
    %result, %index = control_merge [%0#2, %14]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %15:5 = fork [5] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %16:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %17 = buffer %6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %19 = buffer %7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %21 = constant %16#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %22 = extui %21 {handshake.bb = 2 : ui32, handshake.name = "extui8"} : <i1> to <i5>
    %23 = buffer %11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %24 = buffer %23, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %25 = buffer %13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %26 = buffer %25, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %27 = buffer %48#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i1>
    %28 = mux %27 [%18, %trueResult_23] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %29 = buffer %48#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i1>
    %30 = mux %29 [%20, %trueResult_25] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %31 = mux %48#2 [%22, %trueResult_27] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i5>, <i5>] to <i5>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i5>
    %33:2 = fork [2] %32 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i5>
    %34 = extui %33#0 {handshake.bb = 2 : ui32, handshake.name = "extui9"} : <i5> to <i9>
    %35 = buffer %48#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i1>
    %36 = mux %35 [%24, %trueResult_29] {handshake.bb = 2 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %37 = buffer %48#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i1>
    %38 = buffer %trueResult_31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer74"} : <i32>
    %39 = mux %37 [%26, %38] {handshake.bb = 2 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %40 = buffer %10#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i5>
    %41 = mux %48#1 [%40, %trueResult_33] {handshake.bb = 2 : ui32, handshake.name = "mux10"} : <i1>, [<i5>, <i5>] to <i5>
    %42 = buffer %10#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i5>
    %43 = mux %48#0 [%42, %trueResult_35] {handshake.bb = 2 : ui32, handshake.name = "mux11"} : <i1>, [<i5>, <i5>] to <i5>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i5>
    %45:2 = fork [2] %44 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i5>
    %46 = extui %45#1 {handshake.bb = 2 : ui32, handshake.name = "extui10"} : <i5> to <i64>
    %47:2 = fork [2] %46 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i64>
    %result_1, %index_2 = control_merge [%16#1, %trueResult_37]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %48:7 = fork [7] %index_2 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i1>
    %49 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %50 = constant %49 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = -1 : i32} : <>, <i32>
    %51 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %52 = constant %51 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 4 : i64} : <>, <i64>
    %53 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %54 = constant %53 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 2 : i64} : <>, <i64>
    %55 = shli %47#0, %54 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %56 = trunci %55 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i9>
    %57 = shli %47#1, %52 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %58 = trunci %57 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i9>
    %59 = addi %56, %58 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i9>
    %60 = buffer %34, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i9>
    %61 = buffer %59, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <i9>
    %62 = addi %61, %60 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i9>
    %addressResult, %dataResult = load[%62] %outputs#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i9>, <i32>, <i9>, <i32>
    %63 = cmpi sgt, %dataResult, %50 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i32>
    %64:8 = fork [8] %63 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i1>
    %65 = buffer %41, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i5>
    %66 = buffer %65, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i5>
    %trueResult, %falseResult = cond_br %64#1, %66 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i5>
    %67 = buffer %45#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i5>
    %trueResult_3, %falseResult_4 = cond_br %64#0, %67 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i5>
    %68 = buffer %28, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %trueResult_5, %falseResult_6 = cond_br %64#7, %68 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %69 = buffer %30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i32>
    %70 = buffer %69, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %71 = buffer %64#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer31"} : <i1>
    %trueResult_7, %falseResult_8 = cond_br %71, %70 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %72 = buffer %33#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i5>
    %trueResult_9, %falseResult_10 = cond_br %64#2, %72 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i5>
    %73 = buffer %36, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i32>
    %trueResult_11, %falseResult_12 = cond_br %64#5, %73 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %74 = buffer %39, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i32>
    %trueResult_13, %falseResult_14 = cond_br %64#4, %74 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %75 = buffer %result_1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <>
    %76 = buffer %64#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <i1>
    %trueResult_15, %falseResult_16 = cond_br %76, %75 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %77:2 = fork [2] %trueResult {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i5>
    %78 = buffer %trueResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i5>
    %79:2 = fork [2] %78 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i5>
    %80 = extui %79#0 {handshake.bb = 3 : ui32, handshake.name = "extui11"} : <i5> to <i9>
    %81 = buffer %trueResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i32>
    %82 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %83 = constant %82 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 1 : i32} : <>, <i32>
    %84 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %85 = constant %84 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 4 : i64} : <>, <i64>
    %86 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %87 = constant %86 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 2 : i64} : <>, <i64>
    %88 = extui %77#1 {handshake.bb = 3 : ui32, handshake.name = "extui2"} : <i5> to <i64>
    %89 = buffer %88, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i64>
    %90:2 = fork [2] %89 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i64>
    %91 = shli %90#1, %87 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %92 = trunci %91 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i64> to <i9>
    %93 = shli %90#0, %85 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i64>
    %94 = trunci %93 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i64> to <i9>
    %95 = addi %92, %94 {handshake.bb = 3 : ui32, handshake.name = "addi10"} : <i9>
    %96 = buffer %95, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i9>
    %97 = addi %96, %80 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i9>
    %addressResult_17, %dataResult_18 = load[%97] %outputs#1 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i9>, <i32>, <i9>, <i32>
    %98 = buffer %trueResult_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i32>
    %99 = addi %98, %dataResult_18 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %100 = addi %trueResult_7, %83 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %101 = buffer %100, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i32>
    %102 = buffer %falseResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer41"} : <i5>
    %103:2 = fork [2] %102 {handshake.bb = 4 : ui32, handshake.name = "fork14"} : <i5>
    %104:2 = fork [2] %falseResult_10 {handshake.bb = 4 : ui32, handshake.name = "fork15"} : <i5>
    %105 = extui %104#0 {handshake.bb = 4 : ui32, handshake.name = "extui12"} : <i5> to <i9>
    %106 = source {handshake.bb = 4 : ui32, handshake.name = "source6"} : <>
    %107 = constant %106 {handshake.bb = 4 : ui32, handshake.name = "constant18", value = 1 : i32} : <>, <i32>
    %108 = source {handshake.bb = 4 : ui32, handshake.name = "source7"} : <>
    %109 = constant %108 {handshake.bb = 4 : ui32, handshake.name = "constant19", value = 4 : i64} : <>, <i64>
    %110 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %111 = constant %110 {handshake.bb = 4 : ui32, handshake.name = "constant20", value = 2 : i64} : <>, <i64>
    %112 = extui %103#1 {handshake.bb = 4 : ui32, handshake.name = "extui4"} : <i5> to <i64>
    %113:2 = fork [2] %112 {handshake.bb = 4 : ui32, handshake.name = "fork16"} : <i64>
    %114 = shli %113#1, %111 {handshake.bb = 4 : ui32, handshake.name = "shli4"} : <i64>
    %115 = trunci %114 {handshake.bb = 4 : ui32, handshake.name = "trunci4"} : <i64> to <i9>
    %116 = shli %113#0, %109 {handshake.bb = 4 : ui32, handshake.name = "shli5"} : <i64>
    %117 = trunci %116 {handshake.bb = 4 : ui32, handshake.name = "trunci5"} : <i64> to <i9>
    %118 = addi %115, %117 {handshake.bb = 4 : ui32, handshake.name = "addi11"} : <i9>
    %119 = buffer %105, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer44"} : <i9>
    %120 = buffer %118, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer47"} : <i9>
    %121 = addi %120, %119 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i9>
    %addressResult_19, %dataResult_20 = load[%121] %outputs#2 {handshake.bb = 4 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i9>, <i32>, <i9>, <i32>
    %122 = buffer %falseResult_14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer46"} : <i32>
    %123 = addi %122, %dataResult_20 {handshake.bb = 4 : ui32, handshake.name = "addi5"} : <i32>
    %124 = buffer %falseResult_6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer42"} : <i32>
    %125 = addi %124, %107 {handshake.bb = 4 : ui32, handshake.name = "addi6"} : <i32>
    %126 = buffer %falseResult_12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer45"} : <i32>
    %127 = buffer %104#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer43"} : <i5>
    %128 = buffer %146#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer63"} : <i1>
    %129 = mux %128 [%81, %123] {handshake.bb = 5 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %130 = buffer %146#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer64"} : <i1>
    %131 = mux %130 [%99, %126] {handshake.bb = 5 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %132 = buffer %146#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer65"} : <i1>
    %133 = mux %132 [%101, %falseResult_8] {handshake.bb = 5 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %134 = buffer %trueResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer38"} : <i32>
    %135 = buffer %146#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer66"} : <i1>
    %136 = mux %135 [%134, %125] {handshake.bb = 5 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %137 = buffer %77#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer39"} : <i5>
    %138 = mux %146#1 [%137, %103#0] {handshake.bb = 5 : ui32, handshake.name = "mux16"} : <i1>, [<i5>, <i5>] to <i5>
    %139 = buffer %trueResult_3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer40"} : <i5>
    %140 = buffer %falseResult_4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer48"} : <i5>
    %141 = mux %146#0 [%139, %140] {handshake.bb = 5 : ui32, handshake.name = "mux17"} : <i1>, [<i5>, <i5>] to <i5>
    %142 = mux %146#2 [%79#1, %127] {handshake.bb = 5 : ui32, handshake.name = "mux18"} : <i1>, [<i5>, <i5>] to <i5>
    %143 = buffer %142, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer61"} : <i5>
    %144 = extui %143 {handshake.bb = 5 : ui32, handshake.name = "extui13"} : <i5> to <i6>
    %145 = constant %148 {handshake.bb = 5 : ui32, handshake.name = "constant5", value = 1 : i6} : <>, <i6>
    %result_21, %index_22 = control_merge [%trueResult_15, %falseResult_16]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %146:7 = fork [7] %index_22 {handshake.bb = 5 : ui32, handshake.name = "fork17"} : <i1>
    %147 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %148 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %149 = addi %144, %145 {handshake.bb = 5 : ui32, handshake.name = "addi7"} : <i6>
    %150 = buffer %149, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer67"} : <i6>
    %151:2 = fork [2] %150 {handshake.bb = 5 : ui32, handshake.name = "fork18"} : <i6>
    %152 = trunci %151#0 {handshake.bb = 5 : ui32, handshake.name = "trunci6"} : <i6> to <i5>
    %153 = constant %147 {handshake.bb = 5 : ui32, handshake.name = "constant6", value = 20 : i6} : <>, <i6>
    %154 = cmpi ult, %151#1, %153 {handshake.bb = 5 : ui32, handshake.name = "cmpi1"} : <i6>
    %155 = buffer %154, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer69"} : <i1>
    %156:8 = fork [8] %155 {handshake.bb = 5 : ui32, handshake.name = "fork19"} : <i1>
    %157 = buffer %136, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer55"} : <i32>
    %158 = buffer %157, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer56"} : <i32>
    %159 = buffer %156#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer70"} : <i1>
    %trueResult_23, %falseResult_24 = cond_br %159, %158 {handshake.bb = 5 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %160 = buffer %133, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer53"} : <i32>
    %161 = buffer %160, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer54"} : <i32>
    %162 = buffer %156#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer71"} : <i1>
    %trueResult_25, %falseResult_26 = cond_br %162, %161 {handshake.bb = 5 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %163 = buffer %152, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer68"} : <i5>
    %trueResult_27, %falseResult_28 = cond_br %156#0, %163 {handshake.bb = 5 : ui32, handshake.name = "cond_br13"} : <i1>, <i5>
    sink %falseResult_28 {handshake.name = "sink2"} : <i5>
    %164 = buffer %131, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer51"} : <i32>
    %165 = buffer %164, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer52"} : <i32>
    %166 = buffer %156#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer72"} : <i1>
    %trueResult_29, %falseResult_30 = cond_br %166, %165 {handshake.bb = 5 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %167 = buffer %129, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer49"} : <i32>
    %168 = buffer %167, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer50"} : <i32>
    %169 = buffer %156#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer73"} : <i1>
    %trueResult_31, %falseResult_32 = cond_br %169, %168 {handshake.bb = 5 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %170 = buffer %138, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer57"} : <i5>
    %171 = buffer %170, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer58"} : <i5>
    %trueResult_33, %falseResult_34 = cond_br %156#2, %171 {handshake.bb = 5 : ui32, handshake.name = "cond_br16"} : <i1>, <i5>
    %172 = buffer %141, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer59"} : <i5>
    %173 = buffer %172, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer60"} : <i5>
    %trueResult_35, %falseResult_36 = cond_br %156#1, %173 {handshake.bb = 5 : ui32, handshake.name = "cond_br17"} : <i1>, <i5>
    sink %falseResult_36 {handshake.name = "sink3"} : <i5>
    %174 = buffer %result_21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer62"} : <>
    %trueResult_37, %falseResult_38 = cond_br %156#7, %174 {handshake.bb = 5 : ui32, handshake.name = "cond_br18"} : <i1>, <>
    %175 = extui %falseResult_34 {handshake.bb = 6 : ui32, handshake.name = "extui14"} : <i5> to <i6>
    %176 = constant %178 {handshake.bb = 6 : ui32, handshake.name = "constant7", value = 1 : i6} : <>, <i6>
    %177 = source {handshake.bb = 6 : ui32, handshake.name = "source11"} : <>
    %178 = source {handshake.bb = 6 : ui32, handshake.name = "source12"} : <>
    %179 = addi %175, %176 {handshake.bb = 6 : ui32, handshake.name = "addi8"} : <i6>
    %180:2 = fork [2] %179 {handshake.bb = 6 : ui32, handshake.name = "fork20"} : <i6>
    %181 = buffer %180#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer75"} : <i6>
    %182 = trunci %181 {handshake.bb = 6 : ui32, handshake.name = "trunci7"} : <i6> to <i5>
    %183 = constant %177 {handshake.bb = 6 : ui32, handshake.name = "constant8", value = 20 : i6} : <>, <i6>
    %184 = buffer %180#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer76"} : <i6>
    %185 = cmpi ult, %184, %183 {handshake.bb = 6 : ui32, handshake.name = "cmpi2"} : <i6>
    %186:6 = fork [6] %185 {handshake.bb = 6 : ui32, handshake.name = "fork21"} : <i1>
    %trueResult_39, %falseResult_40 = cond_br %186#1, %falseResult_24 {handshake.bb = 6 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    %trueResult_41, %falseResult_42 = cond_br %186#2, %falseResult_26 {handshake.bb = 6 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %trueResult_43, %falseResult_44 = cond_br %186#0, %182 {handshake.bb = 6 : ui32, handshake.name = "cond_br21"} : <i1>, <i5>
    sink %falseResult_44 {handshake.name = "sink5"} : <i5>
    %trueResult_45, %falseResult_46 = cond_br %186#3, %falseResult_30 {handshake.bb = 6 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %trueResult_47, %falseResult_48 = cond_br %186#4, %falseResult_32 {handshake.bb = 6 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    %trueResult_49, %falseResult_50 = cond_br %186#5, %falseResult_38 {handshake.bb = 6 : ui32, handshake.name = "cond_br24"} : <i1>, <>
    %187:7 = fork [7] %falseResult_50 {handshake.bb = 7 : ui32, handshake.name = "fork22"} : <>
    %188 = constant %187#6 {handshake.bb = 7 : ui32, handshake.name = "constant2", value = 4 : i32} : <>, <i32>
    %189 = constant %187#0 {handshake.bb = 7 : ui32, handshake.name = "constant9", value = 0 : i2} : <>, <i2>
    %addressResult_51, %dataResult_52 = store[%189] %falseResult_46 {handshake.bb = 7 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i2>, <i32>, <i2>, <i32>
    %190 = constant %187#1 {handshake.bb = 7 : ui32, handshake.name = "constant10", value = 1 : i2} : <>, <i2>
    %addressResult_53, %dataResult_54 = store[%190] %falseResult_42 {handshake.bb = 7 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store4"} : <i2>, <i32>, <i2>, <i32>
    %191 = constant %187#3 {handshake.bb = 7 : ui32, handshake.name = "constant29", value = -2 : i2} : <>, <i2>
    %addressResult_55, %dataResult_56 = store[%191] %falseResult_48 {handshake.bb = 7 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store5"} : <i2>, <i32>, <i2>, <i32>
    %192 = constant %187#2 {handshake.bb = 7 : ui32, handshake.name = "constant30", value = -1 : i2} : <>, <i2>
    %addressResult_57, %dataResult_58 = store[%192] %falseResult_40 {handshake.bb = 7 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store6"} : <i2>, <i32>, <i2>, <i32>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %memEnd_0, %memEnd, %0#1 : <>, <>, <>
  }
}

