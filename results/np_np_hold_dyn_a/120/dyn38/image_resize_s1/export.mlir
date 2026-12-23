module {
  handshake.func @image_resize(%arg0: memref<900xi32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "c", "a_start", "start"], resNames = ["a_end", "end"]} {
    %0:3 = fork [3] %arg3 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1 = buffer %falseResult_23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.name = "buffer24"} : <>
    %2 = buffer %1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.name = "buffer25"} : <>
    %outputs:2, %memEnd = mem_controller[%arg0 : memref<900xi32>] %arg2 (%49, %addressResult, %addressResult_2, %dataResult_3, %addressResult_4, %addressResult_6, %dataResult_7) %2 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %3 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %4 = extui %3 {handshake.bb = 0 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %5 = mux %10#0 [%4, %trueResult_18] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %6 = buffer %5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %7 = buffer %6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %8:3 = fork [3] %7 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i32>
    %9 = mux %10#1 [%arg1, %trueResult_20] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%0#2, %trueResult_22]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %10:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %11 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %13:2 = fork [2] %12 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <>
    %14 = constant %13#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %15 = extui %14 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i1> to <i5>
    %16 = buffer %9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %18 = mux %45#0 [%15, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i5>, <i5>] to <i5>
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i5>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i5>
    %21:4 = fork [4] %20 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i5>
    %22 = extui %21#0 {handshake.bb = 2 : ui32, handshake.name = "extui8"} : <i5> to <i10>
    %23 = extui %21#1 {handshake.bb = 2 : ui32, handshake.name = "extui9"} : <i5> to <i10>
    %24 = extui %21#2 {handshake.bb = 2 : ui32, handshake.name = "extui10"} : <i5> to <i6>
    %25 = constant %51 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 2 : i6} : <>, <i6>
    %26 = extui %21#3 {handshake.bb = 2 : ui32, handshake.name = "extui11"} : <i5> to <i6>
    %27 = constant %52 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 1 : i6} : <>, <i6>
    %28 = mux %45#3 [%17, %trueResult_8] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %31:3 = fork [3] %30 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %32 = mux %45#4 [%8#2, %trueResult_10] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %33 = mux %45#1 [%8#0, %trueResult_12] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %34 = buffer %33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i32>
    %36:2 = fork [2] %35 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %37 = extui %36#1 {handshake.bb = 2 : ui32, handshake.name = "extui12"} : <i32> to <i64>
    %38:8 = fork [8] %37 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i64>
    %39 = mux %45#2 [%8#1, %trueResult_14] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %40 = buffer %39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i32>
    %42:2 = fork [2] %41 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i32>
    %43 = extui %42#1 {handshake.bb = 2 : ui32, handshake.name = "extui13"} : <i32> to <i64>
    %44:8 = fork [8] %43 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i64>
    %result_0, %index_1 = control_merge [%13#1, %trueResult_16]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %45:5 = fork [5] %index_1 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i1>
    %46 = buffer %result_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <>
    %48:2 = fork [2] %47 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <>
    %49 = constant %48#0 {handshake.bb = 2 : ui32, handshake.name = "constant2", value = 2 : i32} : <>, <i32>
    %50 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %51 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %52 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %53 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %54 = constant %53 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 4 : i64} : <>, <i64>
    %55:4 = fork [4] %54 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %56 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %57 = constant %56 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 3 : i64} : <>, <i64>
    %58:4 = fork [4] %57 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i64>
    %59 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %60 = constant %59 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 2 : i64} : <>, <i64>
    %61:4 = fork [4] %60 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i64>
    %62 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %63 = constant %62 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 1 : i64} : <>, <i64>
    %64:4 = fork [4] %63 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i64>
    %65 = shli %38#0, %64#3 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %66 = trunci %65 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %67 = shli %38#1, %61#3 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %68 = trunci %67 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %69 = addi %66, %68 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i10>
    %70 = shli %38#2, %58#3 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i64>
    %71 = trunci %70 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %72 = shli %38#3, %55#3 {handshake.bb = 2 : ui32, handshake.name = "shli3"} : <i64>
    %73 = trunci %72 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %74 = addi %71, %73 {handshake.bb = 2 : ui32, handshake.name = "addi8"} : <i10>
    %75 = addi %69, %74 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i10>
    %76 = addi %75, %22 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%76] %outputs#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %77 = subi %31#2, %dataResult {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %78 = shli %44#0, %64#2 {handshake.bb = 2 : ui32, handshake.name = "shli4"} : <i64>
    %79 = trunci %78 {handshake.bb = 2 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %80 = shli %44#1, %61#2 {handshake.bb = 2 : ui32, handshake.name = "shli5"} : <i64>
    %81 = trunci %80 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %82 = addi %79, %81 {handshake.bb = 2 : ui32, handshake.name = "addi10"} : <i10>
    %83 = shli %44#2, %58#2 {handshake.bb = 2 : ui32, handshake.name = "shli6"} : <i64>
    %84 = trunci %83 {handshake.bb = 2 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %85 = shli %44#3, %55#2 {handshake.bb = 2 : ui32, handshake.name = "shli7"} : <i64>
    %86 = trunci %85 {handshake.bb = 2 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %87 = addi %84, %86 {handshake.bb = 2 : ui32, handshake.name = "addi11"} : <i10>
    %88 = addi %82, %87 {handshake.bb = 2 : ui32, handshake.name = "addi12"} : <i10>
    %89 = addi %88, %23 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i10>
    %addressResult_2, %dataResult_3 = store[%89] %77 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i10>, <i32>, <i10>, <i32>
    %90 = addi %26, %27 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i6>
    %91:2 = fork [2] %90 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i6>
    %92 = extui %91#0 {handshake.bb = 2 : ui32, handshake.name = "extui14"} : <i6> to <i10>
    %93 = extui %91#1 {handshake.bb = 2 : ui32, handshake.name = "extui15"} : <i6> to <i10>
    %94 = shli %38#4, %64#1 {handshake.bb = 2 : ui32, handshake.name = "shli8"} : <i64>
    %95 = trunci %94 {handshake.bb = 2 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %96 = shli %38#5, %61#1 {handshake.bb = 2 : ui32, handshake.name = "shli9"} : <i64>
    %97 = trunci %96 {handshake.bb = 2 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %98 = addi %95, %97 {handshake.bb = 2 : ui32, handshake.name = "addi13"} : <i10>
    %99 = shli %38#6, %58#1 {handshake.bb = 2 : ui32, handshake.name = "shli10"} : <i64>
    %100 = trunci %99 {handshake.bb = 2 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %101 = shli %38#7, %55#1 {handshake.bb = 2 : ui32, handshake.name = "shli11"} : <i64>
    %102 = trunci %101 {handshake.bb = 2 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %103 = addi %100, %102 {handshake.bb = 2 : ui32, handshake.name = "addi14"} : <i10>
    %104 = addi %98, %103 {handshake.bb = 2 : ui32, handshake.name = "addi15"} : <i10>
    %105 = addi %104, %92 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i10>
    %addressResult_4, %dataResult_5 = load[%105] %outputs#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %106 = subi %31#1, %dataResult_5 {handshake.bb = 2 : ui32, handshake.name = "subi1"} : <i32>
    %107 = shli %44#4, %64#0 {handshake.bb = 2 : ui32, handshake.name = "shli12"} : <i64>
    %108 = trunci %107 {handshake.bb = 2 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %109 = shli %44#5, %61#0 {handshake.bb = 2 : ui32, handshake.name = "shli13"} : <i64>
    %110 = trunci %109 {handshake.bb = 2 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %111 = addi %108, %110 {handshake.bb = 2 : ui32, handshake.name = "addi16"} : <i10>
    %112 = shli %44#6, %58#0 {handshake.bb = 2 : ui32, handshake.name = "shli14"} : <i64>
    %113 = trunci %112 {handshake.bb = 2 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %114 = shli %44#7, %55#0 {handshake.bb = 2 : ui32, handshake.name = "shli15"} : <i64>
    %115 = trunci %114 {handshake.bb = 2 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %116 = addi %113, %115 {handshake.bb = 2 : ui32, handshake.name = "addi17"} : <i10>
    %117 = addi %111, %116 {handshake.bb = 2 : ui32, handshake.name = "addi18"} : <i10>
    %118 = addi %117, %93 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i10>
    %addressResult_6, %dataResult_7 = store[%118] %106 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i10>, <i32>, <i10>, <i32>
    %119 = addi %24, %25 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i6>
    %120:2 = fork [2] %119 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i6>
    %121 = trunci %120#0 {handshake.bb = 2 : ui32, handshake.name = "trunci16"} : <i6> to <i5>
    %122 = constant %50 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = 30 : i6} : <>, <i6>
    %123 = cmpi ult, %120#1, %122 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i6>
    %124:6 = fork [6] %123 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i1>
    %trueResult, %falseResult = cond_br %124#0, %121 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %trueResult_8, %falseResult_9 = cond_br %124#1, %31#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %125 = buffer %32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i32>
    %126 = buffer %125, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %124#2, %126 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %124#5, %36#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %falseResult_13 {handshake.name = "sink1"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %124#4, %42#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_15 {handshake.name = "sink2"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %124#3, %48#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %127 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %128 = constant %127 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 30 : i32} : <>, <i32>
    %129 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %130 = constant %129 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 1 : i32} : <>, <i32>
    %131 = buffer %falseResult_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %132 = buffer %131, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %133 = addi %132, %130 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %134:2 = fork [2] %133 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %135 = cmpi ne, %134#1, %128 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i32>
    %136:3 = fork [3] %135 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %136#2, %134#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink4"} : <i32>
    %137 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %138 = buffer %137, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %136#1, %138 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink5"} : <i32>
    %139 = buffer %falseResult_17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <>
    %140 = buffer %139, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <>
    %trueResult_22, %falseResult_23 = cond_br %136#0, %140 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd, %0#1 : <>, <>
  }
}

