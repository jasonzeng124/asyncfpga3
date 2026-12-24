module {
  handshake.func @branchloop(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 2.500000e-01 : f64, "1" = 0.14285713999999999 : f64, "2" = 0.083333332999999996 : f64, "3" = 2.000000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [5 : ui32, 6 : ui32, 1 : ui32], "1" = [2 : ui32, 4 : ui32, 6 : ui32, 1 : ui32], "2" = [2 : ui32, 3 : ui32, 4 : ui32, 6 : ui32, 1 : ui32], "3" = [3 : ui32]}>, resNames = ["out0", "end"]} {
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
    %10 = mux %17#0 [%trueResult, %trueResult_28] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %12:2 = fork [2] %11 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %13 = trunci %12#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %14 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %15 = buffer %17#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i1>
    %16 = mux %15 [%9, %trueResult_30] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%trueResult_2, %trueResult_32]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %17:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %20 = buffer %13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i1>
    %21 = andi %20, %14 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %22 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %23 = cmpi eq, %21, %22 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %24:3 = fork [3] %23 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %25 = buffer %12#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %24#0, %25 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %26 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %27 = buffer %24#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %27, %26 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %28 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %trueResult_8, %falseResult_9 = cond_br %24#2, %28 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %29 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %30:2 = fork [2] %29 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %31 = trunci %30#0 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i32> to <i2>
    %32 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <>
    %33 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %34 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs0_0"} : <>
    %35 = constant %34 {handshake.bb = 2 : ui32, handshake.name = "constant_cs0_0", value = -1 : i2} : <>, <i2>
    %36 = andi %31, %35 {handshake.bb = 2 : ui32, handshake.name = "andi1"} : <i2>
    %37 = constant %33 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = -1 : i2} : <>, <i2>
    %38 = buffer %36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i2>
    %39 = cmpi eq, %38, %37 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i2>
    %40:3 = fork [3] %39 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %41 = buffer %30#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %40#0, %41 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %42 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %40#1, %42 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_14, %falseResult_15 = cond_br %40#2, %32 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %43 = mux %48#0 [%trueResult_10, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %44 = mux %48#1 [%trueResult_12, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %46 = buffer %45, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %47:8 = fork [8] %46 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i32>
    %result_16, %index_17 = control_merge [%trueResult_14, %trueResult_22]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %48:2 = fork [2] %index_17 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i1>
    %49 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %50 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %51 = constant %50 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 2 : i32} : <>, <i32>
    %52 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %53 = constant %52 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 4 : i32} : <>, <i32>
    %54 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %55 = constant %54 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 5 : i32} : <>, <i32>
    %56 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %57 = constant %56 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 6 : i32} : <>, <i32>
    %58 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %59 = constant %58 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 7 : i32} : <>, <i32>
    %60 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %61 = constant %60 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 8 : i32} : <>, <i32>
    %62 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_8"} : <>
    %63 = constant %62 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_8", value = 1 : i32} : <>, <i32>
    %64 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %65 = shrsi %64, %63 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %66 = buffer %65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %67:3 = fork [3] %66 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %68 = trunci %67#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %69 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_7"} : <>
    %70 = constant %69 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_7", value = 1 : i32} : <>, <i32>
    %71 = addi %47#7, %70 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i32>
    %72 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs3_0"} : <>
    %73 = constant %72 {handshake.bb = 3 : ui32, handshake.name = "constant_cs3_0", value = -1 : i2} : <>, <i2>
    %74 = andi %68, %73 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i2>
    %75 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs4_0"} : <>
    %76 = constant %75 {handshake.bb = 3 : ui32, handshake.name = "constant_cs4_0", value = -1 : i2} : <>, <i2>
    %77 = buffer %74, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i2>
    %78 = cmpi eq, %77, %76 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i2>
    %79 = buffer %78, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i1>
    %80:3 = fork [3] %79 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i1>
    %81 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_6"} : <>
    %82 = constant %81 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_6", value = 1 : i32} : <>, <i32>
    %83 = shrsi %67#2, %82 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %84:3 = fork [3] %83 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %85 = trunci %84#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i2>
    %86 = addi %47#6, %51 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %87 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs5_0"} : <>
    %88 = constant %87 {handshake.bb = 3 : ui32, handshake.name = "constant_cs5_0", value = -1 : i2} : <>, <i2>
    %89 = andi %85, %88 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i2>
    %90 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs6_0"} : <>
    %91 = constant %90 {handshake.bb = 3 : ui32, handshake.name = "constant_cs6_0", value = -1 : i2} : <>, <i2>
    %92 = cmpi eq, %89, %91 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i2>
    %93 = buffer %67#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %94 = select %80#0[%84#2, %93] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %95 = buffer %71, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %96 = buffer %86, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %97 = select %80#1[%96, %95] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %98 = buffer %92, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i1>
    %99 = andi %80#2, %98 {handshake.bb = 3 : ui32, handshake.name = "andi10"} : <i1>
    %100:3 = fork [3] %99 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %101 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_5"} : <>
    %102 = constant %101 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_5", value = 1 : i32} : <>, <i32>
    %103 = shrsi %84#1, %102 {handshake.bb = 3 : ui32, handshake.name = "shrsi2"} : <i32>
    %104:3 = fork [3] %103 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %105 = trunci %104#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %106 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs1_0"} : <>
    %107 = constant %106 {handshake.bb = 3 : ui32, handshake.name = "constant_cs1_0", value = 3 : i32} : <>, <i32>
    %108 = addi %47#5, %107 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %109 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs7_0"} : <>
    %110 = constant %109 {handshake.bb = 3 : ui32, handshake.name = "constant_cs7_0", value = -1 : i2} : <>, <i2>
    %111 = andi %105, %110 {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i2>
    %112 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs8_0"} : <>
    %113 = constant %112 {handshake.bb = 3 : ui32, handshake.name = "constant_cs8_0", value = -1 : i2} : <>, <i2>
    %114 = cmpi eq, %111, %113 {handshake.bb = 3 : ui32, handshake.name = "cmpi5"} : <i2>
    %115 = select %100#2[%104#2, %94] {handshake.bb = 3 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %116 = buffer %108, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %117 = select %100#1[%116, %97] {handshake.bb = 3 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %118 = buffer %114, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i1>
    %119 = andi %100#0, %118 {handshake.bb = 3 : ui32, handshake.name = "andi11"} : <i1>
    %120 = buffer %119, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i1>
    %121:3 = fork [3] %120 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i1>
    %122 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_4"} : <>
    %123 = constant %122 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_4", value = 1 : i32} : <>, <i32>
    %124 = shrsi %104#1, %123 {handshake.bb = 3 : ui32, handshake.name = "shrsi3"} : <i32>
    %125:3 = fork [3] %124 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %126 = trunci %125#0 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i32> to <i2>
    %127 = addi %47#4, %53 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %128 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs9_0"} : <>
    %129 = constant %128 {handshake.bb = 3 : ui32, handshake.name = "constant_cs9_0", value = -1 : i2} : <>, <i2>
    %130 = andi %126, %129 {handshake.bb = 3 : ui32, handshake.name = "andi5"} : <i2>
    %131 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs10_0"} : <>
    %132 = constant %131 {handshake.bb = 3 : ui32, handshake.name = "constant_cs10_0", value = -1 : i2} : <>, <i2>
    %133 = cmpi eq, %130, %132 {handshake.bb = 3 : ui32, handshake.name = "cmpi6"} : <i2>
    %134 = buffer %115, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i32>
    %135 = select %121#2[%125#2, %134] {handshake.bb = 3 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %136 = buffer %117, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %137 = buffer %127, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i32>
    %138 = select %121#1[%137, %136] {handshake.bb = 3 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %139 = buffer %133, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i1>
    %140 = andi %121#0, %139 {handshake.bb = 3 : ui32, handshake.name = "andi12"} : <i1>
    %141:3 = fork [3] %140 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %142 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_3"} : <>
    %143 = constant %142 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_3", value = 1 : i32} : <>, <i32>
    %144 = shrsi %125#1, %143 {handshake.bb = 3 : ui32, handshake.name = "shrsi4"} : <i32>
    %145:3 = fork [3] %144 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %146 = trunci %145#0 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i32> to <i2>
    %147 = addi %47#3, %55 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %148 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs11_0"} : <>
    %149 = constant %148 {handshake.bb = 3 : ui32, handshake.name = "constant_cs11_0", value = -1 : i2} : <>, <i2>
    %150 = andi %146, %149 {handshake.bb = 3 : ui32, handshake.name = "andi6"} : <i2>
    %151 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs12_0"} : <>
    %152 = constant %151 {handshake.bb = 3 : ui32, handshake.name = "constant_cs12_0", value = -1 : i2} : <>, <i2>
    %153 = buffer %150, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i2>
    %154 = cmpi eq, %153, %152 {handshake.bb = 3 : ui32, handshake.name = "cmpi7"} : <i2>
    %155 = select %141#2[%145#2, %135] {handshake.bb = 3 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %156 = buffer %147, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i32>
    %157 = select %141#1[%156, %138] {handshake.bb = 3 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %158 = andi %141#0, %154 {handshake.bb = 3 : ui32, handshake.name = "andi13"} : <i1>
    %159 = buffer %158, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i1>
    %160:3 = fork [3] %159 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i1>
    %161 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_2"} : <>
    %162 = constant %161 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_2", value = 1 : i32} : <>, <i32>
    %163 = shrsi %145#1, %162 {handshake.bb = 3 : ui32, handshake.name = "shrsi5"} : <i32>
    %164:3 = fork [3] %163 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %165 = trunci %164#0 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i32> to <i2>
    %166 = addi %47#2, %57 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %167 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs13_0"} : <>
    %168 = constant %167 {handshake.bb = 3 : ui32, handshake.name = "constant_cs13_0", value = -1 : i2} : <>, <i2>
    %169 = andi %165, %168 {handshake.bb = 3 : ui32, handshake.name = "andi7"} : <i2>
    %170 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs14_0"} : <>
    %171 = constant %170 {handshake.bb = 3 : ui32, handshake.name = "constant_cs14_0", value = -1 : i2} : <>, <i2>
    %172 = cmpi eq, %169, %171 {handshake.bb = 3 : ui32, handshake.name = "cmpi8"} : <i2>
    %173 = buffer %155, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i32>
    %174 = select %160#2[%164#2, %173] {handshake.bb = 3 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %175 = buffer %157, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i32>
    %176 = buffer %166, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i32>
    %177 = select %160#1[%176, %175] {handshake.bb = 3 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %178 = buffer %172, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i1>
    %179 = andi %160#0, %178 {handshake.bb = 3 : ui32, handshake.name = "andi14"} : <i1>
    %180:3 = fork [3] %179 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i1>
    %181 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_1"} : <>
    %182 = constant %181 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_1", value = 1 : i32} : <>, <i32>
    %183 = shrsi %164#1, %182 {handshake.bb = 3 : ui32, handshake.name = "shrsi6"} : <i32>
    %184:3 = fork [3] %183 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %185 = trunci %184#0 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i32> to <i2>
    %186 = addi %47#1, %59 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %187 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs15_0"} : <>
    %188 = constant %187 {handshake.bb = 3 : ui32, handshake.name = "constant_cs15_0", value = -1 : i2} : <>, <i2>
    %189 = andi %185, %188 {handshake.bb = 3 : ui32, handshake.name = "andi8"} : <i2>
    %190 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs16_0"} : <>
    %191 = constant %190 {handshake.bb = 3 : ui32, handshake.name = "constant_cs16_0", value = -1 : i2} : <>, <i2>
    %192 = cmpi eq, %189, %191 {handshake.bb = 3 : ui32, handshake.name = "cmpi9"} : <i2>
    %193 = select %180#2[%184#2, %174] {handshake.bb = 3 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %194 = buffer %186, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i32>
    %195 = select %180#1[%194, %177] {handshake.bb = 3 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %196 = buffer %192, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i1>
    %197 = andi %180#0, %196 {handshake.bb = 3 : ui32, handshake.name = "andi15"} : <i1>
    %198 = buffer %197, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <i1>
    %199:3 = fork [3] %198 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i1>
    %200 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_0"} : <>
    %201 = constant %200 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_0", value = 1 : i32} : <>, <i32>
    %202 = shrsi %184#1, %201 {handshake.bb = 3 : ui32, handshake.name = "shrsi7"} : <i32>
    %203:2 = fork [2] %202 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %204 = trunci %203#0 {handshake.bb = 3 : ui32, handshake.name = "trunci9"} : <i32> to <i2>
    %205 = addi %47#0, %61 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %206 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs17_0"} : <>
    %207 = constant %206 {handshake.bb = 3 : ui32, handshake.name = "constant_cs17_0", value = -1 : i2} : <>, <i2>
    %208 = andi %204, %207 {handshake.bb = 3 : ui32, handshake.name = "andi9"} : <i2>
    %209 = constant %49 {handshake.bb = 3 : ui32, handshake.name = "constant36", value = -1 : i2} : <>, <i2>
    %210 = cmpi eq, %208, %209 {handshake.bb = 3 : ui32, handshake.name = "cmpi10"} : <i2>
    %211 = buffer %193, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i32>
    %212 = select %199#2[%203#1, %211] {handshake.bb = 3 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %213 = buffer %195, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <i32>
    %214 = buffer %205, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <i32>
    %215 = select %199#1[%214, %213] {handshake.bb = 3 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %216 = buffer %210, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer45"} : <i1>
    %217 = andi %199#0, %216 {handshake.bb = 3 : ui32, handshake.name = "andi16"} : <i1>
    %218:3 = fork [3] %217 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %218#2, %212 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_20, %falseResult_21 = cond_br %218#1, %215 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %219 = buffer %result_16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <>
    %trueResult_22, %falseResult_23 = cond_br %218#0, %219 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %220 = mux %222#0 [%falseResult_13, %falseResult_21] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %221 = mux %222#1 [%falseResult_11, %falseResult_19] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result_24, %index_25 = control_merge [%falseResult_15, %falseResult_23]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %222:2 = fork [2] %index_25 {handshake.bb = 4 : ui32, handshake.name = "fork29"} : <i1>
    %223 = source {handshake.bb = 4 : ui32, handshake.name = "source12"} : <>
    %224 = constant %223 {handshake.bb = 4 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %225 = buffer %221, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer48"} : <i32>
    %226 = buffer %225, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer49"} : <i32>
    %227 = addi %226, %224 {handshake.bb = 4 : ui32, handshake.name = "addi8"} : <i32>
    %228 = buffer %220, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer46"} : <i32>
    %229 = buffer %228, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer47"} : <i32>
    %230 = buffer %227, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer50"} : <i32>
    %231 = buffer %trueResult_4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer8"} : <i32>
    %232 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %233 = constant %232 {handshake.bb = 5 : ui32, handshake.name = "constant21", value = 1 : i32} : <>, <i32>
    %234 = shrsi %231, %233 {handshake.bb = 5 : ui32, handshake.name = "shrsi8"} : <i32>
    %235 = buffer %trueResult_6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer51"} : <i32>
    %236 = buffer %243#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer58"} : <i1>
    %237 = mux %236 [%229, %235] {handshake.bb = 6 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %238 = buffer %243#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer59"} : <i1>
    %239 = mux %238 [%230, %234] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %240 = buffer %239, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer54"} : <i32>
    %241 = buffer %240, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer55"} : <i32>
    %242:2 = fork [2] %241 {handshake.bb = 6 : ui32, handshake.name = "fork30"} : <i32>
    %result_26, %index_27 = control_merge [%result_24, %trueResult_8]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %243:2 = fork [2] %index_27 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i1>
    %244 = source {handshake.bb = 6 : ui32, handshake.name = "source_cs18_1"} : <>
    %245 = constant %244 {handshake.bb = 6 : ui32, handshake.name = "constant_cs18_1", value = 1 : i32} : <>, <i32>
    %246 = buffer %237, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer52"} : <i32>
    %247 = buffer %246, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer53"} : <i32>
    %248 = addi %247, %245 {handshake.bb = 6 : ui32, handshake.name = "addi9"} : <i32>
    %249 = source {handshake.bb = 6 : ui32, handshake.name = "source_cs18_0"} : <>
    %250 = constant %249 {handshake.bb = 6 : ui32, handshake.name = "constant_cs18_0", value = 1 : i32} : <>, <i32>
    %251 = cmpi sgt, %242#1, %250 {handshake.bb = 6 : ui32, handshake.name = "cmpi11"} : <i32>
    %252 = buffer %251, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer61"} : <i1>
    %253:3 = fork [3] %252 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i1>
    %254 = buffer %242#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer56"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %253#2, %254 {handshake.bb = 6 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink3"} : <i32>
    %255 = buffer %248, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer60"} : <i32>
    %256 = buffer %253#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer62"} : <i1>
    %trueResult_30, %falseResult_31 = cond_br %256, %255 {handshake.bb = 6 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %257 = buffer %result_26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer57"} : <>
    %trueResult_32, %falseResult_33 = cond_br %253#0, %257 {handshake.bb = 6 : ui32, handshake.name = "cond_br19"} : <i1>, <>
    %258 = mux %index_35 [%8, %falseResult_31] {handshake.bb = 7 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_34, %index_35 = control_merge [%falseResult_3, %falseResult_33]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>] to <>, <i1>
    sink %result_34 {handshake.name = "sink4"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %258, %0#1 : <i32>, <>
  }
}

