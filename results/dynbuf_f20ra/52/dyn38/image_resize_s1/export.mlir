module {
  handshake.func @image_resize(%arg0: memref<900xi32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "c", "a_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 5.000000e-01 : f64, "1" = 2.500000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["a_end", "end"]} {
    %0:3 = fork [3] %arg3 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs, %memEnd = mem_controller[%arg0 : memref<900xi32>] %arg2 (%42, %addressResult, %addressResult_2, %dataResult_3) %falseResult_19 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i1> to <i5>
    %3 = mux %8#0 [%2, %trueResult_14] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i5>, <i5>] to <i5>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i5>
    %5:3 = fork [3] %4 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i5>
    %6 = mux %8#1 [%arg1, %trueResult_16] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %7 = buffer %trueResult_18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <>
    %result, %index = control_merge [%0#2, %7]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %8:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %9:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <>
    %10 = constant %9#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %11 = extui %10 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i1> to <i5>
    %12 = buffer %6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %13 = mux %39#3 [%11, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i5>, <i5>] to <i5>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i5>
    %15:3 = fork [3] %14 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i5>
    %16 = buffer %15#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i5>
    %17 = buffer %16, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i5>
    %18 = extui %17 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i5> to <i10>
    %19 = extui %15#1 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i5> to <i10>
    %20 = extui %15#2 {handshake.bb = 2 : ui32, handshake.name = "extui8"} : <i5> to <i6>
    %21 = constant %44 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i6} : <>, <i6>
    %22 = mux %39#4 [%12, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %23 = buffer %22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %24 = buffer %23, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i32>
    %25:2 = fork [2] %24 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %26 = mux %39#2 [%5#2, %trueResult_6] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i5>, <i5>] to <i5>
    %27 = mux %39#0 [%5#0, %trueResult_8] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i5>, <i5>] to <i5>
    %28 = buffer %27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i5>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i5>
    %30:2 = fork [2] %29 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i5>
    %31 = extui %30#1 {handshake.bb = 2 : ui32, handshake.name = "extui9"} : <i5> to <i64>
    %32:4 = fork [4] %31 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i64>
    %33 = mux %39#1 [%5#1, %trueResult_10] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i5>, <i5>] to <i5>
    %34 = buffer %33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i5>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i5>
    %36:2 = fork [2] %35 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i5>
    %37 = extui %36#1 {handshake.bb = 2 : ui32, handshake.name = "extui10"} : <i5> to <i64>
    %38:4 = fork [4] %37 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i64>
    %result_0, %index_1 = control_merge [%9#1, %trueResult_12]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %39:5 = fork [5] %index_1 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i1>
    %40 = buffer %result_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <>
    %41:2 = fork [2] %40 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <>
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
    %57 = shli %32#0, %56#1 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %58 = trunci %57 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %59 = shli %32#1, %53#1 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %60 = trunci %59 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %61 = addi %58, %60 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i10>
    %62 = shli %32#2, %50#1 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i64>
    %63 = trunci %62 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %64 = shli %32#3, %47#1 {handshake.bb = 2 : ui32, handshake.name = "shli3"} : <i64>
    %65 = trunci %64 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %66 = addi %63, %65 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i10>
    %67 = buffer %61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i10>
    %68 = buffer %66, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i10>
    %69 = addi %67, %68 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i10>
    %70 = buffer %69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i10>
    %71 = addi %70, %18 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%71] %outputs {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %72 = buffer %25#1, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %73 = subi %72, %dataResult {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %74 = shli %38#0, %56#0 {handshake.bb = 2 : ui32, handshake.name = "shli4"} : <i64>
    %75 = trunci %74 {handshake.bb = 2 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %76 = shli %38#1, %53#0 {handshake.bb = 2 : ui32, handshake.name = "shli5"} : <i64>
    %77 = trunci %76 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %78 = addi %75, %77 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i10>
    %79 = shli %38#2, %50#0 {handshake.bb = 2 : ui32, handshake.name = "shli6"} : <i64>
    %80 = trunci %79 {handshake.bb = 2 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %81 = shli %38#3, %47#0 {handshake.bb = 2 : ui32, handshake.name = "shli7"} : <i64>
    %82 = trunci %81 {handshake.bb = 2 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %83 = addi %80, %82 {handshake.bb = 2 : ui32, handshake.name = "addi8"} : <i10>
    %84 = buffer %78, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i10>
    %85 = buffer %83, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i10>
    %86 = addi %84, %85 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i10>
    %87 = buffer %19, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i10>
    %88 = buffer %86, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i10>
    %89 = addi %88, %87 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i10>
    %addressResult_2, %dataResult_3 = store[%89] %73 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i10>, <i32>, <i10>, <i32>
    %90 = addi %20, %21 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i6>
    %91:2 = fork [2] %90 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i6>
    %92 = trunci %91#0 {handshake.bb = 2 : ui32, handshake.name = "trunci8"} : <i6> to <i5>
    %93 = constant %43 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 30 : i6} : <>, <i6>
    %94 = buffer %91#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i6>
    %95 = cmpi ult, %94, %93 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i6>
    %96 = buffer %95, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i1>
    %97:6 = fork [6] %96 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i1>
    %98 = buffer %92, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i5>
    %trueResult, %falseResult = cond_br %97#0, %98 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %trueResult_4, %falseResult_5 = cond_br %97#4, %25#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %99 = buffer %26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i5>
    %100 = buffer %99, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i5>
    %trueResult_6, %falseResult_7 = cond_br %97#3, %100 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i5>
    %trueResult_8, %falseResult_9 = cond_br %97#1, %30#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i5>
    sink %falseResult_9 {handshake.name = "sink1"} : <i5>
    %trueResult_10, %falseResult_11 = cond_br %97#2, %36#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i5>
    sink %falseResult_11 {handshake.name = "sink2"} : <i5>
    %trueResult_12, %falseResult_13 = cond_br %97#5, %41#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %101 = extui %falseResult_7 {handshake.bb = 3 : ui32, handshake.name = "extui11"} : <i5> to <i6>
    %102 = constant %104 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 1 : i6} : <>, <i6>
    %103 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %104 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %105 = addi %101, %102 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i6>
    %106:2 = fork [2] %105 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i6>
    %107 = trunci %106#0 {handshake.bb = 3 : ui32, handshake.name = "trunci9"} : <i6> to <i5>
    %108 = constant %103 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 30 : i6} : <>, <i6>
    %109 = buffer %106#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i6>
    %110 = cmpi ult, %109, %108 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i6>
    %111:3 = fork [3] %110 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i1>
    %112 = buffer %107, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i5>
    %113 = buffer %111#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %113, %112 {handshake.bb = 3 : ui32, handshake.name = "cond_br8"} : <i1>, <i5>
    sink %falseResult_15 {handshake.name = "sink4"} : <i5>
    %114 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %115 = buffer %111#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %115, %114 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_17 {handshake.name = "sink5"} : <i32>
    %116 = buffer %falseResult_13, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <>
    %trueResult_18, %falseResult_19 = cond_br %111#2, %116 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd, %0#1 : <>, <>
  }
}

