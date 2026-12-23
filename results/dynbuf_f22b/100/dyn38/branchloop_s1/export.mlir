module {
  handshake.func @branchloop(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [5 : ui32, 6 : ui32, 1 : ui32], "1" = [2 : ui32, 4 : ui32, 6 : ui32, 1 : ui32], "2" = [2 : ui32, 3 : ui32, 4 : ui32, 6 : ui32, 1 : ui32], "3" = [3 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 1 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:3 = fork [3] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %5#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult_0, %falseResult_1 = cond_br %5#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i1>
    %7 = extui %falseResult_1 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %8 = extui %trueResult_0 {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_2, %falseResult_3 = cond_br %5#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %9 = buffer %19#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %10 = mux %9 [%trueResult, %trueResult_28] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %12:2 = fork [2] %11 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %13 = buffer %12#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %14 = trunci %13 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %15 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %16 = mux %19#1 [%8, %trueResult_30] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %17 = buffer %trueResult_32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <>
    %result, %index = control_merge [%trueResult_2, %17]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %18 = buffer %index, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i1>
    %19:2 = fork [2] %18 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %22 = andi %14, %15 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %23 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %24 = cmpi eq, %22, %23 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %25:3 = fork [3] %24 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %26 = buffer %12#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %27 = buffer %25#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %27, %26 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %28 = buffer %16, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %25#1, %29 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %30 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %trueResult_8, %falseResult_9 = cond_br %25#2, %30 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %31:2 = fork [2] %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %32 = trunci %31#0 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i32> to <i2>
    %33 = buffer %falseResult_7, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i32>
    %34 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <>
    %35 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %36 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs0_0"} : <>
    %37 = constant %36 {handshake.bb = 2 : ui32, handshake.name = "constant_cs0_0", value = -1 : i2} : <>, <i2>
    %38 = andi %32, %37 {handshake.bb = 2 : ui32, handshake.name = "andi1"} : <i2>
    %39 = constant %35 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = -1 : i2} : <>, <i2>
    %40 = cmpi eq, %38, %39 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i2>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i1>
    %42:3 = fork [3] %41 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %43 = buffer %31#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %42#0, %43 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %42#1, %33 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %44 = buffer %34, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <>
    %trueResult_14, %falseResult_15 = cond_br %42#2, %44 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %45 = buffer %trueResult_10, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %46 = buffer %55#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i1>
    %47 = buffer %trueResult_18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer61"} : <i32>
    %48 = mux %46 [%45, %47] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %49 = mux %55#1 [%trueResult_12, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i32>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i32>
    %52:8 = fork [8] %51 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i32>
    %53 = buffer %trueResult_14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <>
    %result_16, %index_17 = control_merge [%53, %trueResult_22]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %54 = buffer %index_17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i1>
    %55:2 = fork [2] %54 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i1>
    %56 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %57 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %58 = constant %57 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 2 : i32} : <>, <i32>
    %59 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %60 = constant %59 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 4 : i32} : <>, <i32>
    %61 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %62 = constant %61 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 5 : i32} : <>, <i32>
    %63 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %64 = constant %63 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 6 : i32} : <>, <i32>
    %65 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %66 = constant %65 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 7 : i32} : <>, <i32>
    %67 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %68 = constant %67 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 8 : i32} : <>, <i32>
    %69 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_8"} : <>
    %70 = constant %69 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_8", value = 1 : i32} : <>, <i32>
    %71 = shrsi %48, %70 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %72 = buffer %71, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i32>
    %73:3 = fork [3] %72 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %74 = trunci %73#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %75 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_7"} : <>
    %76 = constant %75 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_7", value = 1 : i32} : <>, <i32>
    %77 = addi %52#7, %76 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i32>
    %78 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs3_0"} : <>
    %79 = constant %78 {handshake.bb = 3 : ui32, handshake.name = "constant_cs3_0", value = -1 : i2} : <>, <i2>
    %80 = andi %74, %79 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i2>
    %81 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs4_0"} : <>
    %82 = constant %81 {handshake.bb = 3 : ui32, handshake.name = "constant_cs4_0", value = -1 : i2} : <>, <i2>
    %83 = cmpi eq, %80, %82 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i2>
    %84:3 = fork [3] %83 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i1>
    %85 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_6"} : <>
    %86 = constant %85 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_6", value = 1 : i32} : <>, <i32>
    %87 = shrsi %73#2, %86 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %88:3 = fork [3] %87 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %89 = trunci %88#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i2>
    %90 = addi %52#6, %58 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %91 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs5_0"} : <>
    %92 = constant %91 {handshake.bb = 3 : ui32, handshake.name = "constant_cs5_0", value = -1 : i2} : <>, <i2>
    %93 = andi %89, %92 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i2>
    %94 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs6_0"} : <>
    %95 = constant %94 {handshake.bb = 3 : ui32, handshake.name = "constant_cs6_0", value = -1 : i2} : <>, <i2>
    %96 = buffer %93, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i2>
    %97 = cmpi eq, %96, %95 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i2>
    %98 = select %84#0[%88#2, %73#1] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %99 = select %84#1[%90, %77] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %100 = andi %84#2, %97 {handshake.bb = 3 : ui32, handshake.name = "andi10"} : <i1>
    %101 = buffer %100, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i1>
    %102:3 = fork [3] %101 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %103 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_5"} : <>
    %104 = constant %103 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_5", value = 1 : i32} : <>, <i32>
    %105 = buffer %88#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i32>
    %106 = shrsi %105, %104 {handshake.bb = 3 : ui32, handshake.name = "shrsi2"} : <i32>
    %107:3 = fork [3] %106 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %108 = trunci %107#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %109 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs1_0"} : <>
    %110 = constant %109 {handshake.bb = 3 : ui32, handshake.name = "constant_cs1_0", value = 3 : i32} : <>, <i32>
    %111 = addi %52#5, %110 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %112 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs7_0"} : <>
    %113 = constant %112 {handshake.bb = 3 : ui32, handshake.name = "constant_cs7_0", value = -1 : i2} : <>, <i2>
    %114 = andi %108, %113 {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i2>
    %115 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs8_0"} : <>
    %116 = constant %115 {handshake.bb = 3 : ui32, handshake.name = "constant_cs8_0", value = -1 : i2} : <>, <i2>
    %117 = cmpi eq, %114, %116 {handshake.bb = 3 : ui32, handshake.name = "cmpi5"} : <i2>
    %118 = select %102#2[%107#2, %98] {handshake.bb = 3 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %119 = select %102#1[%111, %99] {handshake.bb = 3 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %120 = andi %102#0, %117 {handshake.bb = 3 : ui32, handshake.name = "andi11"} : <i1>
    %121:3 = fork [3] %120 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i1>
    %122 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_4"} : <>
    %123 = constant %122 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_4", value = 1 : i32} : <>, <i32>
    %124 = shrsi %107#1, %123 {handshake.bb = 3 : ui32, handshake.name = "shrsi3"} : <i32>
    %125:3 = fork [3] %124 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %126 = buffer %125#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i32>
    %127 = trunci %126 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i32> to <i2>
    %128 = addi %52#4, %60 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %129 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs9_0"} : <>
    %130 = constant %129 {handshake.bb = 3 : ui32, handshake.name = "constant_cs9_0", value = -1 : i2} : <>, <i2>
    %131 = andi %127, %130 {handshake.bb = 3 : ui32, handshake.name = "andi5"} : <i2>
    %132 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs10_0"} : <>
    %133 = constant %132 {handshake.bb = 3 : ui32, handshake.name = "constant_cs10_0", value = -1 : i2} : <>, <i2>
    %134 = buffer %131, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <i2>
    %135 = cmpi eq, %134, %133 {handshake.bb = 3 : ui32, handshake.name = "cmpi6"} : <i2>
    %136 = select %121#2[%125#2, %118] {handshake.bb = 3 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %137 = select %121#1[%128, %119] {handshake.bb = 3 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %138 = buffer %121#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i1>
    %139 = andi %138, %135 {handshake.bb = 3 : ui32, handshake.name = "andi12"} : <i1>
    %140:3 = fork [3] %139 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %141 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_3"} : <>
    %142 = constant %141 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_3", value = 1 : i32} : <>, <i32>
    %143 = shrsi %125#1, %142 {handshake.bb = 3 : ui32, handshake.name = "shrsi4"} : <i32>
    %144:3 = fork [3] %143 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %145 = trunci %144#0 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i32> to <i2>
    %146 = addi %52#3, %62 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %147 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs11_0"} : <>
    %148 = constant %147 {handshake.bb = 3 : ui32, handshake.name = "constant_cs11_0", value = -1 : i2} : <>, <i2>
    %149 = andi %145, %148 {handshake.bb = 3 : ui32, handshake.name = "andi6"} : <i2>
    %150 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs12_0"} : <>
    %151 = constant %150 {handshake.bb = 3 : ui32, handshake.name = "constant_cs12_0", value = -1 : i2} : <>, <i2>
    %152 = cmpi eq, %149, %151 {handshake.bb = 3 : ui32, handshake.name = "cmpi7"} : <i2>
    %153 = select %140#2[%144#2, %136] {handshake.bb = 3 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %154 = select %140#1[%146, %137] {handshake.bb = 3 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %155 = buffer %152, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <i1>
    %156 = andi %140#0, %155 {handshake.bb = 3 : ui32, handshake.name = "andi13"} : <i1>
    %157:3 = fork [3] %156 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i1>
    %158 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_2"} : <>
    %159 = constant %158 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_2", value = 1 : i32} : <>, <i32>
    %160 = shrsi %144#1, %159 {handshake.bb = 3 : ui32, handshake.name = "shrsi5"} : <i32>
    %161 = buffer %160, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer45"} : <i32>
    %162 = buffer %161, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer46"} : <i32>
    %163:3 = fork [3] %162 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %164 = trunci %163#0 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i32> to <i2>
    %165 = addi %52#2, %64 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %166 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs13_0"} : <>
    %167 = constant %166 {handshake.bb = 3 : ui32, handshake.name = "constant_cs13_0", value = -1 : i2} : <>, <i2>
    %168 = andi %164, %167 {handshake.bb = 3 : ui32, handshake.name = "andi7"} : <i2>
    %169 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs14_0"} : <>
    %170 = constant %169 {handshake.bb = 3 : ui32, handshake.name = "constant_cs14_0", value = -1 : i2} : <>, <i2>
    %171 = buffer %168, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer47"} : <i2>
    %172 = cmpi eq, %171, %170 {handshake.bb = 3 : ui32, handshake.name = "cmpi8"} : <i2>
    %173 = select %157#2[%163#2, %153] {handshake.bb = 3 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %174 = select %157#1[%165, %154] {handshake.bb = 3 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %175 = buffer %157#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <i1>
    %176 = andi %175, %172 {handshake.bb = 3 : ui32, handshake.name = "andi14"} : <i1>
    %177:3 = fork [3] %176 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i1>
    %178 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_1"} : <>
    %179 = constant %178 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_1", value = 1 : i32} : <>, <i32>
    %180 = shrsi %163#1, %179 {handshake.bb = 3 : ui32, handshake.name = "shrsi6"} : <i32>
    %181:3 = fork [3] %180 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %182 = trunci %181#0 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i32> to <i2>
    %183 = addi %52#1, %66 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %184 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs15_0"} : <>
    %185 = constant %184 {handshake.bb = 3 : ui32, handshake.name = "constant_cs15_0", value = -1 : i2} : <>, <i2>
    %186 = andi %182, %185 {handshake.bb = 3 : ui32, handshake.name = "andi8"} : <i2>
    %187 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs16_0"} : <>
    %188 = constant %187 {handshake.bb = 3 : ui32, handshake.name = "constant_cs16_0", value = -1 : i2} : <>, <i2>
    %189 = cmpi eq, %186, %188 {handshake.bb = 3 : ui32, handshake.name = "cmpi9"} : <i2>
    %190 = buffer %173, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer48"} : <i32>
    %191 = buffer %190, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer49"} : <i32>
    %192 = buffer %181#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer51"} : <i32>
    %193 = select %177#2[%192, %191] {handshake.bb = 3 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %194 = buffer %174, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer50"} : <i32>
    %195 = select %177#1[%183, %194] {handshake.bb = 3 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %196 = buffer %189, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer52"} : <i1>
    %197 = andi %177#0, %196 {handshake.bb = 3 : ui32, handshake.name = "andi15"} : <i1>
    %198 = buffer %197, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer55"} : <i1>
    %199:3 = fork [3] %198 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i1>
    %200 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_0"} : <>
    %201 = constant %200 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_0", value = 1 : i32} : <>, <i32>
    %202 = shrsi %181#1, %201 {handshake.bb = 3 : ui32, handshake.name = "shrsi7"} : <i32>
    %203:2 = fork [2] %202 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %204 = trunci %203#0 {handshake.bb = 3 : ui32, handshake.name = "trunci9"} : <i32> to <i2>
    %205 = addi %52#0, %68 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %206 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs17_0"} : <>
    %207 = constant %206 {handshake.bb = 3 : ui32, handshake.name = "constant_cs17_0", value = -1 : i2} : <>, <i2>
    %208 = andi %204, %207 {handshake.bb = 3 : ui32, handshake.name = "andi9"} : <i2>
    %209 = constant %56 {handshake.bb = 3 : ui32, handshake.name = "constant36", value = -1 : i2} : <>, <i2>
    %210 = cmpi eq, %208, %209 {handshake.bb = 3 : ui32, handshake.name = "cmpi10"} : <i2>
    %211 = buffer %193, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer53"} : <i32>
    %212 = buffer %199#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer56"} : <i1>
    %213 = buffer %203#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer57"} : <i32>
    %214 = select %212[%213, %211] {handshake.bb = 3 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %215 = buffer %195, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer54"} : <i32>
    %216 = select %199#1[%205, %215] {handshake.bb = 3 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %217 = buffer %210, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer58"} : <i1>
    %218 = buffer %217, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer59"} : <i1>
    %219 = andi %199#0, %218 {handshake.bb = 3 : ui32, handshake.name = "andi16"} : <i1>
    %220 = buffer %219, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer60"} : <i1>
    %221:3 = fork [3] %220 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %221#2, %214 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_20, %falseResult_21 = cond_br %221#1, %216 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %222 = buffer %result_16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <>
    %223 = buffer %222, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <>
    %trueResult_22, %falseResult_23 = cond_br %221#0, %223 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %224 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer24"} : <i32>
    %225 = mux %228#0 [%224, %falseResult_21] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %226 = mux %228#1 [%falseResult_11, %falseResult_19] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %227 = buffer %falseResult_15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer25"} : <>
    %result_24, %index_25 = control_merge [%227, %falseResult_23]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %228:2 = fork [2] %index_25 {handshake.bb = 4 : ui32, handshake.name = "fork29"} : <i1>
    %229 = source {handshake.bb = 4 : ui32, handshake.name = "source12"} : <>
    %230 = constant %229 {handshake.bb = 4 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %231 = addi %226, %230 {handshake.bb = 4 : ui32, handshake.name = "addi8"} : <i32>
    %232 = buffer %231, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer27"} : <i32>
    %233 = buffer %result_24, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer26"} : <>
    %234 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %235 = constant %234 {handshake.bb = 5 : ui32, handshake.name = "constant21", value = 1 : i32} : <>, <i32>
    %236 = shrsi %trueResult_4, %235 {handshake.bb = 5 : ui32, handshake.name = "shrsi8"} : <i32>
    %237 = mux %241#0 [%225, %trueResult_6] {handshake.bb = 6 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %238 = buffer %236, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer9"} : <i32>
    %239 = mux %241#1 [%232, %238] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %240:2 = fork [2] %239 {handshake.bb = 6 : ui32, handshake.name = "fork30"} : <i32>
    %result_26, %index_27 = control_merge [%233, %trueResult_8]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %241:2 = fork [2] %index_27 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i1>
    %242 = source {handshake.bb = 6 : ui32, handshake.name = "source_cs18_1"} : <>
    %243 = constant %242 {handshake.bb = 6 : ui32, handshake.name = "constant_cs18_1", value = 1 : i32} : <>, <i32>
    %244 = addi %237, %243 {handshake.bb = 6 : ui32, handshake.name = "addi9"} : <i32>
    %245 = source {handshake.bb = 6 : ui32, handshake.name = "source_cs18_0"} : <>
    %246 = constant %245 {handshake.bb = 6 : ui32, handshake.name = "constant_cs18_0", value = 1 : i32} : <>, <i32>
    %247 = cmpi sgt, %240#1, %246 {handshake.bb = 6 : ui32, handshake.name = "cmpi11"} : <i32>
    %248 = buffer %247, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer14"} : <i1>
    %249:3 = fork [3] %248 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i1>
    %250 = buffer %240#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer10"} : <i32>
    %251 = buffer %249#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer17"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %251, %250 {handshake.bb = 6 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink3"} : <i32>
    %252 = buffer %244, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer12"} : <i32>
    %253 = buffer %252, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer13"} : <i32>
    %254 = buffer %249#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer16"} : <i1>
    %trueResult_30, %falseResult_31 = cond_br %254, %253 {handshake.bb = 6 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %255 = buffer %result_26, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer11"} : <>
    %256 = buffer %249#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer15"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %256, %255 {handshake.bb = 6 : ui32, handshake.name = "cond_br19"} : <i1>, <>
    %257 = mux %index_35 [%7, %falseResult_31] {handshake.bb = 7 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_34, %index_35 = control_merge [%falseResult_3, %falseResult_33]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>] to <>, <i1>
    sink %result_34 {handshake.name = "sink4"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %257, %0#1 : <i32>, <>
  }
}

