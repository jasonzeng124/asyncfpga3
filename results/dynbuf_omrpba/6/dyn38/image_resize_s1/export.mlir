module {
  handshake.func @image_resize(%arg0: memref<900xi32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "c", "a_start", "start"], resNames = ["a_end", "end"]} {
    %0:3 = fork [3] %arg3 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.name = "buffer24"} : <>
    %2 = buffer %1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.name = "buffer25"} : <>
    %outputs, %memEnd = mem_controller[%arg0 : memref<900xi32>] %arg2 (%47, %addressResult, %addressResult_2, %dataResult_3) %2 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %3 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %4 = extui %3 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i1> to <i5>
    %5 = mux %10#0 [%4, %trueResult_14] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i5>, <i5>] to <i5>
    %6 = buffer %5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i5>
    %7 = buffer %6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i5>
    %8:3 = fork [3] %7 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i5>
    %9 = mux %10#1 [%arg1, %trueResult_16] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%0#2, %trueResult_18]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %10:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %11 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %13:2 = fork [2] %12 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <>
    %14 = constant %13#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %15 = extui %14 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i1> to <i5>
    %16 = buffer %9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %18 = mux %43#3 [%15, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i5>, <i5>] to <i5>
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i5>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i5>
    %21:3 = fork [3] %20 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i5>
    %22 = extui %21#0 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i5> to <i10>
    %23 = extui %21#1 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i5> to <i10>
    %24 = extui %21#2 {handshake.bb = 2 : ui32, handshake.name = "extui8"} : <i5> to <i6>
    %25 = constant %49 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i6} : <>, <i6>
    %26 = mux %43#4 [%17, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %27 = buffer %26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %28 = buffer %27, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %29:2 = fork [2] %28 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %30 = mux %43#2 [%8#2, %trueResult_6] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i5>, <i5>] to <i5>
    %31 = mux %43#0 [%8#0, %trueResult_8] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i5>, <i5>] to <i5>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i5>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i5>
    %34:2 = fork [2] %33 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i5>
    %35 = extui %34#1 {handshake.bb = 2 : ui32, handshake.name = "extui9"} : <i5> to <i64>
    %36:4 = fork [4] %35 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i64>
    %37 = mux %43#1 [%8#1, %trueResult_10] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i5>, <i5>] to <i5>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i5>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i5>
    %40:2 = fork [2] %39 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i5>
    %41 = extui %40#1 {handshake.bb = 2 : ui32, handshake.name = "extui10"} : <i5> to <i64>
    %42:4 = fork [4] %41 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i64>
    %result_0, %index_1 = control_merge [%13#1, %trueResult_12]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %43:5 = fork [5] %index_1 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i1>
    %44 = buffer %result_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <>
    %46:2 = fork [2] %45 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <>
    %47 = constant %46#0 {handshake.bb = 2 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %48 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %49 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %50 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %51 = constant %50 {handshake.bb = 2 : ui32, handshake.name = "constant11", value = 4 : i64} : <>, <i64>
    %52:2 = fork [2] %51 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %53 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %54 = constant %53 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = 3 : i64} : <>, <i64>
    %55:2 = fork [2] %54 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i64>
    %56 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %57 = constant %56 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 2 : i64} : <>, <i64>
    %58:2 = fork [2] %57 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i64>
    %59 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %60 = constant %59 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 1 : i64} : <>, <i64>
    %61:2 = fork [2] %60 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i64>
    %62 = shli %36#0, %61#1 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %63 = trunci %62 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %64 = shli %36#1, %58#1 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %65 = trunci %64 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %66 = addi %63, %65 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i10>
    %67 = shli %36#2, %55#1 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i64>
    %68 = trunci %67 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %69 = shli %36#3, %52#1 {handshake.bb = 2 : ui32, handshake.name = "shli3"} : <i64>
    %70 = trunci %69 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %71 = addi %68, %70 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i10>
    %72 = addi %66, %71 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i10>
    %73 = addi %72, %22 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%73] %outputs {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %74 = subi %29#1, %dataResult {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %75 = shli %42#0, %61#0 {handshake.bb = 2 : ui32, handshake.name = "shli4"} : <i64>
    %76 = trunci %75 {handshake.bb = 2 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %77 = shli %42#1, %58#0 {handshake.bb = 2 : ui32, handshake.name = "shli5"} : <i64>
    %78 = trunci %77 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %79 = addi %76, %78 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i10>
    %80 = shli %42#2, %55#0 {handshake.bb = 2 : ui32, handshake.name = "shli6"} : <i64>
    %81 = trunci %80 {handshake.bb = 2 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %82 = shli %42#3, %52#0 {handshake.bb = 2 : ui32, handshake.name = "shli7"} : <i64>
    %83 = trunci %82 {handshake.bb = 2 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %84 = addi %81, %83 {handshake.bb = 2 : ui32, handshake.name = "addi8"} : <i10>
    %85 = addi %79, %84 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i10>
    %86 = addi %85, %23 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i10>
    %addressResult_2, %dataResult_3 = store[%86] %74 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i10>, <i32>, <i10>, <i32>
    %87 = addi %24, %25 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i6>
    %88:2 = fork [2] %87 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i6>
    %89 = trunci %88#0 {handshake.bb = 2 : ui32, handshake.name = "trunci8"} : <i6> to <i5>
    %90 = constant %48 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 30 : i6} : <>, <i6>
    %91 = cmpi ult, %88#1, %90 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i6>
    %92:6 = fork [6] %91 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i1>
    %trueResult, %falseResult = cond_br %92#0, %89 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %trueResult_4, %falseResult_5 = cond_br %92#4, %29#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %93 = buffer %30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i5>
    %94 = buffer %93, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i5>
    %trueResult_6, %falseResult_7 = cond_br %92#3, %94 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i5>
    %trueResult_8, %falseResult_9 = cond_br %92#1, %34#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i5>
    sink %falseResult_9 {handshake.name = "sink1"} : <i5>
    %trueResult_10, %falseResult_11 = cond_br %92#2, %40#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i5>
    sink %falseResult_11 {handshake.name = "sink2"} : <i5>
    %trueResult_12, %falseResult_13 = cond_br %92#5, %46#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %95 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i5>
    %96 = buffer %95, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i5>
    %97 = extui %96 {handshake.bb = 3 : ui32, handshake.name = "extui11"} : <i5> to <i6>
    %98 = constant %100 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 1 : i6} : <>, <i6>
    %99 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %100 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %101 = addi %97, %98 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i6>
    %102:2 = fork [2] %101 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i6>
    %103 = trunci %102#0 {handshake.bb = 3 : ui32, handshake.name = "trunci9"} : <i6> to <i5>
    %104 = constant %99 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 30 : i6} : <>, <i6>
    %105 = cmpi ult, %102#1, %104 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i6>
    %106:3 = fork [3] %105 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %106#0, %103 {handshake.bb = 3 : ui32, handshake.name = "cond_br8"} : <i1>, <i5>
    sink %falseResult_15 {handshake.name = "sink4"} : <i5>
    %107 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %108 = buffer %107, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %106#1, %108 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_17 {handshake.name = "sink5"} : <i32>
    %109 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <>
    %110 = buffer %109, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <>
    %trueResult_18, %falseResult_19 = cond_br %106#2, %110 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd, %0#1 : <>, <>
  }
}

