module {
  handshake.func @image_resize(%arg0: memref<900xi32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "c", "a_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 5.000000e-01 : f64, "1" = 0.33333332999999998 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["a_end", "end"]} {
    %0:3 = fork [3] %arg3 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs:2, %memEnd = mem_controller[%arg0 : memref<900xi32>] %arg2 (%43, %addressResult, %addressResult_2, %dataResult_3, %addressResult_4, %addressResult_6, %dataResult_7) %falseResult_23 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %3 = mux %7#0 [%2, %trueResult_18] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %5:3 = fork [3] %4 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i32>
    %6 = mux %7#1 [%arg1, %trueResult_20] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%0#2, %trueResult_22]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %7:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %8:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <>
    %9 = constant %8#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %10 = extui %9 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i1> to <i5>
    %11 = buffer %6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %12 = mux %41#0 [%10, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i5>, <i5>] to <i5>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i5>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i5>
    %15:4 = fork [4] %14 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i5>
    %16 = extui %15#0 {handshake.bb = 2 : ui32, handshake.name = "extui8"} : <i5> to <i10>
    %17 = buffer %15#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i5>
    %18 = buffer %17, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i5>
    %19 = extui %18 {handshake.bb = 2 : ui32, handshake.name = "extui9"} : <i5> to <i10>
    %20 = extui %15#2 {handshake.bb = 2 : ui32, handshake.name = "extui10"} : <i5> to <i6>
    %21 = constant %45 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 2 : i6} : <>, <i6>
    %22 = extui %15#3 {handshake.bb = 2 : ui32, handshake.name = "extui11"} : <i5> to <i6>
    %23 = constant %46 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 1 : i6} : <>, <i6>
    %24 = mux %41#3 [%11, %trueResult_8] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %25 = buffer %24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %26 = buffer %25, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %27:3 = fork [3] %26 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %28 = mux %41#4 [%5#2, %trueResult_10] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %29 = mux %41#1 [%5#0, %trueResult_12] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %31 = buffer %30, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i32>
    %32:2 = fork [2] %31 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %33 = extui %32#1 {handshake.bb = 2 : ui32, handshake.name = "extui12"} : <i32> to <i64>
    %34:8 = fork [8] %33 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i64>
    %35 = mux %41#2 [%5#1, %trueResult_14] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %36 = buffer %35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i32>
    %37 = buffer %36, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i32>
    %38:2 = fork [2] %37 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i32>
    %39 = extui %38#1 {handshake.bb = 2 : ui32, handshake.name = "extui13"} : <i32> to <i64>
    %40:8 = fork [8] %39 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i64>
    %result_0, %index_1 = control_merge [%8#1, %trueResult_16]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %41:5 = fork [5] %index_1 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i1>
    %42:2 = fork [2] %result_0 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <>
    %43 = constant %42#0 {handshake.bb = 2 : ui32, handshake.name = "constant2", value = 2 : i32} : <>, <i32>
    %44 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %45 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %46 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %47 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %48 = constant %47 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 4 : i64} : <>, <i64>
    %49:4 = fork [4] %48 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %50 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %51 = constant %50 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 3 : i64} : <>, <i64>
    %52:4 = fork [4] %51 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i64>
    %53 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %54 = constant %53 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 2 : i64} : <>, <i64>
    %55:4 = fork [4] %54 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i64>
    %56 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %57 = constant %56 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 1 : i64} : <>, <i64>
    %58:4 = fork [4] %57 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i64>
    %59 = shli %34#0, %58#3 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %60 = trunci %59 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %61 = shli %34#1, %55#3 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %62 = trunci %61 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %63 = addi %60, %62 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i10>
    %64 = shli %34#2, %52#3 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i64>
    %65 = trunci %64 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %66 = shli %34#3, %49#3 {handshake.bb = 2 : ui32, handshake.name = "shli3"} : <i64>
    %67 = trunci %66 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %68 = addi %65, %67 {handshake.bb = 2 : ui32, handshake.name = "addi8"} : <i10>
    %69 = addi %63, %68 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i10>
    %70 = buffer %16, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i10>
    %71 = buffer %69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i10>
    %72 = addi %71, %70 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%72] %outputs#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %73 = buffer %27#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %74 = subi %73, %dataResult {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %75 = shli %40#0, %58#2 {handshake.bb = 2 : ui32, handshake.name = "shli4"} : <i64>
    %76 = trunci %75 {handshake.bb = 2 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %77 = shli %40#1, %55#2 {handshake.bb = 2 : ui32, handshake.name = "shli5"} : <i64>
    %78 = trunci %77 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %79 = addi %76, %78 {handshake.bb = 2 : ui32, handshake.name = "addi10"} : <i10>
    %80 = shli %40#2, %52#2 {handshake.bb = 2 : ui32, handshake.name = "shli6"} : <i64>
    %81 = trunci %80 {handshake.bb = 2 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %82 = shli %40#3, %49#2 {handshake.bb = 2 : ui32, handshake.name = "shli7"} : <i64>
    %83 = trunci %82 {handshake.bb = 2 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %84 = addi %81, %83 {handshake.bb = 2 : ui32, handshake.name = "addi11"} : <i10>
    %85 = addi %79, %84 {handshake.bb = 2 : ui32, handshake.name = "addi12"} : <i10>
    %86 = buffer %85, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i10>
    %87 = addi %86, %19 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i10>
    %addressResult_2, %dataResult_3 = store[%87] %74 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i10>, <i32>, <i10>, <i32>
    %88 = buffer %22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i6>
    %89 = addi %88, %23 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i6>
    %90:2 = fork [2] %89 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i6>
    %91 = extui %90#0 {handshake.bb = 2 : ui32, handshake.name = "extui14"} : <i6> to <i10>
    %92 = extui %90#1 {handshake.bb = 2 : ui32, handshake.name = "extui15"} : <i6> to <i10>
    %93 = shli %34#4, %58#1 {handshake.bb = 2 : ui32, handshake.name = "shli8"} : <i64>
    %94 = trunci %93 {handshake.bb = 2 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %95 = shli %34#5, %55#1 {handshake.bb = 2 : ui32, handshake.name = "shli9"} : <i64>
    %96 = trunci %95 {handshake.bb = 2 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %97 = addi %94, %96 {handshake.bb = 2 : ui32, handshake.name = "addi13"} : <i10>
    %98 = shli %34#6, %52#1 {handshake.bb = 2 : ui32, handshake.name = "shli10"} : <i64>
    %99 = trunci %98 {handshake.bb = 2 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %100 = shli %34#7, %49#1 {handshake.bb = 2 : ui32, handshake.name = "shli11"} : <i64>
    %101 = trunci %100 {handshake.bb = 2 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %102 = addi %99, %101 {handshake.bb = 2 : ui32, handshake.name = "addi14"} : <i10>
    %103 = addi %97, %102 {handshake.bb = 2 : ui32, handshake.name = "addi15"} : <i10>
    %104 = buffer %103, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i10>
    %105 = addi %104, %91 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i10>
    %addressResult_4, %dataResult_5 = load[%105] %outputs#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %106 = buffer %27#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i32>
    %107 = subi %106, %dataResult_5 {handshake.bb = 2 : ui32, handshake.name = "subi1"} : <i32>
    %108 = shli %40#4, %58#0 {handshake.bb = 2 : ui32, handshake.name = "shli12"} : <i64>
    %109 = trunci %108 {handshake.bb = 2 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %110 = shli %40#5, %55#0 {handshake.bb = 2 : ui32, handshake.name = "shli13"} : <i64>
    %111 = trunci %110 {handshake.bb = 2 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %112 = addi %109, %111 {handshake.bb = 2 : ui32, handshake.name = "addi16"} : <i10>
    %113 = shli %40#6, %52#0 {handshake.bb = 2 : ui32, handshake.name = "shli14"} : <i64>
    %114 = trunci %113 {handshake.bb = 2 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %115 = shli %40#7, %49#0 {handshake.bb = 2 : ui32, handshake.name = "shli15"} : <i64>
    %116 = trunci %115 {handshake.bb = 2 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %117 = addi %114, %116 {handshake.bb = 2 : ui32, handshake.name = "addi17"} : <i10>
    %118 = addi %112, %117 {handshake.bb = 2 : ui32, handshake.name = "addi18"} : <i10>
    %119 = buffer %118, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i10>
    %120 = addi %119, %92 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i10>
    %121 = buffer %120, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i10>
    %addressResult_6, %dataResult_7 = store[%121] %107 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i10>, <i32>, <i10>, <i32>
    %122 = addi %20, %21 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i6>
    %123:2 = fork [2] %122 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i6>
    %124 = buffer %123#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i6>
    %125 = trunci %124 {handshake.bb = 2 : ui32, handshake.name = "trunci16"} : <i6> to <i5>
    %126 = constant %44 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = 30 : i6} : <>, <i6>
    %127 = cmpi ult, %123#1, %126 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i6>
    %128 = buffer %127, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i1>
    %129:6 = fork [6] %128 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i1>
    %trueResult, %falseResult = cond_br %129#0, %125 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %trueResult_8, %falseResult_9 = cond_br %129#1, %27#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %130 = buffer %28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %131 = buffer %130, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %129#2, %131 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %129#5, %32#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %falseResult_13 {handshake.name = "sink1"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %129#4, %38#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_15 {handshake.name = "sink2"} : <i32>
    %132 = buffer %42#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <>
    %trueResult_16, %falseResult_17 = cond_br %129#3, %132 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %133 = buffer %falseResult_9, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %134 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %135 = constant %134 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 30 : i32} : <>, <i32>
    %136 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %137 = constant %136 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 1 : i32} : <>, <i32>
    %138 = addi %falseResult_11, %137 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %139:2 = fork [2] %138 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %140 = buffer %139#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i32>
    %141 = cmpi ne, %140, %135 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i32>
    %142:3 = fork [3] %141 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %143 = buffer %139#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %142#2, %143 {handshake.bb = 3 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink4"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %142#1, %133 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink5"} : <i32>
    %144 = buffer %falseResult_17, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <>
    %trueResult_22, %falseResult_23 = cond_br %142#0, %144 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd, %0#1 : <>, <>
  }
}

