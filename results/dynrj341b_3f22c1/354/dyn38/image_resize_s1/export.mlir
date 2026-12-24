module {
  handshake.func @image_resize(%arg0: memref<900xi32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "c", "a_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["a_end", "end"]} {
    %0:3 = fork [3] %arg3 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs:2, %memEnd = mem_controller[%arg0 : memref<900xi32>] %arg2 (%33, %addressResult, %addressResult_2, %dataResult_3, %addressResult_4, %addressResult_6, %dataResult_7) %falseResult_23 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %3 = mux %6#0 [%2, %trueResult_18] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %4:3 = fork [3] %3 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i32>
    %5 = mux %6#1 [%arg1, %trueResult_20] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%0#2, %trueResult_22]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %6:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %7:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <>
    %8 = constant %7#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %9 = extui %8 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i1> to <i5>
    %10 = mux %31#0 [%9, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i5>, <i5>] to <i5>
    %11:4 = fork [4] %10 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i5>
    %12 = extui %11#0 {handshake.bb = 2 : ui32, handshake.name = "extui8"} : <i5> to <i10>
    %13 = extui %11#1 {handshake.bb = 2 : ui32, handshake.name = "extui9"} : <i5> to <i10>
    %14 = extui %11#2 {handshake.bb = 2 : ui32, handshake.name = "extui10"} : <i5> to <i6>
    %15 = constant %35 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 2 : i6} : <>, <i6>
    %16 = extui %11#3 {handshake.bb = 2 : ui32, handshake.name = "extui11"} : <i5> to <i6>
    %17 = constant %36 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 1 : i6} : <>, <i6>
    %18 = mux %31#3 [%5, %trueResult_8] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer0"} : <i32>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <i32>
    %21:3 = fork [3] %20 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %22 = mux %31#4 [%4#2, %trueResult_10] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %23 = mux %31#1 [%4#0, %trueResult_12] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %24:2 = fork [2] %23 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %25 = extui %24#1 {handshake.bb = 2 : ui32, handshake.name = "extui12"} : <i32> to <i64>
    %26:8 = fork [8] %25 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i64>
    %27 = mux %31#2 [%4#1, %trueResult_14] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %28:2 = fork [2] %27 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i32>
    %29 = extui %28#1 {handshake.bb = 2 : ui32, handshake.name = "extui13"} : <i32> to <i64>
    %30:8 = fork [8] %29 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i64>
    %result_0, %index_1 = control_merge [%7#1, %trueResult_16]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %31:5 = fork [5] %index_1 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i1>
    %32:2 = fork [2] %result_0 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <>
    %33 = constant %32#0 {handshake.bb = 2 : ui32, handshake.name = "constant2", value = 2 : i32} : <>, <i32>
    %34 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %35 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %36 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %37 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %38 = constant %37 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 4 : i64} : <>, <i64>
    %39:4 = fork [4] %38 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %40 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %41 = constant %40 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 3 : i64} : <>, <i64>
    %42:4 = fork [4] %41 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i64>
    %43 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %44 = constant %43 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 2 : i64} : <>, <i64>
    %45:4 = fork [4] %44 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i64>
    %46 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %47 = constant %46 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 1 : i64} : <>, <i64>
    %48:4 = fork [4] %47 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i64>
    %49 = shli %26#0, %48#3 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %50 = trunci %49 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %51 = shli %26#1, %45#3 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %52 = trunci %51 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %53 = addi %50, %52 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i10>
    %54 = shli %26#2, %42#3 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i64>
    %55 = trunci %54 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %56 = shli %26#3, %39#3 {handshake.bb = 2 : ui32, handshake.name = "shli3"} : <i64>
    %57 = trunci %56 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %58 = addi %55, %57 {handshake.bb = 2 : ui32, handshake.name = "addi8"} : <i10>
    %59 = addi %53, %58 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i10>
    %60 = addi %59, %12 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%60] %outputs#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %61 = subi %21#2, %dataResult {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %62 = shli %30#0, %48#2 {handshake.bb = 2 : ui32, handshake.name = "shli4"} : <i64>
    %63 = trunci %62 {handshake.bb = 2 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %64 = shli %30#1, %45#2 {handshake.bb = 2 : ui32, handshake.name = "shli5"} : <i64>
    %65 = trunci %64 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %66 = addi %63, %65 {handshake.bb = 2 : ui32, handshake.name = "addi10"} : <i10>
    %67 = shli %30#2, %42#2 {handshake.bb = 2 : ui32, handshake.name = "shli6"} : <i64>
    %68 = trunci %67 {handshake.bb = 2 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %69 = shli %30#3, %39#2 {handshake.bb = 2 : ui32, handshake.name = "shli7"} : <i64>
    %70 = trunci %69 {handshake.bb = 2 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %71 = addi %68, %70 {handshake.bb = 2 : ui32, handshake.name = "addi11"} : <i10>
    %72 = addi %66, %71 {handshake.bb = 2 : ui32, handshake.name = "addi12"} : <i10>
    %73 = addi %72, %13 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i10>
    %74 = buffer %73, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i10>
    %75 = buffer %74, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i10>
    %addressResult_2, %dataResult_3 = store[%75] %61 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i10>, <i32>, <i10>, <i32>
    %76 = addi %16, %17 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i6>
    %77:2 = fork [2] %76 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i6>
    %78 = extui %77#0 {handshake.bb = 2 : ui32, handshake.name = "extui14"} : <i6> to <i10>
    %79 = extui %77#1 {handshake.bb = 2 : ui32, handshake.name = "extui15"} : <i6> to <i10>
    %80 = shli %26#4, %48#1 {handshake.bb = 2 : ui32, handshake.name = "shli8"} : <i64>
    %81 = trunci %80 {handshake.bb = 2 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %82 = shli %26#5, %45#1 {handshake.bb = 2 : ui32, handshake.name = "shli9"} : <i64>
    %83 = trunci %82 {handshake.bb = 2 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %84 = addi %81, %83 {handshake.bb = 2 : ui32, handshake.name = "addi13"} : <i10>
    %85 = shli %26#6, %42#1 {handshake.bb = 2 : ui32, handshake.name = "shli10"} : <i64>
    %86 = trunci %85 {handshake.bb = 2 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %87 = shli %26#7, %39#1 {handshake.bb = 2 : ui32, handshake.name = "shli11"} : <i64>
    %88 = trunci %87 {handshake.bb = 2 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %89 = addi %86, %88 {handshake.bb = 2 : ui32, handshake.name = "addi14"} : <i10>
    %90 = addi %84, %89 {handshake.bb = 2 : ui32, handshake.name = "addi15"} : <i10>
    %91 = addi %90, %78 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i10>
    %addressResult_4, %dataResult_5 = load[%91] %outputs#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %92 = subi %21#1, %dataResult_5 {handshake.bb = 2 : ui32, handshake.name = "subi1"} : <i32>
    %93 = shli %30#4, %48#0 {handshake.bb = 2 : ui32, handshake.name = "shli12"} : <i64>
    %94 = trunci %93 {handshake.bb = 2 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %95 = shli %30#5, %45#0 {handshake.bb = 2 : ui32, handshake.name = "shli13"} : <i64>
    %96 = trunci %95 {handshake.bb = 2 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %97 = addi %94, %96 {handshake.bb = 2 : ui32, handshake.name = "addi16"} : <i10>
    %98 = shli %30#6, %42#0 {handshake.bb = 2 : ui32, handshake.name = "shli14"} : <i64>
    %99 = trunci %98 {handshake.bb = 2 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %100 = shli %30#7, %39#0 {handshake.bb = 2 : ui32, handshake.name = "shli15"} : <i64>
    %101 = trunci %100 {handshake.bb = 2 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %102 = addi %99, %101 {handshake.bb = 2 : ui32, handshake.name = "addi17"} : <i10>
    %103 = addi %97, %102 {handshake.bb = 2 : ui32, handshake.name = "addi18"} : <i10>
    %104 = addi %103, %79 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i10>
    %105 = buffer %104, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i10>
    %106 = buffer %105, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i10>
    %addressResult_6, %dataResult_7 = store[%106] %92 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i10>, <i32>, <i10>, <i32>
    %107 = addi %14, %15 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i6>
    %108 = buffer %107, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i6>
    %109 = buffer %108, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i6>
    %110:2 = fork [2] %109 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i6>
    %111 = trunci %110#0 {handshake.bb = 2 : ui32, handshake.name = "trunci16"} : <i6> to <i5>
    %112 = constant %34 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = 30 : i6} : <>, <i6>
    %113 = cmpi ult, %110#1, %112 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i6>
    %114:6 = fork [6] %113 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i1>
    %trueResult, %falseResult = cond_br %114#0, %111 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %trueResult_8, %falseResult_9 = cond_br %114#1, %21#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %115 = buffer %22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i32>
    %116 = buffer %115, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %114#2, %116 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %117 = buffer %24#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i32>
    %118 = buffer %117, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %114#5, %118 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %falseResult_13 {handshake.name = "sink1"} : <i32>
    %119 = buffer %28#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %120 = buffer %119, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %114#4, %120 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_15 {handshake.name = "sink2"} : <i32>
    %121 = buffer %32#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <>
    %122 = buffer %121, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <>
    %trueResult_16, %falseResult_17 = cond_br %114#3, %122 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %123 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %124 = constant %123 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 30 : i32} : <>, <i32>
    %125 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %126 = constant %125 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 1 : i32} : <>, <i32>
    %127 = addi %falseResult_11, %126 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %128:2 = fork [2] %127 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %129 = cmpi ne, %128#1, %124 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i32>
    %130:3 = fork [3] %129 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %130#2, %128#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink4"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %130#1, %falseResult_9 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink5"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %130#0, %falseResult_17 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd, %0#1 : <>, <>
  }
}

