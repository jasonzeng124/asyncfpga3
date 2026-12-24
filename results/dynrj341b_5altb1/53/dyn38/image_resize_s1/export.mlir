module {
  handshake.func @image_resize(%arg0: memref<900xi32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "c", "a_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.000000e+00 : f64, "1" = 1.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["a_end", "end"]} {
    %0:3 = fork [3] %arg3 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs:2, %memEnd = mem_controller[%arg0 : memref<900xi32>] %arg2 (%39, %addressResult, %addressResult_2, %dataResult_3, %addressResult_4, %addressResult_6, %dataResult_7) %falseResult_23 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %3 = mux %7#0 [%2, %trueResult_18] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %5:3 = fork [3] %4 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i32>
    %6 = mux %7#1 [%arg1, %trueResult_20] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%0#2, %trueResult_22]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %7:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %8:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <>
    %9 = constant %8#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %10 = extui %9 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i1> to <i5>
    %11 = buffer %6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %12 = mux %37#0 [%10, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i5>, <i5>] to <i5>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i5>
    %14:4 = fork [4] %13 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i5>
    %15 = extui %14#0 {handshake.bb = 2 : ui32, handshake.name = "extui8"} : <i5> to <i10>
    %16 = extui %14#1 {handshake.bb = 2 : ui32, handshake.name = "extui9"} : <i5> to <i10>
    %17 = buffer %14#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i5>
    %18 = extui %17 {handshake.bb = 2 : ui32, handshake.name = "extui10"} : <i5> to <i6>
    %19 = constant %41 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 2 : i6} : <>, <i6>
    %20 = extui %14#3 {handshake.bb = 2 : ui32, handshake.name = "extui11"} : <i5> to <i6>
    %21 = constant %42 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 1 : i6} : <>, <i6>
    %22 = mux %37#3 [%11, %trueResult_8] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %23 = buffer %22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i32>
    %24 = buffer %23, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i32>
    %25:3 = fork [3] %24 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %26 = mux %37#4 [%5#2, %trueResult_10] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %27 = mux %37#1 [%5#0, %trueResult_12] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %28 = buffer %27, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %29:2 = fork [2] %28 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %30 = extui %29#1 {handshake.bb = 2 : ui32, handshake.name = "extui12"} : <i32> to <i64>
    %31:8 = fork [8] %30 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i64>
    %32 = mux %37#2 [%5#1, %trueResult_14] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i32>
    %34:2 = fork [2] %33 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i32>
    %35 = extui %34#1 {handshake.bb = 2 : ui32, handshake.name = "extui13"} : <i32> to <i64>
    %36:8 = fork [8] %35 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i64>
    %result_0, %index_1 = control_merge [%8#1, %trueResult_16]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %37:5 = fork [5] %index_1 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i1>
    %38:2 = fork [2] %result_0 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <>
    %39 = constant %38#0 {handshake.bb = 2 : ui32, handshake.name = "constant2", value = 2 : i32} : <>, <i32>
    %40 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %41 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %42 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %43 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %44 = constant %43 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 4 : i64} : <>, <i64>
    %45:4 = fork [4] %44 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %46 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %47 = constant %46 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 3 : i64} : <>, <i64>
    %48:4 = fork [4] %47 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i64>
    %49 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %50 = constant %49 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 2 : i64} : <>, <i64>
    %51:4 = fork [4] %50 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i64>
    %52 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %53 = constant %52 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 1 : i64} : <>, <i64>
    %54:4 = fork [4] %53 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i64>
    %55 = shli %31#0, %54#3 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %56 = trunci %55 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %57 = shli %31#1, %51#3 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %58 = trunci %57 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %59 = addi %56, %58 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i10>
    %60 = shli %31#2, %48#3 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i64>
    %61 = trunci %60 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %62 = shli %31#3, %45#3 {handshake.bb = 2 : ui32, handshake.name = "shli3"} : <i64>
    %63 = trunci %62 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %64 = addi %61, %63 {handshake.bb = 2 : ui32, handshake.name = "addi8"} : <i10>
    %65 = addi %59, %64 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i10>
    %66 = addi %65, %15 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%66] %outputs#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %67 = subi %25#2, %dataResult {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %68 = shli %36#0, %54#2 {handshake.bb = 2 : ui32, handshake.name = "shli4"} : <i64>
    %69 = trunci %68 {handshake.bb = 2 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %70 = shli %36#1, %51#2 {handshake.bb = 2 : ui32, handshake.name = "shli5"} : <i64>
    %71 = trunci %70 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %72 = addi %69, %71 {handshake.bb = 2 : ui32, handshake.name = "addi10"} : <i10>
    %73 = shli %36#2, %48#2 {handshake.bb = 2 : ui32, handshake.name = "shli6"} : <i64>
    %74 = trunci %73 {handshake.bb = 2 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %75 = shli %36#3, %45#2 {handshake.bb = 2 : ui32, handshake.name = "shli7"} : <i64>
    %76 = trunci %75 {handshake.bb = 2 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %77 = addi %74, %76 {handshake.bb = 2 : ui32, handshake.name = "addi11"} : <i10>
    %78 = addi %72, %77 {handshake.bb = 2 : ui32, handshake.name = "addi12"} : <i10>
    %79 = addi %78, %16 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i10>
    %80 = buffer %79, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i10>
    %addressResult_2, %dataResult_3 = store[%80] %67 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i10>, <i32>, <i10>, <i32>
    %81 = addi %20, %21 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i6>
    %82:2 = fork [2] %81 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i6>
    %83 = extui %82#0 {handshake.bb = 2 : ui32, handshake.name = "extui14"} : <i6> to <i10>
    %84 = extui %82#1 {handshake.bb = 2 : ui32, handshake.name = "extui15"} : <i6> to <i10>
    %85 = shli %31#4, %54#1 {handshake.bb = 2 : ui32, handshake.name = "shli8"} : <i64>
    %86 = trunci %85 {handshake.bb = 2 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %87 = shli %31#5, %51#1 {handshake.bb = 2 : ui32, handshake.name = "shli9"} : <i64>
    %88 = trunci %87 {handshake.bb = 2 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %89 = addi %86, %88 {handshake.bb = 2 : ui32, handshake.name = "addi13"} : <i10>
    %90 = shli %31#6, %48#1 {handshake.bb = 2 : ui32, handshake.name = "shli10"} : <i64>
    %91 = trunci %90 {handshake.bb = 2 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %92 = shli %31#7, %45#1 {handshake.bb = 2 : ui32, handshake.name = "shli11"} : <i64>
    %93 = trunci %92 {handshake.bb = 2 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %94 = addi %91, %93 {handshake.bb = 2 : ui32, handshake.name = "addi14"} : <i10>
    %95 = addi %89, %94 {handshake.bb = 2 : ui32, handshake.name = "addi15"} : <i10>
    %96 = addi %95, %83 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i10>
    %addressResult_4, %dataResult_5 = load[%96] %outputs#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %97 = subi %25#1, %dataResult_5 {handshake.bb = 2 : ui32, handshake.name = "subi1"} : <i32>
    %98 = shli %36#4, %54#0 {handshake.bb = 2 : ui32, handshake.name = "shli12"} : <i64>
    %99 = trunci %98 {handshake.bb = 2 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %100 = shli %36#5, %51#0 {handshake.bb = 2 : ui32, handshake.name = "shli13"} : <i64>
    %101 = trunci %100 {handshake.bb = 2 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %102 = addi %99, %101 {handshake.bb = 2 : ui32, handshake.name = "addi16"} : <i10>
    %103 = shli %36#6, %48#0 {handshake.bb = 2 : ui32, handshake.name = "shli14"} : <i64>
    %104 = trunci %103 {handshake.bb = 2 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %105 = shli %36#7, %45#0 {handshake.bb = 2 : ui32, handshake.name = "shli15"} : <i64>
    %106 = trunci %105 {handshake.bb = 2 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %107 = addi %104, %106 {handshake.bb = 2 : ui32, handshake.name = "addi17"} : <i10>
    %108 = addi %102, %107 {handshake.bb = 2 : ui32, handshake.name = "addi18"} : <i10>
    %109 = addi %108, %84 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i10>
    %110 = buffer %109, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i10>
    %addressResult_6, %dataResult_7 = store[%110] %97 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i10>, <i32>, <i10>, <i32>
    %111 = addi %18, %19 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i6>
    %112:2 = fork [2] %111 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i6>
    %113 = trunci %112#0 {handshake.bb = 2 : ui32, handshake.name = "trunci16"} : <i6> to <i5>
    %114 = constant %40 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = 30 : i6} : <>, <i6>
    %115 = cmpi ult, %112#1, %114 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i6>
    %116:6 = fork [6] %115 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i1>
    %trueResult, %falseResult = cond_br %116#0, %113 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %trueResult_8, %falseResult_9 = cond_br %116#1, %25#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %117 = buffer %26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %118 = buffer %117, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %116#2, %118 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %119 = buffer %29#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %116#5, %119 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %falseResult_13 {handshake.name = "sink1"} : <i32>
    %120 = buffer %34#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %116#4, %120 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_15 {handshake.name = "sink2"} : <i32>
    %121 = buffer %38#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <>
    %trueResult_16, %falseResult_17 = cond_br %116#3, %121 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %122 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %123 = constant %122 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 30 : i32} : <>, <i32>
    %124 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %125 = constant %124 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 1 : i32} : <>, <i32>
    %126 = addi %falseResult_11, %125 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %127:2 = fork [2] %126 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %128 = cmpi ne, %127#1, %123 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i32>
    %129:3 = fork [3] %128 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %129#2, %127#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink4"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %129#1, %falseResult_9 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink5"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %129#0, %falseResult_17 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd, %0#1 : <>, <>
  }
}

