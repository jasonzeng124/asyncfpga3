module {
  handshake.func @image_resize(%arg0: memref<900xi32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "c", "a_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["a_end", "end"]} {
    %0:3 = fork [3] %arg3 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs:2, %memEnd = mem_controller[%arg0 : memref<900xi32>] %arg2 (%37, %addressResult, %addressResult_2, %dataResult_3, %addressResult_4, %addressResult_6, %dataResult_7) %falseResult_23 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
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
    %10 = mux %33#0 [%9, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i5>, <i5>] to <i5>
    %11:4 = fork [4] %10 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i5>
    %12 = extui %11#0 {handshake.bb = 2 : ui32, handshake.name = "extui8"} : <i5> to <i10>
    %13 = extui %11#1 {handshake.bb = 2 : ui32, handshake.name = "extui9"} : <i5> to <i10>
    %14 = buffer %11#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer0"} : <i5>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <i5>
    %16 = extui %15 {handshake.bb = 2 : ui32, handshake.name = "extui10"} : <i5> to <i6>
    %17 = constant %39 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 2 : i6} : <>, <i6>
    %18 = extui %11#3 {handshake.bb = 2 : ui32, handshake.name = "extui11"} : <i5> to <i6>
    %19 = constant %40 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 1 : i6} : <>, <i6>
    %20 = mux %33#3 [%5, %trueResult_8] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i32>
    %22 = buffer %21, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i32>
    %23:3 = fork [3] %22 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %24 = mux %33#4 [%4#2, %trueResult_10] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %25 = mux %33#1 [%4#0, %trueResult_12] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %26:2 = fork [2] %25 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %27 = extui %26#1 {handshake.bb = 2 : ui32, handshake.name = "extui12"} : <i32> to <i64>
    %28:8 = fork [8] %27 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i64>
    %29 = mux %33#2 [%4#1, %trueResult_14] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %30:2 = fork [2] %29 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i32>
    %31 = extui %30#1 {handshake.bb = 2 : ui32, handshake.name = "extui13"} : <i32> to <i64>
    %32:8 = fork [8] %31 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i64>
    %result_0, %index_1 = control_merge [%7#1, %trueResult_16]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %33:5 = fork [5] %index_1 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i1>
    %34 = buffer %result_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <>
    %36:2 = fork [2] %35 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <>
    %37 = constant %36#0 {handshake.bb = 2 : ui32, handshake.name = "constant2", value = 2 : i32} : <>, <i32>
    %38 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %39 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %40 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %41 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %42 = constant %41 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 4 : i64} : <>, <i64>
    %43:4 = fork [4] %42 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %44 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %45 = constant %44 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 3 : i64} : <>, <i64>
    %46:4 = fork [4] %45 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i64>
    %47 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %48 = constant %47 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 2 : i64} : <>, <i64>
    %49:4 = fork [4] %48 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i64>
    %50 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %51 = constant %50 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 1 : i64} : <>, <i64>
    %52:4 = fork [4] %51 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i64>
    %53 = shli %28#0, %52#3 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %54 = trunci %53 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %55 = shli %28#1, %49#3 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %56 = trunci %55 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %57 = addi %54, %56 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i10>
    %58 = shli %28#2, %46#3 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i64>
    %59 = trunci %58 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %60 = shli %28#3, %43#3 {handshake.bb = 2 : ui32, handshake.name = "shli3"} : <i64>
    %61 = trunci %60 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %62 = addi %59, %61 {handshake.bb = 2 : ui32, handshake.name = "addi8"} : <i10>
    %63 = addi %57, %62 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i10>
    %64 = addi %63, %12 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%64] %outputs#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %65 = subi %23#2, %dataResult {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %66 = shli %32#0, %52#2 {handshake.bb = 2 : ui32, handshake.name = "shli4"} : <i64>
    %67 = trunci %66 {handshake.bb = 2 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %68 = shli %32#1, %49#2 {handshake.bb = 2 : ui32, handshake.name = "shli5"} : <i64>
    %69 = trunci %68 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %70 = addi %67, %69 {handshake.bb = 2 : ui32, handshake.name = "addi10"} : <i10>
    %71 = shli %32#2, %46#2 {handshake.bb = 2 : ui32, handshake.name = "shli6"} : <i64>
    %72 = trunci %71 {handshake.bb = 2 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %73 = shli %32#3, %43#2 {handshake.bb = 2 : ui32, handshake.name = "shli7"} : <i64>
    %74 = trunci %73 {handshake.bb = 2 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %75 = addi %72, %74 {handshake.bb = 2 : ui32, handshake.name = "addi11"} : <i10>
    %76 = addi %70, %75 {handshake.bb = 2 : ui32, handshake.name = "addi12"} : <i10>
    %77 = addi %76, %13 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i10>
    %78 = buffer %77, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i10>
    %addressResult_2, %dataResult_3 = store[%78] %65 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i10>, <i32>, <i10>, <i32>
    %79 = addi %18, %19 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i6>
    %80:2 = fork [2] %79 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i6>
    %81 = extui %80#0 {handshake.bb = 2 : ui32, handshake.name = "extui14"} : <i6> to <i10>
    %82 = extui %80#1 {handshake.bb = 2 : ui32, handshake.name = "extui15"} : <i6> to <i10>
    %83 = shli %28#4, %52#1 {handshake.bb = 2 : ui32, handshake.name = "shli8"} : <i64>
    %84 = trunci %83 {handshake.bb = 2 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %85 = shli %28#5, %49#1 {handshake.bb = 2 : ui32, handshake.name = "shli9"} : <i64>
    %86 = trunci %85 {handshake.bb = 2 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %87 = addi %84, %86 {handshake.bb = 2 : ui32, handshake.name = "addi13"} : <i10>
    %88 = shli %28#6, %46#1 {handshake.bb = 2 : ui32, handshake.name = "shli10"} : <i64>
    %89 = trunci %88 {handshake.bb = 2 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %90 = shli %28#7, %43#1 {handshake.bb = 2 : ui32, handshake.name = "shli11"} : <i64>
    %91 = trunci %90 {handshake.bb = 2 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %92 = addi %89, %91 {handshake.bb = 2 : ui32, handshake.name = "addi14"} : <i10>
    %93 = addi %87, %92 {handshake.bb = 2 : ui32, handshake.name = "addi15"} : <i10>
    %94 = addi %93, %81 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i10>
    %addressResult_4, %dataResult_5 = load[%94] %outputs#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %95 = subi %23#1, %dataResult_5 {handshake.bb = 2 : ui32, handshake.name = "subi1"} : <i32>
    %96 = shli %32#4, %52#0 {handshake.bb = 2 : ui32, handshake.name = "shli12"} : <i64>
    %97 = trunci %96 {handshake.bb = 2 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %98 = shli %32#5, %49#0 {handshake.bb = 2 : ui32, handshake.name = "shli13"} : <i64>
    %99 = trunci %98 {handshake.bb = 2 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %100 = addi %97, %99 {handshake.bb = 2 : ui32, handshake.name = "addi16"} : <i10>
    %101 = shli %32#6, %46#0 {handshake.bb = 2 : ui32, handshake.name = "shli14"} : <i64>
    %102 = trunci %101 {handshake.bb = 2 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %103 = shli %32#7, %43#0 {handshake.bb = 2 : ui32, handshake.name = "shli15"} : <i64>
    %104 = trunci %103 {handshake.bb = 2 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %105 = addi %102, %104 {handshake.bb = 2 : ui32, handshake.name = "addi17"} : <i10>
    %106 = addi %100, %105 {handshake.bb = 2 : ui32, handshake.name = "addi18"} : <i10>
    %107 = addi %106, %82 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i10>
    %108 = buffer %107, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i10>
    %addressResult_6, %dataResult_7 = store[%108] %95 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i10>, <i32>, <i10>, <i32>
    %109 = addi %16, %17 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i6>
    %110:2 = fork [2] %109 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i6>
    %111 = trunci %110#0 {handshake.bb = 2 : ui32, handshake.name = "trunci16"} : <i6> to <i5>
    %112 = constant %38 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = 30 : i6} : <>, <i6>
    %113 = cmpi ult, %110#1, %112 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i6>
    %114:6 = fork [6] %113 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i1>
    %trueResult, %falseResult = cond_br %114#0, %111 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %trueResult_8, %falseResult_9 = cond_br %114#1, %23#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %115 = buffer %24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i32>
    %116 = buffer %115, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %114#2, %116 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %117 = buffer %26#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %118 = buffer %117, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %114#5, %118 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %falseResult_13 {handshake.name = "sink1"} : <i32>
    %119 = buffer %30#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %120 = buffer %119, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %114#4, %120 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_15 {handshake.name = "sink2"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %114#3, %36#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %121 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %122 = constant %121 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 30 : i32} : <>, <i32>
    %123 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %124 = constant %123 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 1 : i32} : <>, <i32>
    %125 = addi %falseResult_11, %124 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %126:2 = fork [2] %125 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %127 = cmpi ne, %126#1, %122 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i32>
    %128:3 = fork [3] %127 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %128#2, %126#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink4"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %128#1, %falseResult_9 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink5"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %128#0, %falseResult_17 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd, %0#1 : <>, <>
  }
}

