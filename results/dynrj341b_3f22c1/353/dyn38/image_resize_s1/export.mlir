module {
  handshake.func @image_resize(%arg0: memref<900xi32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "c", "a_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["a_end", "end"]} {
    %0:3 = fork [3] %arg3 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs:2, %memEnd = mem_controller[%arg0 : memref<900xi32>] %arg2 (%68, %addressResult, %addressResult_2, %dataResult_3, %addressResult_4, %addressResult_6, %dataResult_7) %falseResult_23 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %3 = buffer %trueResult_18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer100"} : <i32>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer101"} : <i32>
    %5 = mux %11#0 [%2, %4] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %6 = buffer %5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer86"} : <i32>
    %7:3 = fork [3] %6 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i32>
    %8 = mux %11#1 [%arg1, %trueResult_20] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %9 = buffer %trueResult_22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer102"} : <>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer103"} : <>
    %result, %index = control_merge [%0#2, %10]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %11:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %12:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <>
    %13 = constant %12#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer89"} : <i1>
    %15 = extui %14 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i1> to <i5>
    %16 = buffer %8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer87"} : <i32>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer88"} : <i32>
    %18 = buffer %64#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i1>
    %19 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer78"} : <i5>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer79"} : <i5>
    %21 = mux %18 [%15, %20] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i5>, <i5>] to <i5>
    %22:4 = fork [4] %21 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i5>
    %23 = buffer %22#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer0"} : <i5>
    %24 = buffer %23, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <i5>
    %25 = extui %24 {handshake.bb = 2 : ui32, handshake.name = "extui8"} : <i5> to <i10>
    %26 = buffer %22#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i5>
    %27 = buffer %26, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i5>
    %28 = buffer %27, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i5>
    %29 = extui %28 {handshake.bb = 2 : ui32, handshake.name = "extui9"} : <i5> to <i10>
    %30 = buffer %22#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i5>
    %31 = extui %30 {handshake.bb = 2 : ui32, handshake.name = "extui10"} : <i5> to <i6>
    %32 = constant %70 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 2 : i6} : <>, <i6>
    %33 = extui %22#3 {handshake.bb = 2 : ui32, handshake.name = "extui11"} : <i5> to <i6>
    %34 = constant %71 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 1 : i6} : <>, <i6>
    %35 = buffer %64#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i1>
    %36 = buffer %trueResult_8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer80"} : <i32>
    %37 = mux %35 [%17, %36] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i32>
    %40:3 = fork [3] %39 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %41 = buffer %64#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i1>
    %42 = buffer %trueResult_10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer81"} : <i32>
    %43 = mux %41 [%7#2, %42] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %44 = buffer %64#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i1>
    %45 = buffer %trueResult_12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer82"} : <i32>
    %46 = mux %44 [%7#0, %45] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i32>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %49:2 = fork [2] %48 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %50 = extui %49#1 {handshake.bb = 2 : ui32, handshake.name = "extui12"} : <i32> to <i64>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i64>
    %52:8 = fork [8] %51 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i64>
    %53 = buffer %64#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i1>
    %54 = buffer %53, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i1>
    %55 = buffer %trueResult_14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer83"} : <i32>
    %56 = mux %54 [%7#1, %55] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i32>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i32>
    %59:2 = fork [2] %58 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i32>
    %60 = extui %59#1 {handshake.bb = 2 : ui32, handshake.name = "extui13"} : <i32> to <i64>
    %61:8 = fork [8] %60 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i64>
    %62 = buffer %trueResult_16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer84"} : <>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer85"} : <>
    %result_0, %index_1 = control_merge [%12#1, %63]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %64:5 = fork [5] %index_1 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i1>
    %65 = buffer %result_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <>
    %66 = buffer %65, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <>
    %67:2 = fork [2] %66 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <>
    %68 = constant %67#0 {handshake.bb = 2 : ui32, handshake.name = "constant2", value = 2 : i32} : <>, <i32>
    %69 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %70 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %71 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %72 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %73 = constant %72 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 4 : i64} : <>, <i64>
    %74:4 = fork [4] %73 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %75 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %76 = constant %75 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 3 : i64} : <>, <i64>
    %77:4 = fork [4] %76 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i64>
    %78 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %79 = constant %78 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 2 : i64} : <>, <i64>
    %80:4 = fork [4] %79 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i64>
    %81 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %82 = constant %81 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 1 : i64} : <>, <i64>
    %83:4 = fork [4] %82 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i64>
    %84 = shli %52#0, %83#3 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %85 = trunci %84 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %86 = shli %52#1, %80#3 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %87 = trunci %86 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %88 = buffer %85, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i10>
    %89 = buffer %88, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i10>
    %90 = buffer %87, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <i10>
    %91 = addi %89, %90 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i10>
    %92 = shli %52#2, %77#3 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i64>
    %93 = buffer %92, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer32"} : <i64>
    %94 = trunci %93 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %95 = shli %52#3, %74#3 {handshake.bb = 2 : ui32, handshake.name = "shli3"} : <i64>
    %96 = buffer %95, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer33"} : <i64>
    %97 = trunci %96 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %98 = addi %94, %97 {handshake.bb = 2 : ui32, handshake.name = "addi8"} : <i10>
    %99 = buffer %91, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <i10>
    %100 = buffer %99, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer31"} : <i10>
    %101 = buffer %98, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer34"} : <i10>
    %102 = buffer %101, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer35"} : <i10>
    %103 = addi %100, %102 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i10>
    %104 = buffer %103, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer36"} : <i10>
    %105 = addi %104, %25 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i10>
    %106 = buffer %105, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer37"} : <i10>
    %107 = buffer %106, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer38"} : <i10>
    %addressResult, %dataResult = load[%107] %outputs#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %108 = buffer %40#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i32>
    %109 = buffer %108, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %110 = subi %109, %dataResult {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %111 = shli %61#0, %83#2 {handshake.bb = 2 : ui32, handshake.name = "shli4"} : <i64>
    %112 = trunci %111 {handshake.bb = 2 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %113 = buffer %61#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i64>
    %114 = shli %113, %80#2 {handshake.bb = 2 : ui32, handshake.name = "shli5"} : <i64>
    %115 = buffer %114, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer43"} : <i64>
    %116 = trunci %115 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %117 = buffer %112, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer41"} : <i10>
    %118 = buffer %117, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer42"} : <i10>
    %119 = addi %118, %116 {handshake.bb = 2 : ui32, handshake.name = "addi10"} : <i10>
    %120 = shli %61#2, %77#2 {handshake.bb = 2 : ui32, handshake.name = "shli6"} : <i64>
    %121 = trunci %120 {handshake.bb = 2 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %122 = shli %61#3, %74#2 {handshake.bb = 2 : ui32, handshake.name = "shli7"} : <i64>
    %123 = buffer %122, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer46"} : <i64>
    %124 = buffer %123, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer47"} : <i64>
    %125 = trunci %124 {handshake.bb = 2 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %126 = buffer %121, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer45"} : <i10>
    %127 = addi %126, %125 {handshake.bb = 2 : ui32, handshake.name = "addi11"} : <i10>
    %128 = buffer %119, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer44"} : <i10>
    %129 = buffer %127, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer48"} : <i10>
    %130 = addi %128, %129 {handshake.bb = 2 : ui32, handshake.name = "addi12"} : <i10>
    %131 = buffer %130, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer49"} : <i10>
    %132 = buffer %131, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer50"} : <i10>
    %133 = addi %132, %29 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i10>
    %134 = buffer %110, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer39"} : <i32>
    %135 = buffer %134, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer40"} : <i32>
    %addressResult_2, %dataResult_3 = store[%133] %135 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i10>, <i32>, <i10>, <i32>
    %136 = addi %33, %34 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i6>
    %137 = buffer %136, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer51"} : <i6>
    %138 = buffer %137, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer52"} : <i6>
    %139:2 = fork [2] %138 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i6>
    %140 = extui %139#0 {handshake.bb = 2 : ui32, handshake.name = "extui14"} : <i6> to <i10>
    %141 = extui %139#1 {handshake.bb = 2 : ui32, handshake.name = "extui15"} : <i6> to <i10>
    %142 = shli %52#4, %83#1 {handshake.bb = 2 : ui32, handshake.name = "shli8"} : <i64>
    %143 = trunci %142 {handshake.bb = 2 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %144 = shli %52#5, %80#1 {handshake.bb = 2 : ui32, handshake.name = "shli9"} : <i64>
    %145 = buffer %144, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer54"} : <i64>
    %146 = trunci %145 {handshake.bb = 2 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %147 = buffer %143, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer53"} : <i10>
    %148 = addi %147, %146 {handshake.bb = 2 : ui32, handshake.name = "addi13"} : <i10>
    %149 = shli %52#6, %77#1 {handshake.bb = 2 : ui32, handshake.name = "shli10"} : <i64>
    %150 = buffer %149, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer56"} : <i64>
    %151 = buffer %150, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer57"} : <i64>
    %152 = trunci %151 {handshake.bb = 2 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %153 = shli %52#7, %74#1 {handshake.bb = 2 : ui32, handshake.name = "shli11"} : <i64>
    %154 = trunci %153 {handshake.bb = 2 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %155 = buffer %154, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer58"} : <i10>
    %156 = addi %152, %155 {handshake.bb = 2 : ui32, handshake.name = "addi14"} : <i10>
    %157 = buffer %148, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer55"} : <i10>
    %158 = buffer %156, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer59"} : <i10>
    %159 = addi %157, %158 {handshake.bb = 2 : ui32, handshake.name = "addi15"} : <i10>
    %160 = buffer %159, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer60"} : <i10>
    %161 = buffer %160, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer61"} : <i10>
    %162 = addi %161, %140 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i10>
    %addressResult_4, %dataResult_5 = load[%162] %outputs#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %163 = buffer %40#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %164 = buffer %163, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %165 = buffer %dataResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer62"} : <i32>
    %166 = buffer %165, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer63"} : <i32>
    %167 = subi %164, %166 {handshake.bb = 2 : ui32, handshake.name = "subi1"} : <i32>
    %168 = shli %61#4, %83#0 {handshake.bb = 2 : ui32, handshake.name = "shli12"} : <i64>
    %169 = trunci %168 {handshake.bb = 2 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %170 = shli %61#5, %80#0 {handshake.bb = 2 : ui32, handshake.name = "shli13"} : <i64>
    %171 = buffer %170, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer65"} : <i64>
    %172 = trunci %171 {handshake.bb = 2 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %173 = buffer %169, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer64"} : <i10>
    %174 = addi %173, %172 {handshake.bb = 2 : ui32, handshake.name = "addi16"} : <i10>
    %175 = shli %61#6, %77#0 {handshake.bb = 2 : ui32, handshake.name = "shli14"} : <i64>
    %176 = buffer %175, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer68"} : <i64>
    %177 = trunci %176 {handshake.bb = 2 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %178 = shli %61#7, %74#0 {handshake.bb = 2 : ui32, handshake.name = "shli15"} : <i64>
    %179 = trunci %178 {handshake.bb = 2 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %180 = buffer %179, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer69"} : <i10>
    %181 = addi %177, %180 {handshake.bb = 2 : ui32, handshake.name = "addi17"} : <i10>
    %182 = buffer %174, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer66"} : <i10>
    %183 = buffer %182, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer67"} : <i10>
    %184 = buffer %181, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer70"} : <i10>
    %185 = buffer %184, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer71"} : <i10>
    %186 = addi %183, %185 {handshake.bb = 2 : ui32, handshake.name = "addi18"} : <i10>
    %187 = buffer %186, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer72"} : <i10>
    %188 = addi %187, %141 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i10>
    %189 = buffer %188, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer73"} : <i10>
    %190 = buffer %189, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer74"} : <i10>
    %addressResult_6, %dataResult_7 = store[%190] %167 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i10>, <i32>, <i10>, <i32>
    %191 = addi %31, %32 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i6>
    %192:2 = fork [2] %191 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i6>
    %193 = trunci %192#0 {handshake.bb = 2 : ui32, handshake.name = "trunci16"} : <i6> to <i5>
    %194 = constant %69 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = 30 : i6} : <>, <i6>
    %195 = buffer %192#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer75"} : <i6>
    %196 = cmpi ult, %195, %194 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i6>
    %197 = buffer %196, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer77"} : <i1>
    %198:6 = fork [6] %197 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i1>
    %199 = buffer %193, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer76"} : <i5>
    %trueResult, %falseResult = cond_br %198#0, %199 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %trueResult_8, %falseResult_9 = cond_br %198#1, %40#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %200 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %198#2, %200 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %198#5, %49#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %falseResult_13 {handshake.name = "sink1"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %198#4, %59#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_15 {handshake.name = "sink2"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %198#3, %67#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %201 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer90"} : <i32>
    %202 = buffer %falseResult_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer91"} : <i32>
    %203 = buffer %202, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer92"} : <i32>
    %204 = buffer %falseResult_17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer93"} : <>
    %205 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %206 = constant %205 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 30 : i32} : <>, <i32>
    %207 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %208 = constant %207 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 1 : i32} : <>, <i32>
    %209 = addi %203, %208 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %210 = buffer %209, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer96"} : <i32>
    %211 = buffer %210, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer97"} : <i32>
    %212:2 = fork [2] %211 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %213 = cmpi ne, %212#1, %206 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i32>
    %214:3 = fork [3] %213 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %214#2, %212#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink4"} : <i32>
    %215 = buffer %201, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer94"} : <i32>
    %216 = buffer %215, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer95"} : <i32>
    %217 = buffer %214#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer98"} : <i1>
    %218 = buffer %217, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer99"} : <i1>
    %trueResult_20, %falseResult_21 = cond_br %218, %216 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink5"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %214#0, %204 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd, %0#1 : <>, <>
  }
}

