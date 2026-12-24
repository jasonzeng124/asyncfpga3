module {
  handshake.func @image_resize(%arg0: memref<900xi32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "c", "a_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["a_end", "end"]} {
    %0:3 = fork [3] %arg3 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs:2, %memEnd = mem_controller[%arg0 : memref<900xi32>] %arg2 (%47, %addressResult, %addressResult_2, %dataResult_3, %addressResult_4, %addressResult_6, %dataResult_7) %falseResult_23 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %3 = mux %9#0 [%2, %trueResult_18] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i32>
    %5:3 = fork [3] %4 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i32>
    %6 = buffer %9#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i1>
    %7 = buffer %trueResult_20, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i32>
    %8 = mux %6 [%arg1, %7] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%0#2, %trueResult_22]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %9:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %10 = buffer %result, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <>
    %11:2 = fork [2] %10 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <>
    %12 = constant %11#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %13 = extui %12 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i1> to <i5>
    %14 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i5>
    %15 = mux %45#0 [%13, %14] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i5>, <i5>] to <i5>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer0"} : <i5>
    %17:4 = fork [4] %16 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i5>
    %18 = extui %17#0 {handshake.bb = 2 : ui32, handshake.name = "extui8"} : <i5> to <i10>
    %19 = extui %17#1 {handshake.bb = 2 : ui32, handshake.name = "extui9"} : <i5> to <i10>
    %20 = extui %17#2 {handshake.bb = 2 : ui32, handshake.name = "extui10"} : <i5> to <i6>
    %21 = constant %49 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 2 : i6} : <>, <i6>
    %22 = extui %17#3 {handshake.bb = 2 : ui32, handshake.name = "extui11"} : <i5> to <i6>
    %23 = constant %50 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 1 : i6} : <>, <i6>
    %24 = buffer %45#3, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i1>
    %25 = mux %24 [%8, %trueResult_8] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %26 = buffer %25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <i32>
    %27 = buffer %26, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i32>
    %28:3 = fork [3] %27 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %29 = buffer %45#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i1>
    %30 = buffer %trueResult_10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i32>
    %31 = mux %29 [%5#2, %30] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %32 = mux %45#1 [%5#0, %trueResult_12] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i32>
    %34 = buffer %33, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %35:2 = fork [2] %34 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %36 = extui %35#1 {handshake.bb = 2 : ui32, handshake.name = "extui12"} : <i32> to <i64>
    %37:8 = fork [8] %36 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i64>
    %38 = mux %45#2 [%5#1, %trueResult_14] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i32>
    %40 = buffer %39, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %41:2 = fork [2] %40 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i32>
    %42 = extui %41#1 {handshake.bb = 2 : ui32, handshake.name = "extui13"} : <i32> to <i64>
    %43:8 = fork [8] %42 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i64>
    %44 = buffer %trueResult_16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <>
    %result_0, %index_1 = control_merge [%11#1, %44]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %45:5 = fork [5] %index_1 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i1>
    %46:2 = fork [2] %result_0 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <>
    %47 = constant %46#0 {handshake.bb = 2 : ui32, handshake.name = "constant2", value = 2 : i32} : <>, <i32>
    %48 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %49 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %50 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %51 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %52 = constant %51 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 4 : i64} : <>, <i64>
    %53:4 = fork [4] %52 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %54 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %55 = constant %54 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 3 : i64} : <>, <i64>
    %56:4 = fork [4] %55 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i64>
    %57 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %58 = constant %57 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 2 : i64} : <>, <i64>
    %59:4 = fork [4] %58 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i64>
    %60 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %61 = constant %60 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 1 : i64} : <>, <i64>
    %62:4 = fork [4] %61 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i64>
    %63 = shli %37#0, %62#3 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %64 = trunci %63 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %65 = shli %37#1, %59#3 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %66 = trunci %65 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %67 = addi %64, %66 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i10>
    %68 = shli %37#2, %56#3 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i64>
    %69 = trunci %68 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %70 = shli %37#3, %53#3 {handshake.bb = 2 : ui32, handshake.name = "shli3"} : <i64>
    %71 = trunci %70 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %72 = addi %69, %71 {handshake.bb = 2 : ui32, handshake.name = "addi8"} : <i10>
    %73 = addi %67, %72 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i10>
    %74 = addi %73, %18 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i10>
    %75 = buffer %74, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i10>
    %addressResult, %dataResult = load[%75] %outputs#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %76 = subi %28#2, %dataResult {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %77 = shli %43#0, %62#2 {handshake.bb = 2 : ui32, handshake.name = "shli4"} : <i64>
    %78 = trunci %77 {handshake.bb = 2 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %79 = shli %43#1, %59#2 {handshake.bb = 2 : ui32, handshake.name = "shli5"} : <i64>
    %80 = trunci %79 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %81 = addi %78, %80 {handshake.bb = 2 : ui32, handshake.name = "addi10"} : <i10>
    %82 = shli %43#2, %56#2 {handshake.bb = 2 : ui32, handshake.name = "shli6"} : <i64>
    %83 = trunci %82 {handshake.bb = 2 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %84 = shli %43#3, %53#2 {handshake.bb = 2 : ui32, handshake.name = "shli7"} : <i64>
    %85 = trunci %84 {handshake.bb = 2 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %86 = addi %83, %85 {handshake.bb = 2 : ui32, handshake.name = "addi11"} : <i10>
    %87 = addi %81, %86 {handshake.bb = 2 : ui32, handshake.name = "addi12"} : <i10>
    %88 = addi %87, %19 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i10>
    %89 = buffer %88, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i10>
    %90 = buffer %89, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i10>
    %91 = buffer %90, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i10>
    %addressResult_2, %dataResult_3 = store[%91] %76 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i10>, <i32>, <i10>, <i32>
    %92 = addi %22, %23 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i6>
    %93:2 = fork [2] %92 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i6>
    %94 = extui %93#0 {handshake.bb = 2 : ui32, handshake.name = "extui14"} : <i6> to <i10>
    %95 = extui %93#1 {handshake.bb = 2 : ui32, handshake.name = "extui15"} : <i6> to <i10>
    %96 = shli %37#4, %62#1 {handshake.bb = 2 : ui32, handshake.name = "shli8"} : <i64>
    %97 = trunci %96 {handshake.bb = 2 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %98 = shli %37#5, %59#1 {handshake.bb = 2 : ui32, handshake.name = "shli9"} : <i64>
    %99 = trunci %98 {handshake.bb = 2 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %100 = addi %97, %99 {handshake.bb = 2 : ui32, handshake.name = "addi13"} : <i10>
    %101 = shli %37#6, %56#1 {handshake.bb = 2 : ui32, handshake.name = "shli10"} : <i64>
    %102 = trunci %101 {handshake.bb = 2 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %103 = shli %37#7, %53#1 {handshake.bb = 2 : ui32, handshake.name = "shli11"} : <i64>
    %104 = trunci %103 {handshake.bb = 2 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %105 = addi %102, %104 {handshake.bb = 2 : ui32, handshake.name = "addi14"} : <i10>
    %106 = addi %100, %105 {handshake.bb = 2 : ui32, handshake.name = "addi15"} : <i10>
    %107 = addi %106, %94 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i10>
    %addressResult_4, %dataResult_5 = load[%107] %outputs#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %108 = buffer %dataResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i32>
    %109 = subi %28#1, %108 {handshake.bb = 2 : ui32, handshake.name = "subi1"} : <i32>
    %110 = shli %43#4, %62#0 {handshake.bb = 2 : ui32, handshake.name = "shli12"} : <i64>
    %111 = trunci %110 {handshake.bb = 2 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %112 = shli %43#5, %59#0 {handshake.bb = 2 : ui32, handshake.name = "shli13"} : <i64>
    %113 = trunci %112 {handshake.bb = 2 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %114 = addi %111, %113 {handshake.bb = 2 : ui32, handshake.name = "addi16"} : <i10>
    %115 = shli %43#6, %56#0 {handshake.bb = 2 : ui32, handshake.name = "shli14"} : <i64>
    %116 = trunci %115 {handshake.bb = 2 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %117 = shli %43#7, %53#0 {handshake.bb = 2 : ui32, handshake.name = "shli15"} : <i64>
    %118 = trunci %117 {handshake.bb = 2 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %119 = addi %116, %118 {handshake.bb = 2 : ui32, handshake.name = "addi17"} : <i10>
    %120 = addi %114, %119 {handshake.bb = 2 : ui32, handshake.name = "addi18"} : <i10>
    %121 = addi %120, %95 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i10>
    %122 = buffer %121, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i10>
    %123 = buffer %122, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i10>
    %addressResult_6, %dataResult_7 = store[%123] %109 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i10>, <i32>, <i10>, <i32>
    %124 = addi %20, %21 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i6>
    %125:2 = fork [2] %124 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i6>
    %126 = trunci %125#0 {handshake.bb = 2 : ui32, handshake.name = "trunci16"} : <i6> to <i5>
    %127 = constant %48 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = 30 : i6} : <>, <i6>
    %128 = cmpi ult, %125#1, %127 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i6>
    %129 = buffer %128, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i1>
    %130:6 = fork [6] %129 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i1>
    %trueResult, %falseResult = cond_br %130#0, %126 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %131 = buffer %130#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i1>
    %132 = buffer %131, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %132, %28#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %133 = buffer %31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i32>
    %134 = buffer %133, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %130#2, %134 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %130#5, %35#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %falseResult_13 {handshake.name = "sink1"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %130#4, %41#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_15 {handshake.name = "sink2"} : <i32>
    %135 = buffer %46#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <>
    %trueResult_16, %falseResult_17 = cond_br %130#3, %135 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %136 = buffer %falseResult_17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <>
    %137 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %138 = constant %137 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 30 : i32} : <>, <i32>
    %139 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %140 = constant %139 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 1 : i32} : <>, <i32>
    %141 = addi %falseResult_11, %140 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %142:2 = fork [2] %141 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %143 = cmpi ne, %142#1, %138 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i32>
    %144 = buffer %143, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i1>
    %145 = buffer %144, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i1>
    %146:3 = fork [3] %145 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %147 = buffer %142#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %146#2, %147 {handshake.bb = 3 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink4"} : <i32>
    %148 = buffer %146#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i1>
    %trueResult_20, %falseResult_21 = cond_br %148, %falseResult_9 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink5"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %146#0, %136 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd, %0#1 : <>, <>
  }
}

