module {
  handshake.func @image_resize(%arg0: memref<900xi32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "c", "a_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.000000e+00 : f64, "1" = 5.000000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["a_end", "end"]} {
    %0:3 = fork [3] %arg3 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs, %memEnd = mem_controller[%arg0 : memref<900xi32>] %arg2 (%40, %addressResult, %addressResult_2, %dataResult_3) %falseResult_19 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i1> to <i5>
    %3 = mux %7#0 [%2, %trueResult_14] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i5>, <i5>] to <i5>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i5>
    %5:3 = fork [3] %4 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i5>
    %6 = mux %7#1 [%arg1, %trueResult_16] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%0#2, %trueResult_18]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %7:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %8:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <>
    %9 = constant %8#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %10 = extui %9 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i1> to <i5>
    %11 = buffer %6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %12 = mux %37#3 [%10, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i5>, <i5>] to <i5>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i5>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i5>
    %15:3 = fork [3] %14 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i5>
    %16 = extui %15#0 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i5> to <i10>
    %17 = extui %15#1 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i5> to <i10>
    %18 = extui %15#2 {handshake.bb = 2 : ui32, handshake.name = "extui8"} : <i5> to <i6>
    %19 = constant %42 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i6} : <>, <i6>
    %20 = mux %37#4 [%11, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i32>
    %22 = buffer %21, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i32>
    %23:2 = fork [2] %22 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %24 = mux %37#2 [%5#2, %trueResult_6] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i5>, <i5>] to <i5>
    %25 = mux %37#0 [%5#0, %trueResult_8] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i5>, <i5>] to <i5>
    %26 = buffer %25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i5>
    %27 = buffer %26, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i5>
    %28:2 = fork [2] %27 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i5>
    %29 = extui %28#1 {handshake.bb = 2 : ui32, handshake.name = "extui9"} : <i5> to <i64>
    %30:4 = fork [4] %29 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i64>
    %31 = mux %37#1 [%5#1, %trueResult_10] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i5>, <i5>] to <i5>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i5>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i5>
    %34:2 = fork [2] %33 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i5>
    %35 = extui %34#1 {handshake.bb = 2 : ui32, handshake.name = "extui10"} : <i5> to <i64>
    %36:4 = fork [4] %35 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i64>
    %result_0, %index_1 = control_merge [%8#1, %trueResult_12]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %37:5 = fork [5] %index_1 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i1>
    %38 = buffer %result_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <>
    %39:2 = fork [2] %38 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <>
    %40 = constant %39#0 {handshake.bb = 2 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %41 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %42 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %43 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %44 = constant %43 {handshake.bb = 2 : ui32, handshake.name = "constant11", value = 4 : i64} : <>, <i64>
    %45:2 = fork [2] %44 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %46 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %47 = constant %46 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = 3 : i64} : <>, <i64>
    %48:2 = fork [2] %47 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i64>
    %49 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %50 = constant %49 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 2 : i64} : <>, <i64>
    %51:2 = fork [2] %50 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i64>
    %52 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %53 = constant %52 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 1 : i64} : <>, <i64>
    %54:2 = fork [2] %53 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i64>
    %55 = shli %30#0, %54#1 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %56 = trunci %55 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %57 = shli %30#1, %51#1 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %58 = trunci %57 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %59 = addi %56, %58 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i10>
    %60 = shli %30#2, %48#1 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i64>
    %61 = trunci %60 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %62 = shli %30#3, %45#1 {handshake.bb = 2 : ui32, handshake.name = "shli3"} : <i64>
    %63 = trunci %62 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %64 = addi %61, %63 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i10>
    %65 = addi %59, %64 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i10>
    %66 = addi %65, %16 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%66] %outputs {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %67 = buffer %23#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %68 = subi %67, %dataResult {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %69 = shli %36#0, %54#0 {handshake.bb = 2 : ui32, handshake.name = "shli4"} : <i64>
    %70 = trunci %69 {handshake.bb = 2 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %71 = shli %36#1, %51#0 {handshake.bb = 2 : ui32, handshake.name = "shli5"} : <i64>
    %72 = trunci %71 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %73 = addi %70, %72 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i10>
    %74 = shli %36#2, %48#0 {handshake.bb = 2 : ui32, handshake.name = "shli6"} : <i64>
    %75 = trunci %74 {handshake.bb = 2 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %76 = shli %36#3, %45#0 {handshake.bb = 2 : ui32, handshake.name = "shli7"} : <i64>
    %77 = trunci %76 {handshake.bb = 2 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %78 = addi %75, %77 {handshake.bb = 2 : ui32, handshake.name = "addi8"} : <i10>
    %79 = addi %73, %78 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i10>
    %80 = addi %79, %17 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i10>
    %81 = buffer %80, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i10>
    %addressResult_2, %dataResult_3 = store[%81] %68 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i10>, <i32>, <i10>, <i32>
    %82 = addi %18, %19 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i6>
    %83:2 = fork [2] %82 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i6>
    %84 = trunci %83#0 {handshake.bb = 2 : ui32, handshake.name = "trunci8"} : <i6> to <i5>
    %85 = constant %41 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 30 : i6} : <>, <i6>
    %86 = cmpi ult, %83#1, %85 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i6>
    %87:6 = fork [6] %86 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i1>
    %trueResult, %falseResult = cond_br %87#0, %84 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %trueResult_4, %falseResult_5 = cond_br %87#4, %23#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %88 = buffer %24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i5>
    %89 = buffer %88, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i5>
    %trueResult_6, %falseResult_7 = cond_br %87#3, %89 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i5>
    %trueResult_8, %falseResult_9 = cond_br %87#1, %28#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i5>
    sink %falseResult_9 {handshake.name = "sink1"} : <i5>
    %trueResult_10, %falseResult_11 = cond_br %87#2, %34#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i5>
    sink %falseResult_11 {handshake.name = "sink2"} : <i5>
    %trueResult_12, %falseResult_13 = cond_br %87#5, %39#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %90 = buffer %falseResult_5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %91 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i5>
    %92 = extui %91 {handshake.bb = 3 : ui32, handshake.name = "extui11"} : <i5> to <i6>
    %93 = constant %95 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 1 : i6} : <>, <i6>
    %94 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %95 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %96 = addi %92, %93 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i6>
    %97:2 = fork [2] %96 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i6>
    %98 = trunci %97#0 {handshake.bb = 3 : ui32, handshake.name = "trunci9"} : <i6> to <i5>
    %99 = constant %94 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 30 : i6} : <>, <i6>
    %100 = cmpi ult, %97#1, %99 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i6>
    %101:3 = fork [3] %100 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %101#0, %98 {handshake.bb = 3 : ui32, handshake.name = "cond_br8"} : <i1>, <i5>
    sink %falseResult_15 {handshake.name = "sink4"} : <i5>
    %trueResult_16, %falseResult_17 = cond_br %101#1, %90 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_17 {handshake.name = "sink5"} : <i32>
    %102 = buffer %falseResult_13, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <>
    %trueResult_18, %falseResult_19 = cond_br %101#2, %102 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd, %0#1 : <>, <>
  }
}

