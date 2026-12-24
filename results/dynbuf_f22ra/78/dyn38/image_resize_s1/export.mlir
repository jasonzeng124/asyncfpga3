module {
  handshake.func @image_resize(%arg0: memref<900xi32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "c", "a_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["a_end", "end"]} {
    %0:3 = fork [3] %arg3 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs, %memEnd = mem_controller[%arg0 : memref<900xi32>] %arg2 (%33, %addressResult, %addressResult_2, %dataResult_3) %falseResult_19 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i1> to <i5>
    %3 = mux %6#0 [%2, %trueResult_14] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i5>, <i5>] to <i5>
    %4:3 = fork [3] %3 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i5>
    %5 = mux %6#1 [%arg1, %trueResult_16] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%0#2, %trueResult_18]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %6:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %7:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <>
    %8 = constant %7#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %9 = extui %8 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i1> to <i5>
    %10 = mux %29#3 [%9, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i5>, <i5>] to <i5>
    %11:3 = fork [3] %10 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i5>
    %12 = extui %11#0 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i5> to <i10>
    %13 = extui %11#1 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i5> to <i10>
    %14 = extui %11#2 {handshake.bb = 2 : ui32, handshake.name = "extui8"} : <i5> to <i6>
    %15 = constant %35 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i6} : <>, <i6>
    %16 = mux %29#4 [%5, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer0"} : <i32>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <i32>
    %19:2 = fork [2] %18 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %20 = mux %29#2 [%4#2, %trueResult_6] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i5>, <i5>] to <i5>
    %21 = mux %29#0 [%4#0, %trueResult_8] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i5>, <i5>] to <i5>
    %22:2 = fork [2] %21 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i5>
    %23 = extui %22#1 {handshake.bb = 2 : ui32, handshake.name = "extui9"} : <i5> to <i64>
    %24:4 = fork [4] %23 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i64>
    %25 = mux %29#1 [%4#1, %trueResult_10] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i5>, <i5>] to <i5>
    %26:2 = fork [2] %25 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i5>
    %27 = extui %26#1 {handshake.bb = 2 : ui32, handshake.name = "extui10"} : <i5> to <i64>
    %28:4 = fork [4] %27 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i64>
    %result_0, %index_1 = control_merge [%7#1, %trueResult_12]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %29:5 = fork [5] %index_1 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i1>
    %30 = buffer %result_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <>
    %31 = buffer %30, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <>
    %32:2 = fork [2] %31 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <>
    %33 = constant %32#0 {handshake.bb = 2 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %34 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %35 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %36 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %37 = constant %36 {handshake.bb = 2 : ui32, handshake.name = "constant11", value = 4 : i64} : <>, <i64>
    %38:2 = fork [2] %37 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %39 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %40 = constant %39 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = 3 : i64} : <>, <i64>
    %41:2 = fork [2] %40 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i64>
    %42 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %43 = constant %42 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 2 : i64} : <>, <i64>
    %44:2 = fork [2] %43 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i64>
    %45 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %46 = constant %45 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 1 : i64} : <>, <i64>
    %47:2 = fork [2] %46 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i64>
    %48 = shli %24#0, %47#1 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %49 = trunci %48 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %50 = shli %24#1, %44#1 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %51 = trunci %50 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %52 = addi %49, %51 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i10>
    %53 = shli %24#2, %41#1 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i64>
    %54 = trunci %53 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %55 = shli %24#3, %38#1 {handshake.bb = 2 : ui32, handshake.name = "shli3"} : <i64>
    %56 = trunci %55 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %57 = addi %54, %56 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i10>
    %58 = addi %52, %57 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i10>
    %59 = addi %58, %12 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%59] %outputs {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %60 = subi %19#1, %dataResult {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %61 = shli %28#0, %47#0 {handshake.bb = 2 : ui32, handshake.name = "shli4"} : <i64>
    %62 = trunci %61 {handshake.bb = 2 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %63 = shli %28#1, %44#0 {handshake.bb = 2 : ui32, handshake.name = "shli5"} : <i64>
    %64 = trunci %63 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %65 = addi %62, %64 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i10>
    %66 = shli %28#2, %41#0 {handshake.bb = 2 : ui32, handshake.name = "shli6"} : <i64>
    %67 = trunci %66 {handshake.bb = 2 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %68 = shli %28#3, %38#0 {handshake.bb = 2 : ui32, handshake.name = "shli7"} : <i64>
    %69 = trunci %68 {handshake.bb = 2 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %70 = addi %67, %69 {handshake.bb = 2 : ui32, handshake.name = "addi8"} : <i10>
    %71 = addi %65, %70 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i10>
    %72 = addi %71, %13 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i10>
    %73 = buffer %72, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i10>
    %addressResult_2, %dataResult_3 = store[%73] %60 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i10>, <i32>, <i10>, <i32>
    %74 = addi %14, %15 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i6>
    %75 = buffer %74, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i6>
    %76 = buffer %75, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i6>
    %77:2 = fork [2] %76 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i6>
    %78 = trunci %77#0 {handshake.bb = 2 : ui32, handshake.name = "trunci8"} : <i6> to <i5>
    %79 = constant %34 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 30 : i6} : <>, <i6>
    %80 = cmpi ult, %77#1, %79 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i6>
    %81:6 = fork [6] %80 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i1>
    %trueResult, %falseResult = cond_br %81#0, %78 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %trueResult_4, %falseResult_5 = cond_br %81#4, %19#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %82 = buffer %20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i5>
    %83 = buffer %82, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i5>
    %trueResult_6, %falseResult_7 = cond_br %81#3, %83 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i5>
    %84 = buffer %22#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i5>
    %85 = buffer %84, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i5>
    %trueResult_8, %falseResult_9 = cond_br %81#1, %85 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i5>
    sink %falseResult_9 {handshake.name = "sink1"} : <i5>
    %86 = buffer %26#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i5>
    %87 = buffer %86, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i5>
    %trueResult_10, %falseResult_11 = cond_br %81#2, %87 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i5>
    sink %falseResult_11 {handshake.name = "sink2"} : <i5>
    %trueResult_12, %falseResult_13 = cond_br %81#5, %32#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %88 = extui %falseResult_7 {handshake.bb = 3 : ui32, handshake.name = "extui11"} : <i5> to <i6>
    %89 = constant %91 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 1 : i6} : <>, <i6>
    %90 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %91 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %92 = addi %88, %89 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i6>
    %93:2 = fork [2] %92 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i6>
    %94 = trunci %93#0 {handshake.bb = 3 : ui32, handshake.name = "trunci9"} : <i6> to <i5>
    %95 = constant %90 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 30 : i6} : <>, <i6>
    %96 = cmpi ult, %93#1, %95 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i6>
    %97:3 = fork [3] %96 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %97#0, %94 {handshake.bb = 3 : ui32, handshake.name = "cond_br8"} : <i1>, <i5>
    sink %falseResult_15 {handshake.name = "sink4"} : <i5>
    %trueResult_16, %falseResult_17 = cond_br %97#1, %falseResult_5 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_17 {handshake.name = "sink5"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %97#2, %falseResult_13 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd, %0#1 : <>, <>
  }
}

