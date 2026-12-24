module {
  handshake.func @image_resize(%arg0: memref<900xi32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "c", "a_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["a_end", "end"]} {
    %0:3 = fork [3] %arg3 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs:2, %memEnd = mem_controller[%arg0 : memref<900xi32>] %arg2 (%38, %addressResult, %addressResult_2, %dataResult_3, %addressResult_4, %addressResult_6, %dataResult_7) %falseResult_23 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %3 = mux %7#0 [%2, %trueResult_18] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i32>
    %5:3 = fork [3] %4 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i32>
    %6 = mux %7#1 [%arg1, %trueResult_20] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%0#2, %trueResult_22]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %7:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %8:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <>
    %9 = constant %8#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %10 = extui %9 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i1> to <i5>
    %11 = mux %34#0 [%10, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i5>, <i5>] to <i5>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer0"} : <i5>
    %13:4 = fork [4] %12 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i5>
    %14 = extui %13#0 {handshake.bb = 2 : ui32, handshake.name = "extui8"} : <i5> to <i10>
    %15 = extui %13#1 {handshake.bb = 2 : ui32, handshake.name = "extui9"} : <i5> to <i10>
    %16 = extui %13#2 {handshake.bb = 2 : ui32, handshake.name = "extui10"} : <i5> to <i6>
    %17 = constant %40 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 2 : i6} : <>, <i6>
    %18 = extui %13#3 {handshake.bb = 2 : ui32, handshake.name = "extui11"} : <i5> to <i6>
    %19 = constant %41 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 1 : i6} : <>, <i6>
    %20 = mux %34#3 [%6, %trueResult_8] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i32>
    %22 = buffer %21, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i32>
    %23:3 = fork [3] %22 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %24 = mux %34#4 [%5#2, %trueResult_10] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %25 = mux %34#1 [%5#0, %trueResult_12] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %26:2 = fork [2] %25 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %27 = extui %26#1 {handshake.bb = 2 : ui32, handshake.name = "extui12"} : <i32> to <i64>
    %28:8 = fork [8] %27 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i64>
    %29 = mux %34#2 [%5#1, %trueResult_14] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %30:2 = fork [2] %29 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i32>
    %31 = extui %30#1 {handshake.bb = 2 : ui32, handshake.name = "extui13"} : <i32> to <i64>
    %32:8 = fork [8] %31 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i64>
    %result_0, %index_1 = control_merge [%8#1, %trueResult_16]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %33 = buffer %index_1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i1>
    %34:5 = fork [5] %33 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i1>
    %35 = buffer %result_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <>
    %36 = buffer %35, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <>
    %37:2 = fork [2] %36 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <>
    %38 = constant %37#0 {handshake.bb = 2 : ui32, handshake.name = "constant2", value = 2 : i32} : <>, <i32>
    %39 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %40 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %41 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %42 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %43 = constant %42 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 4 : i64} : <>, <i64>
    %44:4 = fork [4] %43 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %45 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %46 = constant %45 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 3 : i64} : <>, <i64>
    %47:4 = fork [4] %46 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i64>
    %48 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %49 = constant %48 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 2 : i64} : <>, <i64>
    %50:4 = fork [4] %49 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i64>
    %51 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %52 = constant %51 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 1 : i64} : <>, <i64>
    %53:4 = fork [4] %52 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i64>
    %54 = shli %28#0, %53#3 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %55 = trunci %54 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %56 = shli %28#1, %50#3 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %57 = trunci %56 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %58 = addi %55, %57 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i10>
    %59 = shli %28#2, %47#3 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i64>
    %60 = trunci %59 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %61 = shli %28#3, %44#3 {handshake.bb = 2 : ui32, handshake.name = "shli3"} : <i64>
    %62 = trunci %61 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %63 = addi %60, %62 {handshake.bb = 2 : ui32, handshake.name = "addi8"} : <i10>
    %64 = addi %58, %63 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i10>
    %65 = addi %64, %14 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%65] %outputs#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %66 = buffer %23#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i32>
    %67 = buffer %dataResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i32>
    %68 = subi %66, %67 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %69 = shli %32#0, %53#2 {handshake.bb = 2 : ui32, handshake.name = "shli4"} : <i64>
    %70 = trunci %69 {handshake.bb = 2 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %71 = shli %32#1, %50#2 {handshake.bb = 2 : ui32, handshake.name = "shli5"} : <i64>
    %72 = trunci %71 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %73 = addi %70, %72 {handshake.bb = 2 : ui32, handshake.name = "addi10"} : <i10>
    %74 = shli %32#2, %47#2 {handshake.bb = 2 : ui32, handshake.name = "shli6"} : <i64>
    %75 = trunci %74 {handshake.bb = 2 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %76 = shli %32#3, %44#2 {handshake.bb = 2 : ui32, handshake.name = "shli7"} : <i64>
    %77 = trunci %76 {handshake.bb = 2 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %78 = addi %75, %77 {handshake.bb = 2 : ui32, handshake.name = "addi11"} : <i10>
    %79 = addi %73, %78 {handshake.bb = 2 : ui32, handshake.name = "addi12"} : <i10>
    %80 = addi %79, %15 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i10>
    %81 = buffer %80, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i10>
    %82 = buffer %81, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i10>
    %83 = buffer %82, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i10>
    %addressResult_2, %dataResult_3 = store[%83] %68 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i10>, <i32>, <i10>, <i32>
    %84 = addi %18, %19 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i6>
    %85:2 = fork [2] %84 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i6>
    %86 = extui %85#0 {handshake.bb = 2 : ui32, handshake.name = "extui14"} : <i6> to <i10>
    %87 = extui %85#1 {handshake.bb = 2 : ui32, handshake.name = "extui15"} : <i6> to <i10>
    %88 = shli %28#4, %53#1 {handshake.bb = 2 : ui32, handshake.name = "shli8"} : <i64>
    %89 = trunci %88 {handshake.bb = 2 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %90 = shli %28#5, %50#1 {handshake.bb = 2 : ui32, handshake.name = "shli9"} : <i64>
    %91 = trunci %90 {handshake.bb = 2 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %92 = addi %89, %91 {handshake.bb = 2 : ui32, handshake.name = "addi13"} : <i10>
    %93 = shli %28#6, %47#1 {handshake.bb = 2 : ui32, handshake.name = "shli10"} : <i64>
    %94 = trunci %93 {handshake.bb = 2 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %95 = shli %28#7, %44#1 {handshake.bb = 2 : ui32, handshake.name = "shli11"} : <i64>
    %96 = trunci %95 {handshake.bb = 2 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %97 = addi %94, %96 {handshake.bb = 2 : ui32, handshake.name = "addi14"} : <i10>
    %98 = addi %92, %97 {handshake.bb = 2 : ui32, handshake.name = "addi15"} : <i10>
    %99 = addi %98, %86 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i10>
    %addressResult_4, %dataResult_5 = load[%99] %outputs#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %100 = subi %23#1, %dataResult_5 {handshake.bb = 2 : ui32, handshake.name = "subi1"} : <i32>
    %101 = shli %32#4, %53#0 {handshake.bb = 2 : ui32, handshake.name = "shli12"} : <i64>
    %102 = trunci %101 {handshake.bb = 2 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %103 = shli %32#5, %50#0 {handshake.bb = 2 : ui32, handshake.name = "shli13"} : <i64>
    %104 = trunci %103 {handshake.bb = 2 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %105 = addi %102, %104 {handshake.bb = 2 : ui32, handshake.name = "addi16"} : <i10>
    %106 = shli %32#6, %47#0 {handshake.bb = 2 : ui32, handshake.name = "shli14"} : <i64>
    %107 = trunci %106 {handshake.bb = 2 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %108 = shli %32#7, %44#0 {handshake.bb = 2 : ui32, handshake.name = "shli15"} : <i64>
    %109 = trunci %108 {handshake.bb = 2 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %110 = addi %107, %109 {handshake.bb = 2 : ui32, handshake.name = "addi17"} : <i10>
    %111 = addi %105, %110 {handshake.bb = 2 : ui32, handshake.name = "addi18"} : <i10>
    %112 = addi %111, %87 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i10>
    %113 = buffer %100, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i32>
    %114 = buffer %112, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i10>
    %115 = buffer %114, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i10>
    %addressResult_6, %dataResult_7 = store[%115] %113 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i10>, <i32>, <i10>, <i32>
    %116 = buffer %16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <i6>
    %117 = addi %116, %17 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i6>
    %118:2 = fork [2] %117 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i6>
    %119 = trunci %118#0 {handshake.bb = 2 : ui32, handshake.name = "trunci16"} : <i6> to <i5>
    %120 = constant %39 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = 30 : i6} : <>, <i6>
    %121 = cmpi ult, %118#1, %120 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i6>
    %122 = buffer %121, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i1>
    %123:6 = fork [6] %122 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i1>
    %124 = buffer %123#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i1>
    %trueResult, %falseResult = cond_br %124, %119 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %trueResult_8, %falseResult_9 = cond_br %123#1, %23#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %125 = buffer %24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i32>
    %126 = buffer %125, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %127 = buffer %123#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i1>
    %trueResult_10, %falseResult_11 = cond_br %127, %126 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %128 = buffer %26#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i32>
    %129 = buffer %128, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %123#5, %129 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %falseResult_13 {handshake.name = "sink1"} : <i32>
    %130 = buffer %30#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %131 = buffer %130, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %123#4, %131 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_15 {handshake.name = "sink2"} : <i32>
    %132 = buffer %37#1, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <>
    %trueResult_16, %falseResult_17 = cond_br %123#3, %132 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %133 = buffer %falseResult_17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <>
    %134 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %135 = constant %134 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 30 : i32} : <>, <i32>
    %136 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %137 = constant %136 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 1 : i32} : <>, <i32>
    %138 = addi %falseResult_11, %137 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %139 = buffer %138, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %140:2 = fork [2] %139 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %141 = cmpi ne, %140#1, %135 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i32>
    %142:3 = fork [3] %141 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %142#2, %140#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink4"} : <i32>
    %143 = buffer %falseResult_9, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %142#1, %143 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink5"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %142#0, %133 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd, %0#1 : <>, <>
  }
}

