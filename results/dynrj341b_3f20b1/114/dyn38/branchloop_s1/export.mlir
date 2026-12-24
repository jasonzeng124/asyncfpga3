module {
  handshake.func @branchloop(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 5.000000e-01 : f64, "1" = 0.33333332999999998 : f64, "2" = 0.16666666999999999 : f64, "3" = 5.000000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [5 : ui32, 6 : ui32, 1 : ui32], "1" = [2 : ui32, 4 : ui32, 6 : ui32, 1 : ui32], "2" = [2 : ui32, 3 : ui32, 4 : ui32, 6 : ui32, 1 : ui32], "3" = [3 : ui32]}>, resNames = ["out0", "end"]} {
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
    %9 = mux %16#0 [%trueResult, %trueResult_28] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %11:2 = fork [2] %10 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %12 = trunci %11#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %13 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %14 = buffer %16#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i1>
    %15 = mux %14 [%8, %trueResult_30] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%trueResult_2, %trueResult_32]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %16:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %19 = andi %12, %13 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %20 = constant %17 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %21 = cmpi eq, %19, %20 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %22 = buffer %21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i1>
    %23:3 = fork [3] %22 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %24 = buffer %11#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %23#0, %24 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %25 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %23#1, %25 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %26 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <>
    %trueResult_8, %falseResult_9 = cond_br %23#2, %26 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %27:2 = fork [2] %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %28 = trunci %27#0 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i32> to <i2>
    %29 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %30 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs0_0"} : <>
    %31 = constant %30 {handshake.bb = 2 : ui32, handshake.name = "constant_cs0_0", value = -1 : i2} : <>, <i2>
    %32 = andi %28, %31 {handshake.bb = 2 : ui32, handshake.name = "andi1"} : <i2>
    %33 = constant %29 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = -1 : i2} : <>, <i2>
    %34 = cmpi eq, %32, %33 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i2>
    %35:3 = fork [3] %34 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %trueResult_10, %falseResult_11 = cond_br %35#0, %27#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %36 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %37 = buffer %35#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i1>
    %trueResult_12, %falseResult_13 = cond_br %37, %36 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_14, %falseResult_15 = cond_br %35#2, %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %38 = mux %44#0 [%trueResult_10, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %39 = buffer %44#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i1>
    %40 = mux %39 [%trueResult_12, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %42 = buffer %41, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %43:4 = fork [4] %42 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i32>
    %result_16, %index_17 = control_merge [%trueResult_14, %trueResult_22]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %44:2 = fork [2] %index_17 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i1>
    %45 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %46 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %47 = constant %46 {handshake.bb = 3 : ui32, handshake.name = "constant10", value = 2 : i32} : <>, <i32>
    %48 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %49 = constant %48 {handshake.bb = 3 : ui32, handshake.name = "constant11", value = 4 : i32} : <>, <i32>
    %50 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_4"} : <>
    %51 = constant %50 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_4", value = 1 : i32} : <>, <i32>
    %52 = buffer %38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %54 = shrsi %53, %51 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %55:3 = fork [3] %54 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %56 = trunci %55#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %57 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_3"} : <>
    %58 = constant %57 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_3", value = 1 : i32} : <>, <i32>
    %59 = addi %43#3, %58 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i32>
    %60 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs3_0"} : <>
    %61 = constant %60 {handshake.bb = 3 : ui32, handshake.name = "constant_cs3_0", value = -1 : i2} : <>, <i2>
    %62 = andi %56, %61 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i2>
    %63 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs4_0"} : <>
    %64 = constant %63 {handshake.bb = 3 : ui32, handshake.name = "constant_cs4_0", value = -1 : i2} : <>, <i2>
    %65 = cmpi eq, %62, %64 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i2>
    %66:3 = fork [3] %65 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i1>
    %67 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_2"} : <>
    %68 = constant %67 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_2", value = 1 : i32} : <>, <i32>
    %69 = shrsi %55#2, %68 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %70:3 = fork [3] %69 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %71 = trunci %70#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i2>
    %72 = addi %43#2, %47 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %73 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs5_0"} : <>
    %74 = constant %73 {handshake.bb = 3 : ui32, handshake.name = "constant_cs5_0", value = -1 : i2} : <>, <i2>
    %75 = andi %71, %74 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i2>
    %76 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs6_0"} : <>
    %77 = constant %76 {handshake.bb = 3 : ui32, handshake.name = "constant_cs6_0", value = -1 : i2} : <>, <i2>
    %78 = cmpi eq, %75, %77 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i2>
    %79 = buffer %55#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %80 = select %66#0[%70#2, %79] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %81 = select %66#1[%72, %59] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %82 = andi %66#2, %78 {handshake.bb = 3 : ui32, handshake.name = "andi6"} : <i1>
    %83:3 = fork [3] %82 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %84 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_1"} : <>
    %85 = constant %84 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_1", value = 1 : i32} : <>, <i32>
    %86 = shrsi %70#1, %85 {handshake.bb = 3 : ui32, handshake.name = "shrsi2"} : <i32>
    %87:3 = fork [3] %86 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %88 = trunci %87#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %89 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs1_0"} : <>
    %90 = constant %89 {handshake.bb = 3 : ui32, handshake.name = "constant_cs1_0", value = 3 : i32} : <>, <i32>
    %91 = addi %43#1, %90 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %92 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs7_0"} : <>
    %93 = constant %92 {handshake.bb = 3 : ui32, handshake.name = "constant_cs7_0", value = -1 : i2} : <>, <i2>
    %94 = andi %88, %93 {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i2>
    %95 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs8_0"} : <>
    %96 = constant %95 {handshake.bb = 3 : ui32, handshake.name = "constant_cs8_0", value = -1 : i2} : <>, <i2>
    %97 = buffer %94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i2>
    %98 = cmpi eq, %97, %96 {handshake.bb = 3 : ui32, handshake.name = "cmpi5"} : <i2>
    %99 = select %83#2[%87#2, %80] {handshake.bb = 3 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %100 = select %83#1[%91, %81] {handshake.bb = 3 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %101 = buffer %83#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i1>
    %102 = andi %101, %98 {handshake.bb = 3 : ui32, handshake.name = "andi7"} : <i1>
    %103:3 = fork [3] %102 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i1>
    %104 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_0"} : <>
    %105 = constant %104 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_0", value = 1 : i32} : <>, <i32>
    %106 = shrsi %87#1, %105 {handshake.bb = 3 : ui32, handshake.name = "shrsi3"} : <i32>
    %107:2 = fork [2] %106 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %108 = trunci %107#0 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i32> to <i2>
    %109 = addi %43#0, %49 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %110 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs9_0"} : <>
    %111 = constant %110 {handshake.bb = 3 : ui32, handshake.name = "constant_cs9_0", value = -1 : i2} : <>, <i2>
    %112 = andi %108, %111 {handshake.bb = 3 : ui32, handshake.name = "andi5"} : <i2>
    %113 = constant %45 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = -1 : i2} : <>, <i2>
    %114 = buffer %112, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i2>
    %115 = cmpi eq, %114, %113 {handshake.bb = 3 : ui32, handshake.name = "cmpi6"} : <i2>
    %116 = buffer %99, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %117 = select %103#2[%107#1, %116] {handshake.bb = 3 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %118 = buffer %100, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %119 = select %103#1[%109, %118] {handshake.bb = 3 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %120 = andi %103#0, %115 {handshake.bb = 3 : ui32, handshake.name = "andi8"} : <i1>
    %121:3 = fork [3] %120 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %121#2, %117 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_20, %falseResult_21 = cond_br %121#1, %119 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %122 = buffer %result_16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <>
    %trueResult_22, %falseResult_23 = cond_br %121#0, %122 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %123 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer23"} : <i32>
    %124 = mux %130#0 [%falseResult_13, %123] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %125 = buffer %falseResult_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer8"} : <i32>
    %126 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer22"} : <i32>
    %127 = mux %130#1 [%125, %126] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %128 = buffer %falseResult_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer9"} : <>
    %129 = buffer %falseResult_23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer24"} : <>
    %result_24, %index_25 = control_merge [%128, %129]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %130:2 = fork [2] %index_25 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i1>
    %131 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %132 = constant %131 {handshake.bb = 4 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %133 = buffer %127, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer26"} : <i32>
    %134 = addi %133, %132 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i32>
    %135 = buffer %124, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer25"} : <i32>
    %136 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %137 = constant %136 {handshake.bb = 5 : ui32, handshake.name = "constant13", value = 1 : i32} : <>, <i32>
    %138 = shrsi %trueResult_4, %137 {handshake.bb = 5 : ui32, handshake.name = "shrsi4"} : <i32>
    %139 = buffer %trueResult_6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer27"} : <i32>
    %140 = buffer %145#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer34"} : <i1>
    %141 = mux %140 [%135, %139] {handshake.bb = 6 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %142 = mux %145#1 [%134, %138] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %143 = buffer %142, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer30"} : <i32>
    %144:2 = fork [2] %143 {handshake.bb = 6 : ui32, handshake.name = "fork22"} : <i32>
    %result_26, %index_27 = control_merge [%result_24, %trueResult_8]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %145:2 = fork [2] %index_27 {handshake.bb = 6 : ui32, handshake.name = "fork23"} : <i1>
    %146 = source {handshake.bb = 6 : ui32, handshake.name = "source_cs10_1"} : <>
    %147 = constant %146 {handshake.bb = 6 : ui32, handshake.name = "constant_cs10_1", value = 1 : i32} : <>, <i32>
    %148 = buffer %141, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer28"} : <i32>
    %149 = buffer %148, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer29"} : <i32>
    %150 = addi %149, %147 {handshake.bb = 6 : ui32, handshake.name = "addi5"} : <i32>
    %151 = source {handshake.bb = 6 : ui32, handshake.name = "source_cs10_0"} : <>
    %152 = constant %151 {handshake.bb = 6 : ui32, handshake.name = "constant_cs10_0", value = 1 : i32} : <>, <i32>
    %153 = buffer %144#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer32"} : <i32>
    %154 = cmpi sgt, %153, %152 {handshake.bb = 6 : ui32, handshake.name = "cmpi7"} : <i32>
    %155:3 = fork [3] %154 {handshake.bb = 6 : ui32, handshake.name = "fork25"} : <i1>
    %156 = buffer %144#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer31"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %155#2, %156 {handshake.bb = 6 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink3"} : <i32>
    %157 = buffer %155#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer35"} : <i1>
    %trueResult_30, %falseResult_31 = cond_br %157, %150 {handshake.bb = 6 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %158 = buffer %result_26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer33"} : <>
    %trueResult_32, %falseResult_33 = cond_br %155#0, %158 {handshake.bb = 6 : ui32, handshake.name = "cond_br19"} : <i1>, <>
    %159 = mux %index_35 [%7, %falseResult_31] {handshake.bb = 7 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_34, %index_35 = control_merge [%falseResult_3, %falseResult_33]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>] to <>, <i1>
    sink %result_34 {handshake.name = "sink4"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %159, %0#1 : <i32>, <>
  }
}

