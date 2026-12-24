module {
  handshake.func @image_resize(%arg0: memref<900xi32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "c", "a_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["a_end", "end"]} {
    %0:3 = fork [3] %arg3 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs, %memEnd = mem_controller[%arg0 : memref<900xi32>] %arg2 (%41, %addressResult, %addressResult_2, %dataResult_3) %falseResult_19 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i1> to <i5>
    %3 = mux %7#0 [%2, %trueResult_14] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i5>, <i5>] to <i5>
    %4:3 = fork [3] %3 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i5>
    %5 = buffer %trueResult_16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i32>
    %6 = mux %7#1 [%arg1, %5] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%0#2, %trueResult_18]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %7:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %8:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <>
    %9 = constant %8#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %10 = extui %9 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i1> to <i5>
    %11 = mux %37#3 [%10, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i5>, <i5>] to <i5>
    %12:3 = fork [3] %11 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i5>
    %13 = buffer %12#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer0"} : <i5>
    %14 = extui %13 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i5> to <i10>
    %15 = buffer %12#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <i5>
    %16 = buffer %15, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i5>
    %17 = extui %16 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i5> to <i10>
    %18 = extui %12#2 {handshake.bb = 2 : ui32, handshake.name = "extui8"} : <i5> to <i6>
    %19 = constant %43 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i6} : <>, <i6>
    %20 = mux %37#4 [%6, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i32>
    %22 = buffer %21, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i32>
    %23:2 = fork [2] %22 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %24 = mux %37#2 [%4#2, %trueResult_6] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i5>, <i5>] to <i5>
    %25 = mux %37#0 [%4#0, %trueResult_8] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i5>, <i5>] to <i5>
    %26 = buffer %25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i5>
    %27 = buffer %26, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i5>
    %28:2 = fork [2] %27 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i5>
    %29 = extui %28#1 {handshake.bb = 2 : ui32, handshake.name = "extui9"} : <i5> to <i64>
    %30:4 = fork [4] %29 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i64>
    %31 = mux %37#1 [%4#1, %trueResult_10] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i5>, <i5>] to <i5>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i5>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i5>
    %34:2 = fork [2] %33 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i5>
    %35 = extui %34#1 {handshake.bb = 2 : ui32, handshake.name = "extui10"} : <i5> to <i64>
    %36:4 = fork [4] %35 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i64>
    %result_0, %index_1 = control_merge [%8#1, %trueResult_12]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %37:5 = fork [5] %index_1 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i1>
    %38 = buffer %result_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <>
    %40:2 = fork [2] %39 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <>
    %41 = constant %40#0 {handshake.bb = 2 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %42 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %43 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %44 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %45 = constant %44 {handshake.bb = 2 : ui32, handshake.name = "constant11", value = 4 : i64} : <>, <i64>
    %46:2 = fork [2] %45 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %47 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %48 = constant %47 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = 3 : i64} : <>, <i64>
    %49:2 = fork [2] %48 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i64>
    %50 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %51 = constant %50 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 2 : i64} : <>, <i64>
    %52:2 = fork [2] %51 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i64>
    %53 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %54 = constant %53 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 1 : i64} : <>, <i64>
    %55:2 = fork [2] %54 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i64>
    %56 = shli %30#0, %55#1 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %57 = trunci %56 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %58 = shli %30#1, %52#1 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %59 = trunci %58 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %60 = addi %57, %59 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i10>
    %61 = shli %30#2, %49#1 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i64>
    %62 = trunci %61 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %63 = shli %30#3, %46#1 {handshake.bb = 2 : ui32, handshake.name = "shli3"} : <i64>
    %64 = trunci %63 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %65 = addi %62, %64 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i10>
    %66 = addi %60, %65 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i10>
    %67 = addi %66, %14 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%67] %outputs {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %68 = buffer %23#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %69 = subi %68, %dataResult {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %70 = shli %36#0, %55#0 {handshake.bb = 2 : ui32, handshake.name = "shli4"} : <i64>
    %71 = trunci %70 {handshake.bb = 2 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %72 = shli %36#1, %52#0 {handshake.bb = 2 : ui32, handshake.name = "shli5"} : <i64>
    %73 = trunci %72 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %74 = addi %71, %73 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i10>
    %75 = shli %36#2, %49#0 {handshake.bb = 2 : ui32, handshake.name = "shli6"} : <i64>
    %76 = trunci %75 {handshake.bb = 2 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %77 = shli %36#3, %46#0 {handshake.bb = 2 : ui32, handshake.name = "shli7"} : <i64>
    %78 = trunci %77 {handshake.bb = 2 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %79 = addi %76, %78 {handshake.bb = 2 : ui32, handshake.name = "addi8"} : <i10>
    %80 = addi %74, %79 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i10>
    %81 = buffer %80, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i10>
    %82 = addi %81, %17 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i10>
    %addressResult_2, %dataResult_3 = store[%82] %69 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i10>, <i32>, <i10>, <i32>
    %83 = buffer %18, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i6>
    %84 = addi %83, %19 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i6>
    %85:2 = fork [2] %84 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i6>
    %86 = buffer %85#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i6>
    %87 = buffer %86, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i6>
    %88 = trunci %87 {handshake.bb = 2 : ui32, handshake.name = "trunci8"} : <i6> to <i5>
    %89 = constant %42 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 30 : i6} : <>, <i6>
    %90 = buffer %85#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i6>
    %91 = buffer %90, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i6>
    %92 = cmpi ult, %91, %89 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i6>
    %93:6 = fork [6] %92 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i1>
    %trueResult, %falseResult = cond_br %93#0, %88 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %trueResult_4, %falseResult_5 = cond_br %93#4, %23#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %94 = buffer %24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i5>
    %95 = buffer %94, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i5>
    %trueResult_6, %falseResult_7 = cond_br %93#3, %95 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i5>
    %trueResult_8, %falseResult_9 = cond_br %93#1, %28#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i5>
    sink %falseResult_9 {handshake.name = "sink1"} : <i5>
    %trueResult_10, %falseResult_11 = cond_br %93#2, %34#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i5>
    sink %falseResult_11 {handshake.name = "sink2"} : <i5>
    %trueResult_12, %falseResult_13 = cond_br %93#5, %40#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %96 = extui %falseResult_7 {handshake.bb = 3 : ui32, handshake.name = "extui11"} : <i5> to <i6>
    %97 = constant %99 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 1 : i6} : <>, <i6>
    %98 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %99 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %100 = addi %96, %97 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i6>
    %101:2 = fork [2] %100 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i6>
    %102 = trunci %101#0 {handshake.bb = 3 : ui32, handshake.name = "trunci9"} : <i6> to <i5>
    %103 = constant %98 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 30 : i6} : <>, <i6>
    %104 = cmpi ult, %101#1, %103 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i6>
    %105 = buffer %104, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i1>
    %106:3 = fork [3] %105 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i1>
    %107 = buffer %102, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i5>
    %trueResult_14, %falseResult_15 = cond_br %106#0, %107 {handshake.bb = 3 : ui32, handshake.name = "cond_br8"} : <i1>, <i5>
    sink %falseResult_15 {handshake.name = "sink4"} : <i5>
    %trueResult_16, %falseResult_17 = cond_br %106#1, %falseResult_5 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_17 {handshake.name = "sink5"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %106#2, %falseResult_13 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd, %0#1 : <>, <>
  }
}

