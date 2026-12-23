module {
  handshake.func @image_resize(%arg0: memref<900xi32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "c", "a_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["a_end", "end"]} {
    %0:3 = fork [3] %arg3 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs:2, %memEnd = mem_controller[%arg0 : memref<900xi32>] %arg2 (%62, %addressResult, %addressResult_2, %dataResult_3, %addressResult_4, %addressResult_6, %dataResult_7) %falseResult_23 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %3 = buffer %13#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i1>
    %4 = buffer %trueResult_18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer74"} : <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer75"} : <i32>
    %6 = mux %3 [%2, %5] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %7:3 = fork [3] %6 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i32>
    %8 = buffer %13#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i1>
    %9 = buffer %trueResult_20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer76"} : <i32>
    %10 = mux %8 [%arg1, %9] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %11 = buffer %trueResult_22, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer77"} : <>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer78"} : <>
    %result, %index = control_merge [%0#2, %12]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %13:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %14 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <>
    %15 = buffer %14, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <>
    %16:2 = fork [2] %15 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <>
    %17 = constant %16#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %18 = extui %17 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i1> to <i5>
    %19 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i32>
    %20 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer53"} : <i5>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer54"} : <i5>
    %22 = mux %60#0 [%18, %21] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i5>, <i5>] to <i5>
    %23:4 = fork [4] %22 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i5>
    %24 = buffer %23#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer0"} : <i5>
    %25 = buffer %24, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <i5>
    %26 = extui %25 {handshake.bb = 2 : ui32, handshake.name = "extui8"} : <i5> to <i10>
    %27 = buffer %23#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i5>
    %28 = buffer %27, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i5>
    %29 = extui %28 {handshake.bb = 2 : ui32, handshake.name = "extui9"} : <i5> to <i10>
    %30 = extui %23#2 {handshake.bb = 2 : ui32, handshake.name = "extui10"} : <i5> to <i6>
    %31 = constant %64 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 2 : i6} : <>, <i6>
    %32 = extui %23#3 {handshake.bb = 2 : ui32, handshake.name = "extui11"} : <i5> to <i6>
    %33 = constant %65 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 1 : i6} : <>, <i6>
    %34 = buffer %trueResult_8, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer55"} : <i32>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer56"} : <i32>
    %36 = mux %60#3 [%19, %35] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %37:3 = fork [3] %36 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %38 = mux %60#4 [%7#2, %trueResult_10] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %39 = buffer %60#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i1>
    %40 = buffer %trueResult_12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer57"} : <i32>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer58"} : <i32>
    %42 = buffer %7#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer68"} : <i32>
    %43 = mux %39 [%42, %41] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %44:2 = fork [2] %43 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %45 = buffer %44#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i32>
    %46 = extui %45 {handshake.bb = 2 : ui32, handshake.name = "extui12"} : <i32> to <i64>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i64>
    %48:8 = fork [8] %47 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i64>
    %49 = buffer %trueResult_14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer59"} : <i32>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer60"} : <i32>
    %51 = mux %60#2 [%7#1, %50] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i32>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i32>
    %54:2 = fork [2] %53 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i32>
    %55 = buffer %54#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i32>
    %56 = extui %55 {handshake.bb = 2 : ui32, handshake.name = "extui13"} : <i32> to <i64>
    %57:8 = fork [8] %56 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i64>
    %58 = buffer %trueResult_16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer61"} : <>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer62"} : <>
    %result_0, %index_1 = control_merge [%16#1, %59]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %60:5 = fork [5] %index_1 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i1>
    %61:2 = fork [2] %result_0 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <>
    %62 = constant %61#0 {handshake.bb = 2 : ui32, handshake.name = "constant2", value = 2 : i32} : <>, <i32>
    %63 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %64 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %65 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %66 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %67 = constant %66 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 4 : i64} : <>, <i64>
    %68:4 = fork [4] %67 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %69 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %70 = constant %69 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 3 : i64} : <>, <i64>
    %71:4 = fork [4] %70 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i64>
    %72 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %73 = constant %72 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 2 : i64} : <>, <i64>
    %74:4 = fork [4] %73 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i64>
    %75 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %76 = constant %75 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 1 : i64} : <>, <i64>
    %77:4 = fork [4] %76 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i64>
    %78 = shli %48#0, %77#3 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %79 = trunci %78 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %80 = shli %48#1, %74#3 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %81 = trunci %80 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %82 = buffer %79, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i10>
    %83 = buffer %82, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i10>
    %84 = buffer %81, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i10>
    %85 = buffer %84, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i10>
    %86 = addi %83, %85 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i10>
    %87 = shli %48#2, %71#3 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i64>
    %88 = trunci %87 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %89 = shli %48#3, %68#3 {handshake.bb = 2 : ui32, handshake.name = "shli3"} : <i64>
    %90 = trunci %89 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %91 = buffer %88, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i10>
    %92 = buffer %91, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i10>
    %93 = buffer %90, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i10>
    %94 = buffer %93, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i10>
    %95 = addi %92, %94 {handshake.bb = 2 : ui32, handshake.name = "addi8"} : <i10>
    %96 = addi %86, %95 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i10>
    %97 = buffer %96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i10>
    %98 = addi %97, %26 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i10>
    %99 = buffer %98, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <i10>
    %100 = buffer %99, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <i10>
    %addressResult, %dataResult = load[%100] %outputs#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %101 = buffer %37#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %102 = buffer %101, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i32>
    %103 = subi %102, %dataResult {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %104 = shli %57#0, %77#2 {handshake.bb = 2 : ui32, handshake.name = "shli4"} : <i64>
    %105 = trunci %104 {handshake.bb = 2 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %106 = shli %57#1, %74#2 {handshake.bb = 2 : ui32, handshake.name = "shli5"} : <i64>
    %107 = trunci %106 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %108 = addi %105, %107 {handshake.bb = 2 : ui32, handshake.name = "addi10"} : <i10>
    %109 = shli %57#2, %71#2 {handshake.bb = 2 : ui32, handshake.name = "shli6"} : <i64>
    %110 = trunci %109 {handshake.bb = 2 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %111 = shli %57#3, %68#2 {handshake.bb = 2 : ui32, handshake.name = "shli7"} : <i64>
    %112 = trunci %111 {handshake.bb = 2 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %113 = addi %110, %112 {handshake.bb = 2 : ui32, handshake.name = "addi11"} : <i10>
    %114 = buffer %108, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer31"} : <i10>
    %115 = buffer %113, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer32"} : <i10>
    %116 = addi %114, %115 {handshake.bb = 2 : ui32, handshake.name = "addi12"} : <i10>
    %117 = buffer %116, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer33"} : <i10>
    %118 = addi %117, %29 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i10>
    %119 = buffer %118, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer34"} : <i10>
    %120 = buffer %119, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer35"} : <i10>
    %addressResult_2, %dataResult_3 = store[%120] %103 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i10>, <i32>, <i10>, <i32>
    %121 = buffer %32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i6>
    %122 = buffer %121, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i6>
    %123 = addi %122, %33 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i6>
    %124:2 = fork [2] %123 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i6>
    %125 = extui %124#0 {handshake.bb = 2 : ui32, handshake.name = "extui14"} : <i6> to <i10>
    %126 = extui %124#1 {handshake.bb = 2 : ui32, handshake.name = "extui15"} : <i6> to <i10>
    %127 = shli %48#4, %77#1 {handshake.bb = 2 : ui32, handshake.name = "shli8"} : <i64>
    %128 = trunci %127 {handshake.bb = 2 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %129 = shli %48#5, %74#1 {handshake.bb = 2 : ui32, handshake.name = "shli9"} : <i64>
    %130 = trunci %129 {handshake.bb = 2 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %131 = addi %128, %130 {handshake.bb = 2 : ui32, handshake.name = "addi13"} : <i10>
    %132 = shli %48#6, %71#1 {handshake.bb = 2 : ui32, handshake.name = "shli10"} : <i64>
    %133 = trunci %132 {handshake.bb = 2 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %134 = shli %48#7, %68#1 {handshake.bb = 2 : ui32, handshake.name = "shli11"} : <i64>
    %135 = trunci %134 {handshake.bb = 2 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %136 = addi %133, %135 {handshake.bb = 2 : ui32, handshake.name = "addi14"} : <i10>
    %137 = buffer %131, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer36"} : <i10>
    %138 = buffer %137, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer37"} : <i10>
    %139 = buffer %136, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer38"} : <i10>
    %140 = buffer %139, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer39"} : <i10>
    %141 = addi %138, %140 {handshake.bb = 2 : ui32, handshake.name = "addi15"} : <i10>
    %142 = addi %141, %125 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i10>
    %143 = buffer %142, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer40"} : <i10>
    %addressResult_4, %dataResult_5 = load[%143] %outputs#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %144 = buffer %37#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i32>
    %145 = buffer %144, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %146 = buffer %dataResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer41"} : <i32>
    %147 = subi %145, %146 {handshake.bb = 2 : ui32, handshake.name = "subi1"} : <i32>
    %148 = shli %57#4, %77#0 {handshake.bb = 2 : ui32, handshake.name = "shli12"} : <i64>
    %149 = trunci %148 {handshake.bb = 2 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %150 = shli %57#5, %74#0 {handshake.bb = 2 : ui32, handshake.name = "shli13"} : <i64>
    %151 = trunci %150 {handshake.bb = 2 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %152 = addi %149, %151 {handshake.bb = 2 : ui32, handshake.name = "addi16"} : <i10>
    %153 = shli %57#6, %71#0 {handshake.bb = 2 : ui32, handshake.name = "shli14"} : <i64>
    %154 = trunci %153 {handshake.bb = 2 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %155 = shli %57#7, %68#0 {handshake.bb = 2 : ui32, handshake.name = "shli15"} : <i64>
    %156 = trunci %155 {handshake.bb = 2 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %157 = addi %154, %156 {handshake.bb = 2 : ui32, handshake.name = "addi17"} : <i10>
    %158 = buffer %152, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer42"} : <i10>
    %159 = buffer %157, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer43"} : <i10>
    %160 = addi %158, %159 {handshake.bb = 2 : ui32, handshake.name = "addi18"} : <i10>
    %161 = buffer %160, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer44"} : <i10>
    %162 = addi %161, %126 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i10>
    %163 = buffer %162, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer45"} : <i10>
    %164 = buffer %163, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer46"} : <i10>
    %addressResult_6, %dataResult_7 = store[%164] %147 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i10>, <i32>, <i10>, <i32>
    %165 = addi %30, %31 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i6>
    %166:2 = fork [2] %165 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i6>
    %167 = trunci %166#0 {handshake.bb = 2 : ui32, handshake.name = "trunci16"} : <i6> to <i5>
    %168 = constant %63 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = 30 : i6} : <>, <i6>
    %169 = buffer %166#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer47"} : <i6>
    %170 = buffer %169, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer48"} : <i6>
    %171 = cmpi ult, %170, %168 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i6>
    %172:6 = fork [6] %171 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i1>
    %173 = buffer %167, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer49"} : <i5>
    %trueResult, %falseResult = cond_br %172#0, %173 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %174 = buffer %37#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %175 = buffer %172#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer50"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %175, %174 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %176 = buffer %38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %177 = buffer %176, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %178 = buffer %172#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer51"} : <i1>
    %179 = buffer %178, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer52"} : <i1>
    %trueResult_10, %falseResult_11 = cond_br %179, %177 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %172#5, %44#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %falseResult_13 {handshake.name = "sink1"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %172#4, %54#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_15 {handshake.name = "sink2"} : <i32>
    %180 = buffer %61#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <>
    %trueResult_16, %falseResult_17 = cond_br %172#3, %180 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %181 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer69"} : <i32>
    %182 = buffer %falseResult_17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer70"} : <>
    %183 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %184 = constant %183 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 30 : i32} : <>, <i32>
    %185 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %186 = constant %185 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 1 : i32} : <>, <i32>
    %187 = addi %falseResult_11, %186 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %188 = buffer %187, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer71"} : <i32>
    %189 = buffer %188, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer72"} : <i32>
    %190:2 = fork [2] %189 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %191 = cmpi ne, %190#1, %184 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i32>
    %192:3 = fork [3] %191 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %192#2, %190#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink4"} : <i32>
    %193 = buffer %192#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer73"} : <i1>
    %trueResult_20, %falseResult_21 = cond_br %193, %181 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink5"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %192#0, %182 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd, %0#1 : <>, <>
  }
}

