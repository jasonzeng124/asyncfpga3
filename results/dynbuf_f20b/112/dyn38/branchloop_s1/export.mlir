module {
  handshake.func @branchloop(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.000000e+00 : f64, "1" = 1.000000e+00 : f64, "2" = 1.000000e+00 : f64, "3" = 1.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [5 : ui32, 6 : ui32, 1 : ui32], "1" = [2 : ui32, 4 : ui32, 6 : ui32, 1 : ui32], "2" = [2 : ui32, 3 : ui32, 4 : ui32, 6 : ui32, 1 : ui32], "3" = [3 : ui32]}>, resNames = ["out0", "end"]} {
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
    %9 = buffer %trueResult_28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i32>
    %10 = mux %18#0 [%trueResult, %9] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %12:2 = fork [2] %11 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %13 = trunci %12#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %14 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %15 = buffer %trueResult_30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i32>
    %16 = mux %18#1 [%8, %15] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %17 = buffer %trueResult_32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <>
    %result, %index = control_merge [%trueResult_2, %17]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %18:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %21 = andi %13, %14 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %22 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %23 = cmpi eq, %21, %22 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %24:3 = fork [3] %23 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %24#0, %12#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %25 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %24#1, %25 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %24#2, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %26:2 = fork [2] %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %27 = trunci %26#0 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i32> to <i2>
    %28 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %29 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs0_0"} : <>
    %30 = constant %29 {handshake.bb = 2 : ui32, handshake.name = "constant_cs0_0", value = -1 : i2} : <>, <i2>
    %31 = andi %27, %30 {handshake.bb = 2 : ui32, handshake.name = "andi1"} : <i2>
    %32 = constant %28 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = -1 : i2} : <>, <i2>
    %33 = cmpi eq, %31, %32 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i2>
    %34:3 = fork [3] %33 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %trueResult_10, %falseResult_11 = cond_br %34#0, %26#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %34#1, %falseResult_7 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_14, %falseResult_15 = cond_br %34#2, %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %35 = buffer %trueResult_18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i32>
    %36 = mux %42#0 [%trueResult_10, %35] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %37 = buffer %trueResult_20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %38 = mux %42#1 [%trueResult_12, %37] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i32>
    %40:4 = fork [4] %39 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i32>
    %41 = buffer %trueResult_22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <>
    %result_16, %index_17 = control_merge [%trueResult_14, %41]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %42:2 = fork [2] %index_17 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i1>
    %43 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %44 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %45 = constant %44 {handshake.bb = 3 : ui32, handshake.name = "constant10", value = 2 : i32} : <>, <i32>
    %46 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %47 = constant %46 {handshake.bb = 3 : ui32, handshake.name = "constant11", value = 4 : i32} : <>, <i32>
    %48 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_4"} : <>
    %49 = constant %48 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_4", value = 1 : i32} : <>, <i32>
    %50 = buffer %36, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i32>
    %51 = shrsi %50, %49 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %52:3 = fork [3] %51 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %53 = trunci %52#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %54 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_3"} : <>
    %55 = constant %54 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_3", value = 1 : i32} : <>, <i32>
    %56 = addi %40#3, %55 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i32>
    %57 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs3_0"} : <>
    %58 = constant %57 {handshake.bb = 3 : ui32, handshake.name = "constant_cs3_0", value = -1 : i2} : <>, <i2>
    %59 = andi %53, %58 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i2>
    %60 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs4_0"} : <>
    %61 = constant %60 {handshake.bb = 3 : ui32, handshake.name = "constant_cs4_0", value = -1 : i2} : <>, <i2>
    %62 = cmpi eq, %59, %61 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i2>
    %63:3 = fork [3] %62 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i1>
    %64 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_2"} : <>
    %65 = constant %64 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_2", value = 1 : i32} : <>, <i32>
    %66 = shrsi %52#2, %65 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %67:3 = fork [3] %66 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %68 = trunci %67#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i2>
    %69 = addi %40#2, %45 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %70 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs5_0"} : <>
    %71 = constant %70 {handshake.bb = 3 : ui32, handshake.name = "constant_cs5_0", value = -1 : i2} : <>, <i2>
    %72 = andi %68, %71 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i2>
    %73 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs6_0"} : <>
    %74 = constant %73 {handshake.bb = 3 : ui32, handshake.name = "constant_cs6_0", value = -1 : i2} : <>, <i2>
    %75 = cmpi eq, %72, %74 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i2>
    %76 = select %63#0[%67#2, %52#1] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %77 = select %63#1[%69, %56] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %78 = andi %63#2, %75 {handshake.bb = 3 : ui32, handshake.name = "andi6"} : <i1>
    %79:3 = fork [3] %78 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %80 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_1"} : <>
    %81 = constant %80 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_1", value = 1 : i32} : <>, <i32>
    %82 = shrsi %67#1, %81 {handshake.bb = 3 : ui32, handshake.name = "shrsi2"} : <i32>
    %83:3 = fork [3] %82 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %84 = trunci %83#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %85 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs1_0"} : <>
    %86 = constant %85 {handshake.bb = 3 : ui32, handshake.name = "constant_cs1_0", value = 3 : i32} : <>, <i32>
    %87 = addi %40#1, %86 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %88 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs7_0"} : <>
    %89 = constant %88 {handshake.bb = 3 : ui32, handshake.name = "constant_cs7_0", value = -1 : i2} : <>, <i2>
    %90 = andi %84, %89 {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i2>
    %91 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs8_0"} : <>
    %92 = constant %91 {handshake.bb = 3 : ui32, handshake.name = "constant_cs8_0", value = -1 : i2} : <>, <i2>
    %93 = cmpi eq, %90, %92 {handshake.bb = 3 : ui32, handshake.name = "cmpi5"} : <i2>
    %94 = select %79#2[%83#2, %76] {handshake.bb = 3 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %95 = select %79#1[%87, %77] {handshake.bb = 3 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %96 = andi %79#0, %93 {handshake.bb = 3 : ui32, handshake.name = "andi7"} : <i1>
    %97:3 = fork [3] %96 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i1>
    %98 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_0"} : <>
    %99 = constant %98 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_0", value = 1 : i32} : <>, <i32>
    %100 = shrsi %83#1, %99 {handshake.bb = 3 : ui32, handshake.name = "shrsi3"} : <i32>
    %101:2 = fork [2] %100 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %102 = trunci %101#0 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i32> to <i2>
    %103 = addi %40#0, %47 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %104 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs9_0"} : <>
    %105 = constant %104 {handshake.bb = 3 : ui32, handshake.name = "constant_cs9_0", value = -1 : i2} : <>, <i2>
    %106 = andi %102, %105 {handshake.bb = 3 : ui32, handshake.name = "andi5"} : <i2>
    %107 = constant %43 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = -1 : i2} : <>, <i2>
    %108 = cmpi eq, %106, %107 {handshake.bb = 3 : ui32, handshake.name = "cmpi6"} : <i2>
    %109 = select %97#2[%101#1, %94] {handshake.bb = 3 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %110 = select %97#1[%103, %95] {handshake.bb = 3 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %111 = andi %97#0, %108 {handshake.bb = 3 : ui32, handshake.name = "andi8"} : <i1>
    %112:3 = fork [3] %111 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %112#2, %109 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_20, %falseResult_21 = cond_br %112#1, %110 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %trueResult_22, %falseResult_23 = cond_br %112#0, %result_16 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %113 = mux %115#0 [%falseResult_13, %falseResult_21] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %114 = mux %115#1 [%falseResult_11, %falseResult_19] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result_24, %index_25 = control_merge [%falseResult_15, %falseResult_23]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %115:2 = fork [2] %index_25 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i1>
    %116 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %117 = constant %116 {handshake.bb = 4 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %118 = buffer %114, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer8"} : <i32>
    %119 = addi %118, %117 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i32>
    %120 = buffer %113, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer7"} : <i32>
    %121 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %122 = constant %121 {handshake.bb = 5 : ui32, handshake.name = "constant13", value = 1 : i32} : <>, <i32>
    %123 = shrsi %trueResult_4, %122 {handshake.bb = 5 : ui32, handshake.name = "shrsi4"} : <i32>
    %124 = mux %128#0 [%120, %trueResult_6] {handshake.bb = 6 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %125 = mux %128#1 [%119, %123] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %126 = buffer %125, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer10"} : <i32>
    %127:2 = fork [2] %126 {handshake.bb = 6 : ui32, handshake.name = "fork22"} : <i32>
    %result_26, %index_27 = control_merge [%result_24, %trueResult_8]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %128:2 = fork [2] %index_27 {handshake.bb = 6 : ui32, handshake.name = "fork23"} : <i1>
    %129 = source {handshake.bb = 6 : ui32, handshake.name = "source_cs10_1"} : <>
    %130 = constant %129 {handshake.bb = 6 : ui32, handshake.name = "constant_cs10_1", value = 1 : i32} : <>, <i32>
    %131 = buffer %124, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer9"} : <i32>
    %132 = addi %131, %130 {handshake.bb = 6 : ui32, handshake.name = "addi5"} : <i32>
    %133 = source {handshake.bb = 6 : ui32, handshake.name = "source_cs10_0"} : <>
    %134 = constant %133 {handshake.bb = 6 : ui32, handshake.name = "constant_cs10_0", value = 1 : i32} : <>, <i32>
    %135 = cmpi sgt, %127#1, %134 {handshake.bb = 6 : ui32, handshake.name = "cmpi7"} : <i32>
    %136:3 = fork [3] %135 {handshake.bb = 6 : ui32, handshake.name = "fork25"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %136#2, %127#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink3"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %136#1, %132 {handshake.bb = 6 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %trueResult_32, %falseResult_33 = cond_br %136#0, %result_26 {handshake.bb = 6 : ui32, handshake.name = "cond_br19"} : <i1>, <>
    %137 = mux %index_35 [%7, %falseResult_31] {handshake.bb = 7 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_34, %index_35 = control_merge [%falseResult_3, %falseResult_33]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>] to <>, <i1>
    sink %result_34 {handshake.name = "sink4"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %137, %0#1 : <i32>, <>
  }
}

