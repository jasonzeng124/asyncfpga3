module {
  handshake.func @branchloop(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.000000e+00 : f64, "1" = 5.000000e-01 : f64, "2" = 2.500000e-01 : f64, "3" = 5.000000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [5 : ui32, 6 : ui32, 1 : ui32], "1" = [2 : ui32, 4 : ui32, 6 : ui32, 1 : ui32], "2" = [2 : ui32, 3 : ui32, 4 : ui32, 6 : ui32, 1 : ui32], "3" = [3 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 1 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer0"} : <i1>
    %6:3 = fork [3] %5 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %6#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %7 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult_0, %falseResult_1 = cond_br %6#0, %7 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i1>
    %8 = extui %falseResult_1 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %9 = extui %trueResult_0 {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_2, %falseResult_3 = cond_br %6#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %10 = mux %16#0 [%trueResult, %trueResult_28] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %12:2 = fork [2] %11 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %13 = trunci %12#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %14 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %15 = mux %16#1 [%9, %trueResult_30] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%trueResult_2, %trueResult_32]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %16:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %19 = andi %13, %14 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %20 = constant %17 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %21 = cmpi eq, %19, %20 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %22:3 = fork [3] %21 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %22#0, %12#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %23 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %22#1, %23 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %22#2, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %24:2 = fork [2] %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %25 = trunci %24#0 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i32> to <i2>
    %26 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %27 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs0_0"} : <>
    %28 = constant %27 {handshake.bb = 2 : ui32, handshake.name = "constant_cs0_0", value = -1 : i2} : <>, <i2>
    %29 = andi %25, %28 {handshake.bb = 2 : ui32, handshake.name = "andi1"} : <i2>
    %30 = constant %26 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = -1 : i2} : <>, <i2>
    %31 = cmpi eq, %29, %30 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i2>
    %32:3 = fork [3] %31 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %trueResult_10, %falseResult_11 = cond_br %32#0, %24#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %32#1, %falseResult_7 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_14, %falseResult_15 = cond_br %32#2, %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %33 = mux %38#0 [%trueResult_10, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %34 = mux %38#1 [%trueResult_12, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %36 = buffer %35, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %37:8 = fork [8] %36 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i32>
    %result_16, %index_17 = control_merge [%trueResult_14, %trueResult_22]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %38:2 = fork [2] %index_17 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i1>
    %39 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %40 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %41 = constant %40 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 2 : i32} : <>, <i32>
    %42 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %43 = constant %42 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 4 : i32} : <>, <i32>
    %44 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %45 = constant %44 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 5 : i32} : <>, <i32>
    %46 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %47 = constant %46 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 6 : i32} : <>, <i32>
    %48 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %49 = constant %48 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 7 : i32} : <>, <i32>
    %50 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %51 = constant %50 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 8 : i32} : <>, <i32>
    %52 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_8"} : <>
    %53 = constant %52 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_8", value = 1 : i32} : <>, <i32>
    %54 = buffer %33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i32>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i32>
    %56 = shrsi %55, %53 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %57:3 = fork [3] %56 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %58 = trunci %57#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %59 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_7"} : <>
    %60 = constant %59 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_7", value = 1 : i32} : <>, <i32>
    %61 = addi %37#7, %60 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i32>
    %62 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs3_0"} : <>
    %63 = constant %62 {handshake.bb = 3 : ui32, handshake.name = "constant_cs3_0", value = -1 : i2} : <>, <i2>
    %64 = andi %58, %63 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i2>
    %65 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs4_0"} : <>
    %66 = constant %65 {handshake.bb = 3 : ui32, handshake.name = "constant_cs4_0", value = -1 : i2} : <>, <i2>
    %67 = cmpi eq, %64, %66 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i2>
    %68:3 = fork [3] %67 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i1>
    %69 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_6"} : <>
    %70 = constant %69 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_6", value = 1 : i32} : <>, <i32>
    %71 = shrsi %57#2, %70 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %72:3 = fork [3] %71 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %73 = trunci %72#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i2>
    %74 = addi %37#6, %41 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %75 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs5_0"} : <>
    %76 = constant %75 {handshake.bb = 3 : ui32, handshake.name = "constant_cs5_0", value = -1 : i2} : <>, <i2>
    %77 = andi %73, %76 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i2>
    %78 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs6_0"} : <>
    %79 = constant %78 {handshake.bb = 3 : ui32, handshake.name = "constant_cs6_0", value = -1 : i2} : <>, <i2>
    %80 = cmpi eq, %77, %79 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i2>
    %81 = select %68#0[%72#2, %57#1] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %82 = select %68#1[%74, %61] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %83 = andi %68#2, %80 {handshake.bb = 3 : ui32, handshake.name = "andi10"} : <i1>
    %84:3 = fork [3] %83 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %85 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_5"} : <>
    %86 = constant %85 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_5", value = 1 : i32} : <>, <i32>
    %87 = shrsi %72#1, %86 {handshake.bb = 3 : ui32, handshake.name = "shrsi2"} : <i32>
    %88:3 = fork [3] %87 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %89 = trunci %88#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %90 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs1_0"} : <>
    %91 = constant %90 {handshake.bb = 3 : ui32, handshake.name = "constant_cs1_0", value = 3 : i32} : <>, <i32>
    %92 = addi %37#5, %91 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %93 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs7_0"} : <>
    %94 = constant %93 {handshake.bb = 3 : ui32, handshake.name = "constant_cs7_0", value = -1 : i2} : <>, <i2>
    %95 = andi %89, %94 {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i2>
    %96 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs8_0"} : <>
    %97 = constant %96 {handshake.bb = 3 : ui32, handshake.name = "constant_cs8_0", value = -1 : i2} : <>, <i2>
    %98 = cmpi eq, %95, %97 {handshake.bb = 3 : ui32, handshake.name = "cmpi5"} : <i2>
    %99 = select %84#2[%88#2, %81] {handshake.bb = 3 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %100 = select %84#1[%92, %82] {handshake.bb = 3 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %101 = andi %84#0, %98 {handshake.bb = 3 : ui32, handshake.name = "andi11"} : <i1>
    %102:3 = fork [3] %101 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i1>
    %103 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_4"} : <>
    %104 = constant %103 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_4", value = 1 : i32} : <>, <i32>
    %105 = shrsi %88#1, %104 {handshake.bb = 3 : ui32, handshake.name = "shrsi3"} : <i32>
    %106:3 = fork [3] %105 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %107 = trunci %106#0 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i32> to <i2>
    %108 = addi %37#4, %43 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %109 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs9_0"} : <>
    %110 = constant %109 {handshake.bb = 3 : ui32, handshake.name = "constant_cs9_0", value = -1 : i2} : <>, <i2>
    %111 = andi %107, %110 {handshake.bb = 3 : ui32, handshake.name = "andi5"} : <i2>
    %112 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs10_0"} : <>
    %113 = constant %112 {handshake.bb = 3 : ui32, handshake.name = "constant_cs10_0", value = -1 : i2} : <>, <i2>
    %114 = cmpi eq, %111, %113 {handshake.bb = 3 : ui32, handshake.name = "cmpi6"} : <i2>
    %115 = select %102#2[%106#2, %99] {handshake.bb = 3 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %116 = select %102#1[%108, %100] {handshake.bb = 3 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %117 = andi %102#0, %114 {handshake.bb = 3 : ui32, handshake.name = "andi12"} : <i1>
    %118:3 = fork [3] %117 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %119 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_3"} : <>
    %120 = constant %119 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_3", value = 1 : i32} : <>, <i32>
    %121 = shrsi %106#1, %120 {handshake.bb = 3 : ui32, handshake.name = "shrsi4"} : <i32>
    %122:3 = fork [3] %121 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %123 = trunci %122#0 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i32> to <i2>
    %124 = addi %37#3, %45 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %125 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs11_0"} : <>
    %126 = constant %125 {handshake.bb = 3 : ui32, handshake.name = "constant_cs11_0", value = -1 : i2} : <>, <i2>
    %127 = andi %123, %126 {handshake.bb = 3 : ui32, handshake.name = "andi6"} : <i2>
    %128 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs12_0"} : <>
    %129 = constant %128 {handshake.bb = 3 : ui32, handshake.name = "constant_cs12_0", value = -1 : i2} : <>, <i2>
    %130 = cmpi eq, %127, %129 {handshake.bb = 3 : ui32, handshake.name = "cmpi7"} : <i2>
    %131 = buffer %115, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %132 = buffer %118#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i1>
    %133 = select %132[%122#2, %131] {handshake.bb = 3 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %134 = select %118#1[%124, %116] {handshake.bb = 3 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %135 = andi %118#0, %130 {handshake.bb = 3 : ui32, handshake.name = "andi13"} : <i1>
    %136 = buffer %135, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i1>
    %137:3 = fork [3] %136 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i1>
    %138 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_2"} : <>
    %139 = constant %138 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_2", value = 1 : i32} : <>, <i32>
    %140 = shrsi %122#1, %139 {handshake.bb = 3 : ui32, handshake.name = "shrsi5"} : <i32>
    %141 = buffer %140, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %142:3 = fork [3] %141 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %143 = trunci %142#0 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i32> to <i2>
    %144 = addi %37#2, %47 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %145 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs13_0"} : <>
    %146 = constant %145 {handshake.bb = 3 : ui32, handshake.name = "constant_cs13_0", value = -1 : i2} : <>, <i2>
    %147 = andi %143, %146 {handshake.bb = 3 : ui32, handshake.name = "andi7"} : <i2>
    %148 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs14_0"} : <>
    %149 = constant %148 {handshake.bb = 3 : ui32, handshake.name = "constant_cs14_0", value = -1 : i2} : <>, <i2>
    %150 = cmpi eq, %147, %149 {handshake.bb = 3 : ui32, handshake.name = "cmpi8"} : <i2>
    %151 = select %137#2[%142#2, %133] {handshake.bb = 3 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %152 = buffer %134, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %153 = select %137#1[%144, %152] {handshake.bb = 3 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %154 = andi %137#0, %150 {handshake.bb = 3 : ui32, handshake.name = "andi14"} : <i1>
    %155:3 = fork [3] %154 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i1>
    %156 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_1"} : <>
    %157 = constant %156 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_1", value = 1 : i32} : <>, <i32>
    %158 = shrsi %142#1, %157 {handshake.bb = 3 : ui32, handshake.name = "shrsi6"} : <i32>
    %159:3 = fork [3] %158 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %160 = trunci %159#0 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i32> to <i2>
    %161 = addi %37#1, %49 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %162 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs15_0"} : <>
    %163 = constant %162 {handshake.bb = 3 : ui32, handshake.name = "constant_cs15_0", value = -1 : i2} : <>, <i2>
    %164 = andi %160, %163 {handshake.bb = 3 : ui32, handshake.name = "andi8"} : <i2>
    %165 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs16_0"} : <>
    %166 = constant %165 {handshake.bb = 3 : ui32, handshake.name = "constant_cs16_0", value = -1 : i2} : <>, <i2>
    %167 = cmpi eq, %164, %166 {handshake.bb = 3 : ui32, handshake.name = "cmpi9"} : <i2>
    %168 = select %155#2[%159#2, %151] {handshake.bb = 3 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %169 = select %155#1[%161, %153] {handshake.bb = 3 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %170 = andi %155#0, %167 {handshake.bb = 3 : ui32, handshake.name = "andi15"} : <i1>
    %171:3 = fork [3] %170 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i1>
    %172 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_0"} : <>
    %173 = constant %172 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_0", value = 1 : i32} : <>, <i32>
    %174 = shrsi %159#1, %173 {handshake.bb = 3 : ui32, handshake.name = "shrsi7"} : <i32>
    %175:2 = fork [2] %174 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %176 = trunci %175#0 {handshake.bb = 3 : ui32, handshake.name = "trunci9"} : <i32> to <i2>
    %177 = addi %37#0, %51 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %178 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs17_0"} : <>
    %179 = constant %178 {handshake.bb = 3 : ui32, handshake.name = "constant_cs17_0", value = -1 : i2} : <>, <i2>
    %180 = andi %176, %179 {handshake.bb = 3 : ui32, handshake.name = "andi9"} : <i2>
    %181 = constant %39 {handshake.bb = 3 : ui32, handshake.name = "constant36", value = -1 : i2} : <>, <i2>
    %182 = cmpi eq, %180, %181 {handshake.bb = 3 : ui32, handshake.name = "cmpi10"} : <i2>
    %183 = select %171#2[%175#1, %168] {handshake.bb = 3 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %184 = select %171#1[%177, %169] {handshake.bb = 3 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %185 = andi %171#0, %182 {handshake.bb = 3 : ui32, handshake.name = "andi16"} : <i1>
    %186:3 = fork [3] %185 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %186#2, %183 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_20, %falseResult_21 = cond_br %186#1, %184 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %187 = buffer %result_16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <>
    %trueResult_22, %falseResult_23 = cond_br %186#0, %187 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %188 = mux %190#0 [%falseResult_13, %falseResult_21] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %189 = mux %190#1 [%falseResult_11, %falseResult_19] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result_24, %index_25 = control_merge [%falseResult_15, %falseResult_23]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %190:2 = fork [2] %index_25 {handshake.bb = 4 : ui32, handshake.name = "fork29"} : <i1>
    %191 = source {handshake.bb = 4 : ui32, handshake.name = "source12"} : <>
    %192 = constant %191 {handshake.bb = 4 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %193 = buffer %189, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer14"} : <i32>
    %194 = buffer %193, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer15"} : <i32>
    %195 = addi %194, %192 {handshake.bb = 4 : ui32, handshake.name = "addi8"} : <i32>
    %196 = buffer %188, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer13"} : <i32>
    %197 = buffer %result_24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer16"} : <>
    %198 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %199 = constant %198 {handshake.bb = 5 : ui32, handshake.name = "constant21", value = 1 : i32} : <>, <i32>
    %200 = shrsi %trueResult_4, %199 {handshake.bb = 5 : ui32, handshake.name = "shrsi8"} : <i32>
    %201 = buffer %196, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer17"} : <i32>
    %202 = mux %206#0 [%201, %trueResult_6] {handshake.bb = 6 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %203 = mux %206#1 [%195, %200] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %204 = buffer %203, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer20"} : <i32>
    %205:2 = fork [2] %204 {handshake.bb = 6 : ui32, handshake.name = "fork30"} : <i32>
    %result_26, %index_27 = control_merge [%197, %trueResult_8]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %206:2 = fork [2] %index_27 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i1>
    %207 = source {handshake.bb = 6 : ui32, handshake.name = "source_cs18_1"} : <>
    %208 = constant %207 {handshake.bb = 6 : ui32, handshake.name = "constant_cs18_1", value = 1 : i32} : <>, <i32>
    %209 = buffer %202, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer18"} : <i32>
    %210 = buffer %209, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer19"} : <i32>
    %211 = addi %210, %208 {handshake.bb = 6 : ui32, handshake.name = "addi9"} : <i32>
    %212 = source {handshake.bb = 6 : ui32, handshake.name = "source_cs18_0"} : <>
    %213 = constant %212 {handshake.bb = 6 : ui32, handshake.name = "constant_cs18_0", value = 1 : i32} : <>, <i32>
    %214 = cmpi sgt, %205#1, %213 {handshake.bb = 6 : ui32, handshake.name = "cmpi11"} : <i32>
    %215 = buffer %214, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer23"} : <i1>
    %216:3 = fork [3] %215 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i1>
    %217 = buffer %205#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer21"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %216#2, %217 {handshake.bb = 6 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink3"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %216#1, %211 {handshake.bb = 6 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %218 = buffer %result_26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer22"} : <>
    %trueResult_32, %falseResult_33 = cond_br %216#0, %218 {handshake.bb = 6 : ui32, handshake.name = "cond_br19"} : <i1>, <>
    %219 = mux %index_35 [%8, %falseResult_31] {handshake.bb = 7 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_34, %index_35 = control_merge [%falseResult_3, %falseResult_33]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>] to <>, <i1>
    sink %result_34 {handshake.name = "sink4"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %219, %0#1 : <i32>, <>
  }
}

