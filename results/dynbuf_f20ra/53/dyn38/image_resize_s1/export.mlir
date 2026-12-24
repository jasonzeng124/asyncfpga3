module {
  handshake.func @image_resize(%arg0: memref<900xi32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "c", "a_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 5.000000e-01 : f64, "1" = 0.33333332999999998 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["a_end", "end"]} {
    %0:3 = fork [3] %arg3 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs, %memEnd = mem_controller[%arg0 : memref<900xi32>] %arg2 (%42, %addressResult, %addressResult_2, %dataResult_3) %falseResult_19 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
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
    %12 = mux %40#3 [%10, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i5>, <i5>] to <i5>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i5>
    %14:3 = fork [3] %13 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i5>
    %15 = buffer %14#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i5>
    %16 = buffer %15, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i5>
    %17 = extui %16 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i5> to <i10>
    %18 = buffer %14#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i5>
    %19 = buffer %18, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i5>
    %20 = extui %19 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i5> to <i10>
    %21 = extui %14#2 {handshake.bb = 2 : ui32, handshake.name = "extui8"} : <i5> to <i6>
    %22 = constant %44 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i6} : <>, <i6>
    %23 = mux %40#4 [%11, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %24 = buffer %23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %25 = buffer %24, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %26:2 = fork [2] %25 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %27 = mux %40#2 [%5#2, %trueResult_6] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i5>, <i5>] to <i5>
    %28 = mux %40#0 [%5#0, %trueResult_8] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i5>, <i5>] to <i5>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i5>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i5>
    %31:2 = fork [2] %30 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i5>
    %32 = extui %31#1 {handshake.bb = 2 : ui32, handshake.name = "extui9"} : <i5> to <i64>
    %33:4 = fork [4] %32 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i64>
    %34 = mux %40#1 [%5#1, %trueResult_10] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i5>, <i5>] to <i5>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i5>
    %36 = buffer %35, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i5>
    %37:2 = fork [2] %36 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i5>
    %38 = extui %37#1 {handshake.bb = 2 : ui32, handshake.name = "extui10"} : <i5> to <i64>
    %39:4 = fork [4] %38 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i64>
    %result_0, %index_1 = control_merge [%8#1, %trueResult_12]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %40:5 = fork [5] %index_1 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i1>
    %41:2 = fork [2] %result_0 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <>
    %42 = constant %41#0 {handshake.bb = 2 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %43 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %44 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %45 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %46 = constant %45 {handshake.bb = 2 : ui32, handshake.name = "constant11", value = 4 : i64} : <>, <i64>
    %47:2 = fork [2] %46 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %48 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %49 = constant %48 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = 3 : i64} : <>, <i64>
    %50:2 = fork [2] %49 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i64>
    %51 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %52 = constant %51 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 2 : i64} : <>, <i64>
    %53:2 = fork [2] %52 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i64>
    %54 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %55 = constant %54 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 1 : i64} : <>, <i64>
    %56:2 = fork [2] %55 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i64>
    %57 = shli %33#0, %56#1 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %58 = trunci %57 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %59 = shli %33#1, %53#1 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %60 = trunci %59 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %61 = addi %58, %60 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i10>
    %62 = shli %33#2, %50#1 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i64>
    %63 = trunci %62 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %64 = shli %33#3, %47#1 {handshake.bb = 2 : ui32, handshake.name = "shli3"} : <i64>
    %65 = trunci %64 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %66 = addi %63, %65 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i10>
    %67 = addi %61, %66 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i10>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i10>
    %69 = addi %68, %17 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%69] %outputs {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %70 = buffer %26#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i32>
    %71 = subi %70, %dataResult {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %72 = shli %39#0, %56#0 {handshake.bb = 2 : ui32, handshake.name = "shli4"} : <i64>
    %73 = trunci %72 {handshake.bb = 2 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %74 = shli %39#1, %53#0 {handshake.bb = 2 : ui32, handshake.name = "shli5"} : <i64>
    %75 = trunci %74 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %76 = addi %73, %75 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i10>
    %77 = shli %39#2, %50#0 {handshake.bb = 2 : ui32, handshake.name = "shli6"} : <i64>
    %78 = trunci %77 {handshake.bb = 2 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %79 = shli %39#3, %47#0 {handshake.bb = 2 : ui32, handshake.name = "shli7"} : <i64>
    %80 = trunci %79 {handshake.bb = 2 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %81 = addi %78, %80 {handshake.bb = 2 : ui32, handshake.name = "addi8"} : <i10>
    %82 = addi %76, %81 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i10>
    %83 = buffer %82, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i10>
    %84 = addi %83, %20 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i10>
    %addressResult_2, %dataResult_3 = store[%84] %71 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i10>, <i32>, <i10>, <i32>
    %85 = buffer %21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i6>
    %86 = addi %85, %22 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i6>
    %87:2 = fork [2] %86 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i6>
    %88 = trunci %87#0 {handshake.bb = 2 : ui32, handshake.name = "trunci8"} : <i6> to <i5>
    %89 = constant %43 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 30 : i6} : <>, <i6>
    %90 = cmpi ult, %87#1, %89 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i6>
    %91 = buffer %90, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i1>
    %92:6 = fork [6] %91 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i1>
    %93 = buffer %88, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i5>
    %trueResult, %falseResult = cond_br %92#0, %93 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %trueResult_4, %falseResult_5 = cond_br %92#4, %26#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %94 = buffer %27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i5>
    %95 = buffer %94, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i5>
    %trueResult_6, %falseResult_7 = cond_br %92#3, %95 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i5>
    %trueResult_8, %falseResult_9 = cond_br %92#1, %31#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i5>
    sink %falseResult_9 {handshake.name = "sink1"} : <i5>
    %trueResult_10, %falseResult_11 = cond_br %92#2, %37#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i5>
    sink %falseResult_11 {handshake.name = "sink2"} : <i5>
    %96 = buffer %41#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <>
    %trueResult_12, %falseResult_13 = cond_br %92#5, %96 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %97 = buffer %falseResult_5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %98 = extui %falseResult_7 {handshake.bb = 3 : ui32, handshake.name = "extui11"} : <i5> to <i6>
    %99 = constant %101 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 1 : i6} : <>, <i6>
    %100 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %101 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %102 = addi %98, %99 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i6>
    %103 = buffer %102, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i6>
    %104:2 = fork [2] %103 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i6>
    %105 = trunci %104#0 {handshake.bb = 3 : ui32, handshake.name = "trunci9"} : <i6> to <i5>
    %106 = constant %100 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 30 : i6} : <>, <i6>
    %107 = cmpi ult, %104#1, %106 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i6>
    %108:3 = fork [3] %107 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %108#0, %105 {handshake.bb = 3 : ui32, handshake.name = "cond_br8"} : <i1>, <i5>
    sink %falseResult_15 {handshake.name = "sink4"} : <i5>
    %trueResult_16, %falseResult_17 = cond_br %108#1, %97 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_17 {handshake.name = "sink5"} : <i32>
    %109 = buffer %falseResult_13, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <>
    %trueResult_18, %falseResult_19 = cond_br %108#2, %109 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd, %0#1 : <>, <>
  }
}

