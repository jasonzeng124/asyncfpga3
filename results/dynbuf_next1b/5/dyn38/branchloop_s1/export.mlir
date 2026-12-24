module {
  handshake.func @branchloop(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.000000e+00 : f64, "1" = 5.000000e-01 : f64, "2" = 5.000000e-01 : f64, "3" = 1.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [5 : ui32, 6 : ui32, 1 : ui32], "1" = [2 : ui32, 4 : ui32, 6 : ui32, 1 : ui32], "2" = [2 : ui32, 3 : ui32, 4 : ui32, 6 : ui32, 1 : ui32], "3" = [3 : ui32]}>, resNames = ["out0", "end"]} {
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
    %9 = mux %15#0 [%trueResult, %trueResult_28] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %11:2 = fork [2] %10 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %12 = trunci %11#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %13 = constant %17 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %14 = mux %15#1 [%8, %trueResult_30] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%trueResult_2, %trueResult_32]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %15:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %18 = andi %12, %13 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %19 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %20 = cmpi eq, %18, %19 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %21:3 = fork [3] %20 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %21#0, %11#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %22 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %21#1, %22 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %21#2, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %23:2 = fork [2] %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %24 = trunci %23#0 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i32> to <i2>
    %25 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %26 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs0_0"} : <>
    %27 = constant %26 {handshake.bb = 2 : ui32, handshake.name = "constant_cs0_0", value = -1 : i2} : <>, <i2>
    %28 = andi %24, %27 {handshake.bb = 2 : ui32, handshake.name = "andi1"} : <i2>
    %29 = constant %25 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = -1 : i2} : <>, <i2>
    %30 = cmpi eq, %28, %29 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i2>
    %31:3 = fork [3] %30 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %trueResult_10, %falseResult_11 = cond_br %31#0, %23#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %31#1, %falseResult_7 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_14, %falseResult_15 = cond_br %31#2, %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %32 = mux %37#0 [%trueResult_10, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %33 = mux %37#1 [%trueResult_12, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %34 = buffer %33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %36:4 = fork [4] %35 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i32>
    %result_16, %index_17 = control_merge [%trueResult_14, %trueResult_22]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %37:2 = fork [2] %index_17 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i1>
    %38 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %39 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %40 = constant %39 {handshake.bb = 3 : ui32, handshake.name = "constant10", value = 2 : i32} : <>, <i32>
    %41 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %42 = constant %41 {handshake.bb = 3 : ui32, handshake.name = "constant11", value = 4 : i32} : <>, <i32>
    %43 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_4"} : <>
    %44 = constant %43 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_4", value = 1 : i32} : <>, <i32>
    %45 = buffer %32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %46 = shrsi %45, %44 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %48:3 = fork [3] %47 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %49 = trunci %48#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %50 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_3"} : <>
    %51 = constant %50 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_3", value = 1 : i32} : <>, <i32>
    %52 = addi %36#3, %51 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i32>
    %53 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs3_0"} : <>
    %54 = constant %53 {handshake.bb = 3 : ui32, handshake.name = "constant_cs3_0", value = -1 : i2} : <>, <i2>
    %55 = andi %49, %54 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i2>
    %56 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs4_0"} : <>
    %57 = constant %56 {handshake.bb = 3 : ui32, handshake.name = "constant_cs4_0", value = -1 : i2} : <>, <i2>
    %58 = cmpi eq, %55, %57 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i2>
    %59:3 = fork [3] %58 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i1>
    %60 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_2"} : <>
    %61 = constant %60 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_2", value = 1 : i32} : <>, <i32>
    %62 = shrsi %48#2, %61 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %63:3 = fork [3] %62 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %64 = trunci %63#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i2>
    %65 = addi %36#2, %40 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %66 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs5_0"} : <>
    %67 = constant %66 {handshake.bb = 3 : ui32, handshake.name = "constant_cs5_0", value = -1 : i2} : <>, <i2>
    %68 = andi %64, %67 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i2>
    %69 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs6_0"} : <>
    %70 = constant %69 {handshake.bb = 3 : ui32, handshake.name = "constant_cs6_0", value = -1 : i2} : <>, <i2>
    %71 = cmpi eq, %68, %70 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i2>
    %72 = select %59#0[%63#2, %48#1] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %73 = select %59#1[%65, %52] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %74 = andi %59#2, %71 {handshake.bb = 3 : ui32, handshake.name = "andi6"} : <i1>
    %75:3 = fork [3] %74 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %76 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_1"} : <>
    %77 = constant %76 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_1", value = 1 : i32} : <>, <i32>
    %78 = shrsi %63#1, %77 {handshake.bb = 3 : ui32, handshake.name = "shrsi2"} : <i32>
    %79:3 = fork [3] %78 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %80 = trunci %79#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %81 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs1_0"} : <>
    %82 = constant %81 {handshake.bb = 3 : ui32, handshake.name = "constant_cs1_0", value = 3 : i32} : <>, <i32>
    %83 = addi %36#1, %82 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %84 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs7_0"} : <>
    %85 = constant %84 {handshake.bb = 3 : ui32, handshake.name = "constant_cs7_0", value = -1 : i2} : <>, <i2>
    %86 = andi %80, %85 {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i2>
    %87 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs8_0"} : <>
    %88 = constant %87 {handshake.bb = 3 : ui32, handshake.name = "constant_cs8_0", value = -1 : i2} : <>, <i2>
    %89 = cmpi eq, %86, %88 {handshake.bb = 3 : ui32, handshake.name = "cmpi5"} : <i2>
    %90 = select %75#2[%79#2, %72] {handshake.bb = 3 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %91 = buffer %73, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %92 = select %75#1[%83, %91] {handshake.bb = 3 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %93 = andi %75#0, %89 {handshake.bb = 3 : ui32, handshake.name = "andi7"} : <i1>
    %94:3 = fork [3] %93 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i1>
    %95 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_0"} : <>
    %96 = constant %95 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_0", value = 1 : i32} : <>, <i32>
    %97 = shrsi %79#1, %96 {handshake.bb = 3 : ui32, handshake.name = "shrsi3"} : <i32>
    %98:2 = fork [2] %97 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %99 = trunci %98#0 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i32> to <i2>
    %100 = addi %36#0, %42 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %101 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs9_0"} : <>
    %102 = constant %101 {handshake.bb = 3 : ui32, handshake.name = "constant_cs9_0", value = -1 : i2} : <>, <i2>
    %103 = andi %99, %102 {handshake.bb = 3 : ui32, handshake.name = "andi5"} : <i2>
    %104 = constant %38 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = -1 : i2} : <>, <i2>
    %105 = cmpi eq, %103, %104 {handshake.bb = 3 : ui32, handshake.name = "cmpi6"} : <i2>
    %106 = select %94#2[%98#1, %90] {handshake.bb = 3 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %107 = select %94#1[%100, %92] {handshake.bb = 3 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %108 = andi %94#0, %105 {handshake.bb = 3 : ui32, handshake.name = "andi8"} : <i1>
    %109:3 = fork [3] %108 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %109#2, %106 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_20, %falseResult_21 = cond_br %109#1, %107 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %110 = buffer %result_16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <>
    %trueResult_22, %falseResult_23 = cond_br %109#0, %110 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %111 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer3"} : <i32>
    %112 = mux %116#0 [%111, %falseResult_21] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %113 = buffer %falseResult_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer2"} : <i32>
    %114 = mux %116#1 [%113, %falseResult_19] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %115 = buffer %falseResult_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer4"} : <>
    %result_24, %index_25 = control_merge [%115, %falseResult_23]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %116:2 = fork [2] %index_25 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i1>
    %117 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %118 = constant %117 {handshake.bb = 4 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %119 = buffer %114, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer12"} : <i32>
    %120 = addi %119, %118 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i32>
    %121 = buffer %112, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer11"} : <i32>
    %122 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %123 = constant %122 {handshake.bb = 5 : ui32, handshake.name = "constant13", value = 1 : i32} : <>, <i32>
    %124 = shrsi %trueResult_4, %123 {handshake.bb = 5 : ui32, handshake.name = "shrsi4"} : <i32>
    %125 = mux %130#0 [%121, %trueResult_6] {handshake.bb = 6 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %126 = mux %130#1 [%120, %124] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %127 = buffer %126, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer15"} : <i32>
    %128 = buffer %127, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer16"} : <i32>
    %129:2 = fork [2] %128 {handshake.bb = 6 : ui32, handshake.name = "fork22"} : <i32>
    %result_26, %index_27 = control_merge [%result_24, %trueResult_8]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %130:2 = fork [2] %index_27 {handshake.bb = 6 : ui32, handshake.name = "fork23"} : <i1>
    %131 = source {handshake.bb = 6 : ui32, handshake.name = "source_cs10_1"} : <>
    %132 = constant %131 {handshake.bb = 6 : ui32, handshake.name = "constant_cs10_1", value = 1 : i32} : <>, <i32>
    %133 = buffer %125, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer13"} : <i32>
    %134 = buffer %133, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer14"} : <i32>
    %135 = addi %134, %132 {handshake.bb = 6 : ui32, handshake.name = "addi5"} : <i32>
    %136 = source {handshake.bb = 6 : ui32, handshake.name = "source_cs10_0"} : <>
    %137 = constant %136 {handshake.bb = 6 : ui32, handshake.name = "constant_cs10_0", value = 1 : i32} : <>, <i32>
    %138 = cmpi sgt, %129#1, %137 {handshake.bb = 6 : ui32, handshake.name = "cmpi7"} : <i32>
    %139:3 = fork [3] %138 {handshake.bb = 6 : ui32, handshake.name = "fork25"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %139#2, %129#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink3"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %139#1, %135 {handshake.bb = 6 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %140 = buffer %result_26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer17"} : <>
    %trueResult_32, %falseResult_33 = cond_br %139#0, %140 {handshake.bb = 6 : ui32, handshake.name = "cond_br19"} : <i1>, <>
    %141 = mux %index_35 [%7, %falseResult_31] {handshake.bb = 7 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_34, %index_35 = control_merge [%falseResult_3, %falseResult_33]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>] to <>, <i1>
    sink %result_34 {handshake.name = "sink4"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %141, %0#1 : <i32>, <>
  }
}

