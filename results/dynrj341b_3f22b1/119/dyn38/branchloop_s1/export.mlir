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
    %9 = mux %16#0 [%trueResult, %trueResult_28] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %10:2 = fork [2] %9 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %11 = trunci %10#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %12 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %13 = mux %16#1 [%8, %trueResult_30] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %14 = buffer %trueResult_32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <>
    %result, %index = control_merge [%trueResult_2, %15]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %16:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %19 = andi %11, %12 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %20 = constant %17 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %21 = cmpi eq, %19, %20 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %22:3 = fork [3] %21 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %22#0, %10#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %23 = buffer %22#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %23, %13 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %22#2, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %24 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %25:2 = fork [2] %24 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %26 = trunci %25#0 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i32> to <i2>
    %27 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %28 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs0_0"} : <>
    %29 = constant %28 {handshake.bb = 2 : ui32, handshake.name = "constant_cs0_0", value = -1 : i2} : <>, <i2>
    %30 = andi %26, %29 {handshake.bb = 2 : ui32, handshake.name = "andi1"} : <i2>
    %31 = constant %27 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = -1 : i2} : <>, <i2>
    %32 = cmpi eq, %30, %31 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i2>
    %33:3 = fork [3] %32 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %trueResult_10, %falseResult_11 = cond_br %33#0, %25#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %33#1, %falseResult_7 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_14, %falseResult_15 = cond_br %33#2, %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %34 = buffer %trueResult_18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %35 = mux %41#0 [%trueResult_10, %34] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %36 = buffer %trueResult_20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %37 = mux %41#1 [%trueResult_12, %36] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %39:4 = fork [4] %38 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i32>
    %40 = buffer %trueResult_22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <>
    %result_16, %index_17 = control_merge [%trueResult_14, %40]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %41:2 = fork [2] %index_17 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i1>
    %42 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %43 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %44 = constant %43 {handshake.bb = 3 : ui32, handshake.name = "constant10", value = 2 : i32} : <>, <i32>
    %45 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %46 = constant %45 {handshake.bb = 3 : ui32, handshake.name = "constant11", value = 4 : i32} : <>, <i32>
    %47 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_4"} : <>
    %48 = constant %47 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_4", value = 1 : i32} : <>, <i32>
    %49 = shrsi %35, %48 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %51:3 = fork [3] %50 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %52 = trunci %51#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %53 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_3"} : <>
    %54 = constant %53 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_3", value = 1 : i32} : <>, <i32>
    %55 = addi %39#3, %54 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i32>
    %56 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs3_0"} : <>
    %57 = constant %56 {handshake.bb = 3 : ui32, handshake.name = "constant_cs3_0", value = -1 : i2} : <>, <i2>
    %58 = andi %52, %57 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i2>
    %59 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs4_0"} : <>
    %60 = constant %59 {handshake.bb = 3 : ui32, handshake.name = "constant_cs4_0", value = -1 : i2} : <>, <i2>
    %61 = cmpi eq, %58, %60 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i2>
    %62:3 = fork [3] %61 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i1>
    %63 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_2"} : <>
    %64 = constant %63 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_2", value = 1 : i32} : <>, <i32>
    %65 = shrsi %51#2, %64 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %66:3 = fork [3] %65 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %67 = trunci %66#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i2>
    %68 = addi %39#2, %44 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %69 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs5_0"} : <>
    %70 = constant %69 {handshake.bb = 3 : ui32, handshake.name = "constant_cs5_0", value = -1 : i2} : <>, <i2>
    %71 = buffer %67, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i2>
    %72 = buffer %71, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i2>
    %73 = andi %72, %70 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i2>
    %74 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs6_0"} : <>
    %75 = constant %74 {handshake.bb = 3 : ui32, handshake.name = "constant_cs6_0", value = -1 : i2} : <>, <i2>
    %76 = cmpi eq, %73, %75 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i2>
    %77 = select %62#0[%66#2, %51#1] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %78 = select %62#1[%68, %55] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %79 = andi %62#2, %76 {handshake.bb = 3 : ui32, handshake.name = "andi6"} : <i1>
    %80:3 = fork [3] %79 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %81 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_1"} : <>
    %82 = constant %81 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_1", value = 1 : i32} : <>, <i32>
    %83 = shrsi %66#1, %82 {handshake.bb = 3 : ui32, handshake.name = "shrsi2"} : <i32>
    %84:3 = fork [3] %83 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %85 = trunci %84#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %86 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs1_0"} : <>
    %87 = constant %86 {handshake.bb = 3 : ui32, handshake.name = "constant_cs1_0", value = 3 : i32} : <>, <i32>
    %88 = addi %39#1, %87 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %89 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs7_0"} : <>
    %90 = constant %89 {handshake.bb = 3 : ui32, handshake.name = "constant_cs7_0", value = -1 : i2} : <>, <i2>
    %91 = andi %85, %90 {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i2>
    %92 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs8_0"} : <>
    %93 = constant %92 {handshake.bb = 3 : ui32, handshake.name = "constant_cs8_0", value = -1 : i2} : <>, <i2>
    %94 = cmpi eq, %91, %93 {handshake.bb = 3 : ui32, handshake.name = "cmpi5"} : <i2>
    %95 = select %80#2[%84#2, %77] {handshake.bb = 3 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %96 = select %80#1[%88, %78] {handshake.bb = 3 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %97 = andi %80#0, %94 {handshake.bb = 3 : ui32, handshake.name = "andi7"} : <i1>
    %98:3 = fork [3] %97 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i1>
    %99 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_0"} : <>
    %100 = constant %99 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_0", value = 1 : i32} : <>, <i32>
    %101 = shrsi %84#1, %100 {handshake.bb = 3 : ui32, handshake.name = "shrsi3"} : <i32>
    %102:2 = fork [2] %101 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %103 = trunci %102#0 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i32> to <i2>
    %104 = addi %39#0, %46 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %105 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs9_0"} : <>
    %106 = constant %105 {handshake.bb = 3 : ui32, handshake.name = "constant_cs9_0", value = -1 : i2} : <>, <i2>
    %107 = andi %103, %106 {handshake.bb = 3 : ui32, handshake.name = "andi5"} : <i2>
    %108 = constant %42 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = -1 : i2} : <>, <i2>
    %109 = cmpi eq, %107, %108 {handshake.bb = 3 : ui32, handshake.name = "cmpi6"} : <i2>
    %110 = select %98#2[%102#1, %95] {handshake.bb = 3 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %111 = select %98#1[%104, %96] {handshake.bb = 3 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %112 = buffer %109, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i1>
    %113 = andi %98#0, %112 {handshake.bb = 3 : ui32, handshake.name = "andi8"} : <i1>
    %114:3 = fork [3] %113 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %115 = buffer %110, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %114#2, %115 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_20, %falseResult_21 = cond_br %114#1, %111 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %116 = buffer %result_16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <>
    %trueResult_22, %falseResult_23 = cond_br %114#0, %116 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %117 = mux %119#0 [%falseResult_13, %falseResult_21] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %118 = mux %119#1 [%falseResult_11, %falseResult_19] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result_24, %index_25 = control_merge [%falseResult_15, %falseResult_23]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %119:2 = fork [2] %index_25 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i1>
    %120 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %121 = constant %120 {handshake.bb = 4 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %122 = addi %118, %121 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i32>
    %123 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %124 = constant %123 {handshake.bb = 5 : ui32, handshake.name = "constant13", value = 1 : i32} : <>, <i32>
    %125 = shrsi %trueResult_4, %124 {handshake.bb = 5 : ui32, handshake.name = "shrsi4"} : <i32>
    %126 = mux %130#0 [%117, %trueResult_6] {handshake.bb = 6 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %127 = mux %130#1 [%122, %125] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %128 = buffer %127, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer3"} : <i32>
    %129:2 = fork [2] %128 {handshake.bb = 6 : ui32, handshake.name = "fork22"} : <i32>
    %result_26, %index_27 = control_merge [%result_24, %trueResult_8]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %130:2 = fork [2] %index_27 {handshake.bb = 6 : ui32, handshake.name = "fork23"} : <i1>
    %131 = source {handshake.bb = 6 : ui32, handshake.name = "source_cs10_1"} : <>
    %132 = constant %131 {handshake.bb = 6 : ui32, handshake.name = "constant_cs10_1", value = 1 : i32} : <>, <i32>
    %133 = buffer %126, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer1"} : <i32>
    %134 = buffer %133, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer2"} : <i32>
    %135 = addi %134, %132 {handshake.bb = 6 : ui32, handshake.name = "addi5"} : <i32>
    %136 = source {handshake.bb = 6 : ui32, handshake.name = "source_cs10_0"} : <>
    %137 = constant %136 {handshake.bb = 6 : ui32, handshake.name = "constant_cs10_0", value = 1 : i32} : <>, <i32>
    %138 = cmpi sgt, %129#1, %137 {handshake.bb = 6 : ui32, handshake.name = "cmpi7"} : <i32>
    %139:3 = fork [3] %138 {handshake.bb = 6 : ui32, handshake.name = "fork25"} : <i1>
    %140 = buffer %129#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer4"} : <i32>
    %141 = buffer %139#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer7"} : <i1>
    %142 = buffer %141, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer8"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %142, %140 {handshake.bb = 6 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink3"} : <i32>
    %143 = buffer %139#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer6"} : <i1>
    %trueResult_30, %falseResult_31 = cond_br %143, %135 {handshake.bb = 6 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %144 = buffer %result_26, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer5"} : <>
    %trueResult_32, %falseResult_33 = cond_br %139#0, %144 {handshake.bb = 6 : ui32, handshake.name = "cond_br19"} : <i1>, <>
    %145 = mux %index_35 [%7, %falseResult_31] {handshake.bb = 7 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_34, %index_35 = control_merge [%falseResult_3, %falseResult_33]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>] to <>, <i1>
    sink %result_34 {handshake.name = "sink4"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %145, %0#1 : <i32>, <>
  }
}

