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
    %9 = mux %15#0 [%trueResult, %trueResult_28] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %10:2 = fork [2] %9 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %11 = buffer %10#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %12 = trunci %11 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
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
    %22 = buffer %10#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %21#0, %22 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %21#1, %14 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %23 = buffer %result, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <>
    %24 = buffer %21#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %24, %23 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %25:2 = fork [2] %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %26 = trunci %25#0 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i32> to <i2>
    %27 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %28 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs0_0"} : <>
    %29 = constant %28 {handshake.bb = 2 : ui32, handshake.name = "constant_cs0_0", value = -1 : i2} : <>, <i2>
    %30 = andi %26, %29 {handshake.bb = 2 : ui32, handshake.name = "andi1"} : <i2>
    %31 = constant %27 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = -1 : i2} : <>, <i2>
    %32 = cmpi eq, %30, %31 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i2>
    %33:3 = fork [3] %32 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %trueResult_10, %falseResult_11 = cond_br %33#0, %25#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %34 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %35 = buffer %33#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i1>
    %trueResult_12, %falseResult_13 = cond_br %35, %34 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %36 = buffer %falseResult_9, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <>
    %trueResult_14, %falseResult_15 = cond_br %33#2, %36 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %37 = buffer %trueResult_18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer47"} : <i32>
    %38 = mux %42#0 [%trueResult_10, %37] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %39 = buffer %42#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i1>
    %40 = mux %39 [%trueResult_12, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %41:8 = fork [8] %40 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i32>
    %result_16, %index_17 = control_merge [%trueResult_14, %trueResult_22]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %42:2 = fork [2] %index_17 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i1>
    %43 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %44 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %45 = constant %44 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 2 : i32} : <>, <i32>
    %46 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %47 = constant %46 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 4 : i32} : <>, <i32>
    %48 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %49 = constant %48 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 5 : i32} : <>, <i32>
    %50 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %51 = constant %50 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 6 : i32} : <>, <i32>
    %52 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %53 = constant %52 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 7 : i32} : <>, <i32>
    %54 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %55 = constant %54 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 8 : i32} : <>, <i32>
    %56 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_8"} : <>
    %57 = constant %56 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_8", value = 1 : i32} : <>, <i32>
    %58 = buffer %38, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %59 = shrsi %58, %57 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %60:3 = fork [3] %59 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %61 = buffer %60#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %62 = trunci %61 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %63 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_7"} : <>
    %64 = constant %63 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_7", value = 1 : i32} : <>, <i32>
    %65 = addi %41#7, %64 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i32>
    %66 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs3_0"} : <>
    %67 = constant %66 {handshake.bb = 3 : ui32, handshake.name = "constant_cs3_0", value = -1 : i2} : <>, <i2>
    %68 = andi %62, %67 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i2>
    %69 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs4_0"} : <>
    %70 = constant %69 {handshake.bb = 3 : ui32, handshake.name = "constant_cs4_0", value = -1 : i2} : <>, <i2>
    %71 = cmpi eq, %68, %70 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i2>
    %72:3 = fork [3] %71 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i1>
    %73 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_6"} : <>
    %74 = constant %73 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_6", value = 1 : i32} : <>, <i32>
    %75 = shrsi %60#2, %74 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %76:3 = fork [3] %75 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %77 = trunci %76#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i2>
    %78 = addi %41#6, %45 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %79 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs5_0"} : <>
    %80 = constant %79 {handshake.bb = 3 : ui32, handshake.name = "constant_cs5_0", value = -1 : i2} : <>, <i2>
    %81 = buffer %77, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i2>
    %82 = andi %81, %80 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i2>
    %83 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs6_0"} : <>
    %84 = constant %83 {handshake.bb = 3 : ui32, handshake.name = "constant_cs6_0", value = -1 : i2} : <>, <i2>
    %85 = cmpi eq, %82, %84 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i2>
    %86 = buffer %60#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %87 = select %72#0[%76#2, %86] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %88 = select %72#1[%78, %65] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %89 = andi %72#2, %85 {handshake.bb = 3 : ui32, handshake.name = "andi10"} : <i1>
    %90:3 = fork [3] %89 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %91 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_5"} : <>
    %92 = constant %91 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_5", value = 1 : i32} : <>, <i32>
    %93 = buffer %76#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i32>
    %94 = shrsi %93, %92 {handshake.bb = 3 : ui32, handshake.name = "shrsi2"} : <i32>
    %95:3 = fork [3] %94 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %96 = buffer %95#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i32>
    %97 = trunci %96 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %98 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs1_0"} : <>
    %99 = constant %98 {handshake.bb = 3 : ui32, handshake.name = "constant_cs1_0", value = 3 : i32} : <>, <i32>
    %100 = addi %41#5, %99 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %101 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs7_0"} : <>
    %102 = constant %101 {handshake.bb = 3 : ui32, handshake.name = "constant_cs7_0", value = -1 : i2} : <>, <i2>
    %103 = andi %97, %102 {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i2>
    %104 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs8_0"} : <>
    %105 = constant %104 {handshake.bb = 3 : ui32, handshake.name = "constant_cs8_0", value = -1 : i2} : <>, <i2>
    %106 = cmpi eq, %103, %105 {handshake.bb = 3 : ui32, handshake.name = "cmpi5"} : <i2>
    %107 = select %90#2[%95#2, %87] {handshake.bb = 3 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %108 = select %90#1[%100, %88] {handshake.bb = 3 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %109 = andi %90#0, %106 {handshake.bb = 3 : ui32, handshake.name = "andi11"} : <i1>
    %110:3 = fork [3] %109 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i1>
    %111 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_4"} : <>
    %112 = constant %111 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_4", value = 1 : i32} : <>, <i32>
    %113 = shrsi %95#1, %112 {handshake.bb = 3 : ui32, handshake.name = "shrsi3"} : <i32>
    %114:3 = fork [3] %113 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %115 = trunci %114#0 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i32> to <i2>
    %116 = addi %41#4, %47 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %117 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs9_0"} : <>
    %118 = constant %117 {handshake.bb = 3 : ui32, handshake.name = "constant_cs9_0", value = -1 : i2} : <>, <i2>
    %119 = andi %115, %118 {handshake.bb = 3 : ui32, handshake.name = "andi5"} : <i2>
    %120 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs10_0"} : <>
    %121 = constant %120 {handshake.bb = 3 : ui32, handshake.name = "constant_cs10_0", value = -1 : i2} : <>, <i2>
    %122 = buffer %119, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i2>
    %123 = cmpi eq, %122, %121 {handshake.bb = 3 : ui32, handshake.name = "cmpi6"} : <i2>
    %124 = select %110#2[%114#2, %107] {handshake.bb = 3 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %125 = select %110#1[%116, %108] {handshake.bb = 3 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %126 = andi %110#0, %123 {handshake.bb = 3 : ui32, handshake.name = "andi12"} : <i1>
    %127:3 = fork [3] %126 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %128 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_3"} : <>
    %129 = constant %128 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_3", value = 1 : i32} : <>, <i32>
    %130 = buffer %114#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i32>
    %131 = shrsi %130, %129 {handshake.bb = 3 : ui32, handshake.name = "shrsi4"} : <i32>
    %132:3 = fork [3] %131 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %133 = buffer %132#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i32>
    %134 = trunci %133 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i32> to <i2>
    %135 = addi %41#3, %49 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %136 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs11_0"} : <>
    %137 = constant %136 {handshake.bb = 3 : ui32, handshake.name = "constant_cs11_0", value = -1 : i2} : <>, <i2>
    %138 = andi %134, %137 {handshake.bb = 3 : ui32, handshake.name = "andi6"} : <i2>
    %139 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs12_0"} : <>
    %140 = constant %139 {handshake.bb = 3 : ui32, handshake.name = "constant_cs12_0", value = -1 : i2} : <>, <i2>
    %141 = cmpi eq, %138, %140 {handshake.bb = 3 : ui32, handshake.name = "cmpi7"} : <i2>
    %142 = select %127#2[%132#2, %124] {handshake.bb = 3 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %143 = select %127#1[%135, %125] {handshake.bb = 3 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %144 = andi %127#0, %141 {handshake.bb = 3 : ui32, handshake.name = "andi13"} : <i1>
    %145:3 = fork [3] %144 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i1>
    %146 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_2"} : <>
    %147 = constant %146 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_2", value = 1 : i32} : <>, <i32>
    %148 = shrsi %132#1, %147 {handshake.bb = 3 : ui32, handshake.name = "shrsi5"} : <i32>
    %149:3 = fork [3] %148 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %150 = trunci %149#0 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i32> to <i2>
    %151 = addi %41#2, %51 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %152 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs13_0"} : <>
    %153 = constant %152 {handshake.bb = 3 : ui32, handshake.name = "constant_cs13_0", value = -1 : i2} : <>, <i2>
    %154 = andi %150, %153 {handshake.bb = 3 : ui32, handshake.name = "andi7"} : <i2>
    %155 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs14_0"} : <>
    %156 = constant %155 {handshake.bb = 3 : ui32, handshake.name = "constant_cs14_0", value = -1 : i2} : <>, <i2>
    %157 = cmpi eq, %154, %156 {handshake.bb = 3 : ui32, handshake.name = "cmpi8"} : <i2>
    %158 = buffer %142, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i32>
    %159 = select %145#2[%149#2, %158] {handshake.bb = 3 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %160 = select %145#1[%151, %143] {handshake.bb = 3 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %161 = buffer %157, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i1>
    %162 = andi %145#0, %161 {handshake.bb = 3 : ui32, handshake.name = "andi14"} : <i1>
    %163:3 = fork [3] %162 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i1>
    %164 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_1"} : <>
    %165 = constant %164 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_1", value = 1 : i32} : <>, <i32>
    %166 = shrsi %149#1, %165 {handshake.bb = 3 : ui32, handshake.name = "shrsi6"} : <i32>
    %167 = buffer %166, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i32>
    %168:3 = fork [3] %167 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %169 = trunci %168#0 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i32> to <i2>
    %170 = addi %41#1, %53 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %171 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs15_0"} : <>
    %172 = constant %171 {handshake.bb = 3 : ui32, handshake.name = "constant_cs15_0", value = -1 : i2} : <>, <i2>
    %173 = buffer %169, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i2>
    %174 = andi %173, %172 {handshake.bb = 3 : ui32, handshake.name = "andi8"} : <i2>
    %175 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs16_0"} : <>
    %176 = constant %175 {handshake.bb = 3 : ui32, handshake.name = "constant_cs16_0", value = -1 : i2} : <>, <i2>
    %177 = cmpi eq, %174, %176 {handshake.bb = 3 : ui32, handshake.name = "cmpi9"} : <i2>
    %178 = select %163#2[%168#2, %159] {handshake.bb = 3 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %179 = select %163#1[%170, %160] {handshake.bb = 3 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %180 = andi %163#0, %177 {handshake.bb = 3 : ui32, handshake.name = "andi15"} : <i1>
    %181:3 = fork [3] %180 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i1>
    %182 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_0"} : <>
    %183 = constant %182 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_0", value = 1 : i32} : <>, <i32>
    %184 = shrsi %168#1, %183 {handshake.bb = 3 : ui32, handshake.name = "shrsi7"} : <i32>
    %185:2 = fork [2] %184 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %186 = buffer %185#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i32>
    %187 = trunci %186 {handshake.bb = 3 : ui32, handshake.name = "trunci9"} : <i32> to <i2>
    %188 = addi %41#0, %55 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %189 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs17_0"} : <>
    %190 = constant %189 {handshake.bb = 3 : ui32, handshake.name = "constant_cs17_0", value = -1 : i2} : <>, <i2>
    %191 = andi %187, %190 {handshake.bb = 3 : ui32, handshake.name = "andi9"} : <i2>
    %192 = constant %43 {handshake.bb = 3 : ui32, handshake.name = "constant36", value = -1 : i2} : <>, <i2>
    %193 = buffer %191, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i2>
    %194 = cmpi eq, %193, %192 {handshake.bb = 3 : ui32, handshake.name = "cmpi10"} : <i2>
    %195 = select %181#2[%185#1, %178] {handshake.bb = 3 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %196 = select %181#1[%188, %179] {handshake.bb = 3 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %197 = andi %181#0, %194 {handshake.bb = 3 : ui32, handshake.name = "andi16"} : <i1>
    %198 = buffer %197, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <i1>
    %199:3 = fork [3] %198 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i1>
    %200 = buffer %195, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i32>
    %201 = buffer %200, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %199#2, %201 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %202 = buffer %196, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i32>
    %203 = buffer %202, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <i32>
    %204 = buffer %199#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer45"} : <i1>
    %trueResult_20, %falseResult_21 = cond_br %204, %203 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %205 = buffer %result_16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <>
    %206 = buffer %205, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <>
    %207 = buffer %199#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <i1>
    %trueResult_22, %falseResult_23 = cond_br %207, %206 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %208 = buffer %215#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer17"} : <i1>
    %209 = mux %208 [%falseResult_13, %falseResult_21] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %210 = buffer %falseResult_11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer14"} : <i32>
    %211 = buffer %215#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer18"} : <i1>
    %212 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer46"} : <i32>
    %213 = mux %211 [%210, %212] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result_24, %index_25 = control_merge [%falseResult_15, %falseResult_23]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %214 = buffer %index_25, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer16"} : <i1>
    %215:2 = fork [2] %214 {handshake.bb = 4 : ui32, handshake.name = "fork29"} : <i1>
    %216 = source {handshake.bb = 4 : ui32, handshake.name = "source12"} : <>
    %217 = constant %216 {handshake.bb = 4 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %218 = buffer %213, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer15"} : <i32>
    %219 = addi %218, %217 {handshake.bb = 4 : ui32, handshake.name = "addi8"} : <i32>
    %220 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %221 = constant %220 {handshake.bb = 5 : ui32, handshake.name = "constant21", value = 1 : i32} : <>, <i32>
    %222 = shrsi %trueResult_4, %221 {handshake.bb = 5 : ui32, handshake.name = "shrsi8"} : <i32>
    %223 = buffer %trueResult_6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer4"} : <i32>
    %224 = buffer %222, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer6"} : <i32>
    %225 = buffer %trueResult_8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer5"} : <>
    %226 = mux %233#0 [%209, %223] {handshake.bb = 6 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %227 = buffer %224, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer7"} : <i32>
    %228 = mux %233#1 [%219, %227] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %229:2 = fork [2] %228 {handshake.bb = 6 : ui32, handshake.name = "fork30"} : <i32>
    %230 = buffer %225, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer8"} : <>
    %231 = buffer %result_24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer19"} : <>
    %232 = buffer %231, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer20"} : <>
    %result_26, %index_27 = control_merge [%232, %230]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %233:2 = fork [2] %index_27 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i1>
    %234 = source {handshake.bb = 6 : ui32, handshake.name = "source_cs18_1"} : <>
    %235 = constant %234 {handshake.bb = 6 : ui32, handshake.name = "constant_cs18_1", value = 1 : i32} : <>, <i32>
    %236 = addi %226, %235 {handshake.bb = 6 : ui32, handshake.name = "addi9"} : <i32>
    %237 = source {handshake.bb = 6 : ui32, handshake.name = "source_cs18_0"} : <>
    %238 = constant %237 {handshake.bb = 6 : ui32, handshake.name = "constant_cs18_0", value = 1 : i32} : <>, <i32>
    %239 = cmpi sgt, %229#1, %238 {handshake.bb = 6 : ui32, handshake.name = "cmpi11"} : <i32>
    %240:3 = fork [3] %239 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %240#2, %229#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink3"} : <i32>
    %241 = buffer %236, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer10"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %240#1, %241 {handshake.bb = 6 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %242 = buffer %result_26, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer9"} : <>
    %trueResult_32, %falseResult_33 = cond_br %240#0, %242 {handshake.bb = 6 : ui32, handshake.name = "cond_br19"} : <i1>, <>
    %243 = mux %index_35 [%7, %falseResult_31] {handshake.bb = 7 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_34, %index_35 = control_merge [%falseResult_3, %falseResult_33]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>] to <>, <i1>
    sink %result_34 {handshake.name = "sink4"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %243, %0#1 : <i32>, <>
  }
}

