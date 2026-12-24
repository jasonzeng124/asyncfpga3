module {
  handshake.func @image_resize(%arg0: memref<900xi32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "c", "a_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.33333332999999998 : f64, "1" = 0.16666666999999999 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["a_end", "end"]} {
    %0:3 = fork [3] %arg3 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs:2, %memEnd = mem_controller[%arg0 : memref<900xi32>] %arg2 (%46, %addressResult, %addressResult_2, %dataResult_3, %addressResult_4, %addressResult_6, %dataResult_7) %falseResult_23 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %3 = buffer %trueResult_18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i32>
    %4 = mux %9#0 [%2, %3] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %6:3 = fork [3] %5 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i32>
    %7 = buffer %trueResult_20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i32>
    %8 = mux %9#1 [%arg1, %7] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%0#2, %trueResult_22]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %9:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %10:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <>
    %11 = constant %10#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %12 = extui %11 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i1> to <i5>
    %13 = buffer %8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %14 = mux %43#0 [%12, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i5>, <i5>] to <i5>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i5>
    %16:4 = fork [4] %15 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i5>
    %17 = buffer %16#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i5>
    %18 = buffer %17, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i5>
    %19 = extui %18 {handshake.bb = 2 : ui32, handshake.name = "extui8"} : <i5> to <i10>
    %20 = extui %16#1 {handshake.bb = 2 : ui32, handshake.name = "extui9"} : <i5> to <i10>
    %21 = extui %16#2 {handshake.bb = 2 : ui32, handshake.name = "extui10"} : <i5> to <i6>
    %22 = constant %48 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 2 : i6} : <>, <i6>
    %23 = buffer %16#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i5>
    %24 = extui %23 {handshake.bb = 2 : ui32, handshake.name = "extui11"} : <i5> to <i6>
    %25 = constant %49 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 1 : i6} : <>, <i6>
    %26 = mux %43#3 [%13, %trueResult_8] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %27 = buffer %26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %28 = buffer %27, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i32>
    %29:3 = fork [3] %28 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %30 = mux %43#4 [%6#2, %trueResult_10] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %31 = mux %43#1 [%6#0, %trueResult_12] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i32>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i32>
    %34:2 = fork [2] %33 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %35 = extui %34#1 {handshake.bb = 2 : ui32, handshake.name = "extui12"} : <i32> to <i64>
    %36:8 = fork [8] %35 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i64>
    %37 = mux %43#2 [%6#1, %trueResult_14] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i32>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i32>
    %40:2 = fork [2] %39 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i32>
    %41 = extui %40#1 {handshake.bb = 2 : ui32, handshake.name = "extui13"} : <i32> to <i64>
    %42:8 = fork [8] %41 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i64>
    %result_0, %index_1 = control_merge [%10#1, %trueResult_16]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %43:5 = fork [5] %index_1 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i1>
    %44 = buffer %result_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <>
    %45:2 = fork [2] %44 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <>
    %46 = constant %45#0 {handshake.bb = 2 : ui32, handshake.name = "constant2", value = 2 : i32} : <>, <i32>
    %47 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %48 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %49 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %50 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %51 = constant %50 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 4 : i64} : <>, <i64>
    %52:4 = fork [4] %51 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %53 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %54 = constant %53 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 3 : i64} : <>, <i64>
    %55:4 = fork [4] %54 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i64>
    %56 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %57 = constant %56 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 2 : i64} : <>, <i64>
    %58:4 = fork [4] %57 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i64>
    %59 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %60 = constant %59 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 1 : i64} : <>, <i64>
    %61:4 = fork [4] %60 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i64>
    %62 = shli %36#0, %61#3 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %63 = trunci %62 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %64 = shli %36#1, %58#3 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %65 = trunci %64 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %66 = addi %63, %65 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i10>
    %67 = shli %36#2, %55#3 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i64>
    %68 = trunci %67 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %69 = shli %36#3, %52#3 {handshake.bb = 2 : ui32, handshake.name = "shli3"} : <i64>
    %70 = trunci %69 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %71 = addi %68, %70 {handshake.bb = 2 : ui32, handshake.name = "addi8"} : <i10>
    %72 = buffer %66, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i10>
    %73 = buffer %71, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i10>
    %74 = addi %72, %73 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i10>
    %75 = buffer %74, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i10>
    %76 = addi %75, %19 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%76] %outputs#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %77 = buffer %29#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %78 = subi %77, %dataResult {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %79 = shli %42#0, %61#2 {handshake.bb = 2 : ui32, handshake.name = "shli4"} : <i64>
    %80 = trunci %79 {handshake.bb = 2 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %81 = shli %42#1, %58#2 {handshake.bb = 2 : ui32, handshake.name = "shli5"} : <i64>
    %82 = trunci %81 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %83 = addi %80, %82 {handshake.bb = 2 : ui32, handshake.name = "addi10"} : <i10>
    %84 = shli %42#2, %55#2 {handshake.bb = 2 : ui32, handshake.name = "shli6"} : <i64>
    %85 = trunci %84 {handshake.bb = 2 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %86 = shli %42#3, %52#2 {handshake.bb = 2 : ui32, handshake.name = "shli7"} : <i64>
    %87 = trunci %86 {handshake.bb = 2 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %88 = addi %85, %87 {handshake.bb = 2 : ui32, handshake.name = "addi11"} : <i10>
    %89 = buffer %83, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i10>
    %90 = buffer %88, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i10>
    %91 = addi %89, %90 {handshake.bb = 2 : ui32, handshake.name = "addi12"} : <i10>
    %92 = buffer %20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i10>
    %93 = buffer %92, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i10>
    %94 = buffer %91, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i10>
    %95 = addi %94, %93 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i10>
    %addressResult_2, %dataResult_3 = store[%95] %78 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i10>, <i32>, <i10>, <i32>
    %96 = addi %24, %25 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i6>
    %97 = buffer %96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i6>
    %98:2 = fork [2] %97 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i6>
    %99 = extui %98#0 {handshake.bb = 2 : ui32, handshake.name = "extui14"} : <i6> to <i10>
    %100 = extui %98#1 {handshake.bb = 2 : ui32, handshake.name = "extui15"} : <i6> to <i10>
    %101 = shli %36#4, %61#1 {handshake.bb = 2 : ui32, handshake.name = "shli8"} : <i64>
    %102 = trunci %101 {handshake.bb = 2 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %103 = shli %36#5, %58#1 {handshake.bb = 2 : ui32, handshake.name = "shli9"} : <i64>
    %104 = trunci %103 {handshake.bb = 2 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %105 = addi %102, %104 {handshake.bb = 2 : ui32, handshake.name = "addi13"} : <i10>
    %106 = shli %36#6, %55#1 {handshake.bb = 2 : ui32, handshake.name = "shli10"} : <i64>
    %107 = trunci %106 {handshake.bb = 2 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %108 = shli %36#7, %52#1 {handshake.bb = 2 : ui32, handshake.name = "shli11"} : <i64>
    %109 = trunci %108 {handshake.bb = 2 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %110 = addi %107, %109 {handshake.bb = 2 : ui32, handshake.name = "addi14"} : <i10>
    %111 = buffer %105, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i10>
    %112 = buffer %110, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i10>
    %113 = addi %111, %112 {handshake.bb = 2 : ui32, handshake.name = "addi15"} : <i10>
    %114 = buffer %113, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <i10>
    %115 = addi %114, %99 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i10>
    %addressResult_4, %dataResult_5 = load[%115] %outputs#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %116 = buffer %29#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %117 = subi %116, %dataResult_5 {handshake.bb = 2 : ui32, handshake.name = "subi1"} : <i32>
    %118 = shli %42#4, %61#0 {handshake.bb = 2 : ui32, handshake.name = "shli12"} : <i64>
    %119 = trunci %118 {handshake.bb = 2 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %120 = shli %42#5, %58#0 {handshake.bb = 2 : ui32, handshake.name = "shli13"} : <i64>
    %121 = trunci %120 {handshake.bb = 2 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %122 = addi %119, %121 {handshake.bb = 2 : ui32, handshake.name = "addi16"} : <i10>
    %123 = shli %42#6, %55#0 {handshake.bb = 2 : ui32, handshake.name = "shli14"} : <i64>
    %124 = trunci %123 {handshake.bb = 2 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %125 = shli %42#7, %52#0 {handshake.bb = 2 : ui32, handshake.name = "shli15"} : <i64>
    %126 = trunci %125 {handshake.bb = 2 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %127 = addi %124, %126 {handshake.bb = 2 : ui32, handshake.name = "addi17"} : <i10>
    %128 = buffer %122, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <i10>
    %129 = buffer %127, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer31"} : <i10>
    %130 = addi %128, %129 {handshake.bb = 2 : ui32, handshake.name = "addi18"} : <i10>
    %131 = buffer %130, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer32"} : <i10>
    %132 = addi %131, %100 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i10>
    %133 = buffer %132, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer33"} : <i10>
    %addressResult_6, %dataResult_7 = store[%133] %117 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i10>, <i32>, <i10>, <i32>
    %134 = buffer %21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i6>
    %135 = addi %134, %22 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i6>
    %136:2 = fork [2] %135 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i6>
    %137 = buffer %136#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer34"} : <i6>
    %138 = trunci %137 {handshake.bb = 2 : ui32, handshake.name = "trunci16"} : <i6> to <i5>
    %139 = constant %47 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = 30 : i6} : <>, <i6>
    %140 = buffer %136#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer35"} : <i6>
    %141 = cmpi ult, %140, %139 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i6>
    %142 = buffer %141, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer36"} : <i1>
    %143:6 = fork [6] %142 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i1>
    %trueResult, %falseResult = cond_br %143#0, %138 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %144 = buffer %143#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer37"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %144, %29#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %145 = buffer %30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i32>
    %146 = buffer %145, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %143#2, %146 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %143#5, %34#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %falseResult_13 {handshake.name = "sink1"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %143#4, %40#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_15 {handshake.name = "sink2"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %143#3, %45#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %147 = buffer %falseResult_17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <>
    %148 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %149 = constant %148 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 30 : i32} : <>, <i32>
    %150 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %151 = constant %150 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 1 : i32} : <>, <i32>
    %152 = buffer %falseResult_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i32>
    %153 = addi %152, %151 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %154 = buffer %153, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i32>
    %155:2 = fork [2] %154 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %156 = cmpi ne, %155#1, %149 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i32>
    %157:3 = fork [3] %156 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %157#2, %155#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink4"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %157#1, %falseResult_9 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink5"} : <i32>
    %158 = buffer %157#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i1>
    %trueResult_22, %falseResult_23 = cond_br %158, %147 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd, %0#1 : <>, <>
  }
}

