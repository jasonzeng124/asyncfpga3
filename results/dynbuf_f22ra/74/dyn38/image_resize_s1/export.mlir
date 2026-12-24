module {
  handshake.func @image_resize(%arg0: memref<900xi32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "c", "a_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["a_end", "end"]} {
    %0:3 = fork [3] %arg3 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs, %memEnd = mem_controller[%arg0 : memref<900xi32>] %arg2 (%31, %addressResult, %addressResult_2, %dataResult_3) %falseResult_19 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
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
    %15 = constant %33 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i6} : <>, <i6>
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
    %30:2 = fork [2] %result_0 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <>
    %31 = constant %30#0 {handshake.bb = 2 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %32 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %33 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %34 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %35 = constant %34 {handshake.bb = 2 : ui32, handshake.name = "constant11", value = 4 : i64} : <>, <i64>
    %36:2 = fork [2] %35 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %37 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %38 = constant %37 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = 3 : i64} : <>, <i64>
    %39:2 = fork [2] %38 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i64>
    %40 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %41 = constant %40 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 2 : i64} : <>, <i64>
    %42:2 = fork [2] %41 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i64>
    %43 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %44 = constant %43 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 1 : i64} : <>, <i64>
    %45:2 = fork [2] %44 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i64>
    %46 = shli %24#0, %45#1 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %47 = trunci %46 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %48 = shli %24#1, %42#1 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %49 = trunci %48 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %50 = addi %47, %49 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i10>
    %51 = shli %24#2, %39#1 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i64>
    %52 = trunci %51 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %53 = shli %24#3, %36#1 {handshake.bb = 2 : ui32, handshake.name = "shli3"} : <i64>
    %54 = trunci %53 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %55 = addi %52, %54 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i10>
    %56 = addi %50, %55 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i10>
    %57 = addi %56, %12 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%57] %outputs {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %58 = subi %19#1, %dataResult {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %59 = shli %28#0, %45#0 {handshake.bb = 2 : ui32, handshake.name = "shli4"} : <i64>
    %60 = trunci %59 {handshake.bb = 2 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %61 = shli %28#1, %42#0 {handshake.bb = 2 : ui32, handshake.name = "shli5"} : <i64>
    %62 = trunci %61 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %63 = addi %60, %62 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i10>
    %64 = shli %28#2, %39#0 {handshake.bb = 2 : ui32, handshake.name = "shli6"} : <i64>
    %65 = trunci %64 {handshake.bb = 2 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %66 = shli %28#3, %36#0 {handshake.bb = 2 : ui32, handshake.name = "shli7"} : <i64>
    %67 = trunci %66 {handshake.bb = 2 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %68 = addi %65, %67 {handshake.bb = 2 : ui32, handshake.name = "addi8"} : <i10>
    %69 = addi %63, %68 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i10>
    %70 = addi %69, %13 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i10>
    %71 = buffer %70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i10>
    %72 = buffer %71, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i10>
    %addressResult_2, %dataResult_3 = store[%72] %58 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i10>, <i32>, <i10>, <i32>
    %73 = addi %14, %15 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i6>
    %74 = buffer %73, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i6>
    %75 = buffer %74, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i6>
    %76:2 = fork [2] %75 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i6>
    %77 = trunci %76#0 {handshake.bb = 2 : ui32, handshake.name = "trunci8"} : <i6> to <i5>
    %78 = constant %32 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 30 : i6} : <>, <i6>
    %79 = cmpi ult, %76#1, %78 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i6>
    %80:6 = fork [6] %79 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i1>
    %trueResult, %falseResult = cond_br %80#0, %77 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %trueResult_4, %falseResult_5 = cond_br %80#4, %19#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %81 = buffer %20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i5>
    %82 = buffer %81, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i5>
    %trueResult_6, %falseResult_7 = cond_br %80#3, %82 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i5>
    %83 = buffer %22#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i5>
    %84 = buffer %83, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i5>
    %trueResult_8, %falseResult_9 = cond_br %80#1, %84 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i5>
    sink %falseResult_9 {handshake.name = "sink1"} : <i5>
    %85 = buffer %26#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i5>
    %86 = buffer %85, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i5>
    %trueResult_10, %falseResult_11 = cond_br %80#2, %86 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i5>
    sink %falseResult_11 {handshake.name = "sink2"} : <i5>
    %87 = buffer %30#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <>
    %88 = buffer %87, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <>
    %trueResult_12, %falseResult_13 = cond_br %80#5, %88 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %89 = extui %falseResult_7 {handshake.bb = 3 : ui32, handshake.name = "extui11"} : <i5> to <i6>
    %90 = constant %92 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 1 : i6} : <>, <i6>
    %91 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %92 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %93 = addi %89, %90 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i6>
    %94:2 = fork [2] %93 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i6>
    %95 = trunci %94#0 {handshake.bb = 3 : ui32, handshake.name = "trunci9"} : <i6> to <i5>
    %96 = constant %91 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 30 : i6} : <>, <i6>
    %97 = cmpi ult, %94#1, %96 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i6>
    %98:3 = fork [3] %97 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %98#0, %95 {handshake.bb = 3 : ui32, handshake.name = "cond_br8"} : <i1>, <i5>
    sink %falseResult_15 {handshake.name = "sink4"} : <i5>
    %trueResult_16, %falseResult_17 = cond_br %98#1, %falseResult_5 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_17 {handshake.name = "sink5"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %98#2, %falseResult_13 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd, %0#1 : <>, <>
  }
}

