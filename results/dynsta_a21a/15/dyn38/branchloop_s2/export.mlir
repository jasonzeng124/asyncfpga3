module {
  handshake.func @branchloop(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], resNames = ["out0", "end"]} {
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
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %12:2 = fork [2] %11 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %13 = trunci %12#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %14 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %15 = mux %16#1 [%8, %trueResult_30] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%trueResult_2, %trueResult_32]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %16:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %19 = andi %13, %14 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %20 = constant %17 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %21 = cmpi eq, %19, %20 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %22:3 = fork [3] %21 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %22#0, %12#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %23 = buffer %15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %24 = buffer %23, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %22#1, %24 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %25 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <>
    %26 = buffer %25, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %trueResult_8, %falseResult_9 = cond_br %22#2, %26 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %27 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %28 = buffer %27, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i32>
    %29:2 = fork [2] %28 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %30 = trunci %29#0 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i32> to <i2>
    %31 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %32 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs0_0"} : <>
    %33 = constant %32 {handshake.bb = 2 : ui32, handshake.name = "constant_cs0_0", value = -1 : i2} : <>, <i2>
    %34 = andi %30, %33 {handshake.bb = 2 : ui32, handshake.name = "andi1"} : <i2>
    %35 = constant %31 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = -1 : i2} : <>, <i2>
    %36 = cmpi eq, %34, %35 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i2>
    %37:3 = fork [3] %36 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %trueResult_10, %falseResult_11 = cond_br %37#0, %29#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %38 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %37#1, %39 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %40 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <>
    %trueResult_14, %falseResult_15 = cond_br %37#2, %41 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %42 = mux %47#0 [%trueResult_10, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %43 = mux %47#1 [%trueResult_12, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %46:8 = fork [8] %45 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i32>
    %result_16, %index_17 = control_merge [%trueResult_14, %trueResult_22]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %47:2 = fork [2] %index_17 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i1>
    %48 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %49 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %50 = constant %49 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 2 : i32} : <>, <i32>
    %51 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %52 = constant %51 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 4 : i32} : <>, <i32>
    %53 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %54 = constant %53 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 5 : i32} : <>, <i32>
    %55 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %56 = constant %55 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 6 : i32} : <>, <i32>
    %57 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %58 = constant %57 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 7 : i32} : <>, <i32>
    %59 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %60 = constant %59 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 8 : i32} : <>, <i32>
    %61 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_8"} : <>
    %62 = constant %61 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_8", value = 1 : i32} : <>, <i32>
    %63 = buffer %42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %64 = buffer %63, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %65 = shrsi %64, %62 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %66:3 = fork [3] %65 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %67 = trunci %66#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %68 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_7"} : <>
    %69 = constant %68 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_7", value = 1 : i32} : <>, <i32>
    %70 = addi %46#7, %69 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i32>
    %71 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs3_0"} : <>
    %72 = constant %71 {handshake.bb = 3 : ui32, handshake.name = "constant_cs3_0", value = -1 : i2} : <>, <i2>
    %73 = andi %67, %72 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i2>
    %74 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs4_0"} : <>
    %75 = constant %74 {handshake.bb = 3 : ui32, handshake.name = "constant_cs4_0", value = -1 : i2} : <>, <i2>
    %76 = cmpi eq, %73, %75 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i2>
    %77:3 = fork [3] %76 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i1>
    %78 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_6"} : <>
    %79 = constant %78 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_6", value = 1 : i32} : <>, <i32>
    %80 = shrsi %66#2, %79 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %81:3 = fork [3] %80 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %82 = trunci %81#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i2>
    %83 = addi %46#6, %50 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %84 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs5_0"} : <>
    %85 = constant %84 {handshake.bb = 3 : ui32, handshake.name = "constant_cs5_0", value = -1 : i2} : <>, <i2>
    %86 = andi %82, %85 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i2>
    %87 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs6_0"} : <>
    %88 = constant %87 {handshake.bb = 3 : ui32, handshake.name = "constant_cs6_0", value = -1 : i2} : <>, <i2>
    %89 = cmpi eq, %86, %88 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i2>
    %90 = select %77#0[%81#2, %66#1] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %91 = select %77#1[%83, %70] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %92 = andi %77#2, %89 {handshake.bb = 3 : ui32, handshake.name = "andi10"} : <i1>
    %93:3 = fork [3] %92 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %94 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_5"} : <>
    %95 = constant %94 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_5", value = 1 : i32} : <>, <i32>
    %96 = shrsi %81#1, %95 {handshake.bb = 3 : ui32, handshake.name = "shrsi2"} : <i32>
    %97:3 = fork [3] %96 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %98 = trunci %97#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %99 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs1_0"} : <>
    %100 = constant %99 {handshake.bb = 3 : ui32, handshake.name = "constant_cs1_0", value = 3 : i32} : <>, <i32>
    %101 = addi %46#5, %100 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %102 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs7_0"} : <>
    %103 = constant %102 {handshake.bb = 3 : ui32, handshake.name = "constant_cs7_0", value = -1 : i2} : <>, <i2>
    %104 = andi %98, %103 {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i2>
    %105 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs8_0"} : <>
    %106 = constant %105 {handshake.bb = 3 : ui32, handshake.name = "constant_cs8_0", value = -1 : i2} : <>, <i2>
    %107 = cmpi eq, %104, %106 {handshake.bb = 3 : ui32, handshake.name = "cmpi5"} : <i2>
    %108 = select %93#2[%97#2, %90] {handshake.bb = 3 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %109 = select %93#1[%101, %91] {handshake.bb = 3 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %110 = andi %93#0, %107 {handshake.bb = 3 : ui32, handshake.name = "andi11"} : <i1>
    %111:3 = fork [3] %110 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i1>
    %112 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_4"} : <>
    %113 = constant %112 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_4", value = 1 : i32} : <>, <i32>
    %114 = shrsi %97#1, %113 {handshake.bb = 3 : ui32, handshake.name = "shrsi3"} : <i32>
    %115:3 = fork [3] %114 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %116 = trunci %115#0 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i32> to <i2>
    %117 = addi %46#4, %52 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %118 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs9_0"} : <>
    %119 = constant %118 {handshake.bb = 3 : ui32, handshake.name = "constant_cs9_0", value = -1 : i2} : <>, <i2>
    %120 = andi %116, %119 {handshake.bb = 3 : ui32, handshake.name = "andi5"} : <i2>
    %121 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs10_0"} : <>
    %122 = constant %121 {handshake.bb = 3 : ui32, handshake.name = "constant_cs10_0", value = -1 : i2} : <>, <i2>
    %123 = cmpi eq, %120, %122 {handshake.bb = 3 : ui32, handshake.name = "cmpi6"} : <i2>
    %124 = select %111#2[%115#2, %108] {handshake.bb = 3 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %125 = select %111#1[%117, %109] {handshake.bb = 3 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %126 = andi %111#0, %123 {handshake.bb = 3 : ui32, handshake.name = "andi12"} : <i1>
    %127:3 = fork [3] %126 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %128 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_3"} : <>
    %129 = constant %128 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_3", value = 1 : i32} : <>, <i32>
    %130 = shrsi %115#1, %129 {handshake.bb = 3 : ui32, handshake.name = "shrsi4"} : <i32>
    %131:3 = fork [3] %130 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %132 = trunci %131#0 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i32> to <i2>
    %133 = addi %46#3, %54 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %134 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs11_0"} : <>
    %135 = constant %134 {handshake.bb = 3 : ui32, handshake.name = "constant_cs11_0", value = -1 : i2} : <>, <i2>
    %136 = andi %132, %135 {handshake.bb = 3 : ui32, handshake.name = "andi6"} : <i2>
    %137 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs12_0"} : <>
    %138 = constant %137 {handshake.bb = 3 : ui32, handshake.name = "constant_cs12_0", value = -1 : i2} : <>, <i2>
    %139 = cmpi eq, %136, %138 {handshake.bb = 3 : ui32, handshake.name = "cmpi7"} : <i2>
    %140 = select %127#2[%131#2, %124] {handshake.bb = 3 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %141 = select %127#1[%133, %125] {handshake.bb = 3 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %142 = andi %127#0, %139 {handshake.bb = 3 : ui32, handshake.name = "andi13"} : <i1>
    %143:3 = fork [3] %142 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i1>
    %144 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_2"} : <>
    %145 = constant %144 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_2", value = 1 : i32} : <>, <i32>
    %146 = shrsi %131#1, %145 {handshake.bb = 3 : ui32, handshake.name = "shrsi5"} : <i32>
    %147:3 = fork [3] %146 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %148 = trunci %147#0 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i32> to <i2>
    %149 = addi %46#2, %56 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %150 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs13_0"} : <>
    %151 = constant %150 {handshake.bb = 3 : ui32, handshake.name = "constant_cs13_0", value = -1 : i2} : <>, <i2>
    %152 = andi %148, %151 {handshake.bb = 3 : ui32, handshake.name = "andi7"} : <i2>
    %153 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs14_0"} : <>
    %154 = constant %153 {handshake.bb = 3 : ui32, handshake.name = "constant_cs14_0", value = -1 : i2} : <>, <i2>
    %155 = cmpi eq, %152, %154 {handshake.bb = 3 : ui32, handshake.name = "cmpi8"} : <i2>
    %156 = select %143#2[%147#2, %140] {handshake.bb = 3 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %157 = select %143#1[%149, %141] {handshake.bb = 3 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %158 = andi %143#0, %155 {handshake.bb = 3 : ui32, handshake.name = "andi14"} : <i1>
    %159:3 = fork [3] %158 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i1>
    %160 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_1"} : <>
    %161 = constant %160 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_1", value = 1 : i32} : <>, <i32>
    %162 = shrsi %147#1, %161 {handshake.bb = 3 : ui32, handshake.name = "shrsi6"} : <i32>
    %163:3 = fork [3] %162 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %164 = trunci %163#0 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i32> to <i2>
    %165 = addi %46#1, %58 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %166 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs15_0"} : <>
    %167 = constant %166 {handshake.bb = 3 : ui32, handshake.name = "constant_cs15_0", value = -1 : i2} : <>, <i2>
    %168 = andi %164, %167 {handshake.bb = 3 : ui32, handshake.name = "andi8"} : <i2>
    %169 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs16_0"} : <>
    %170 = constant %169 {handshake.bb = 3 : ui32, handshake.name = "constant_cs16_0", value = -1 : i2} : <>, <i2>
    %171 = cmpi eq, %168, %170 {handshake.bb = 3 : ui32, handshake.name = "cmpi9"} : <i2>
    %172 = select %159#2[%163#2, %156] {handshake.bb = 3 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %173 = select %159#1[%165, %157] {handshake.bb = 3 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %174 = andi %159#0, %171 {handshake.bb = 3 : ui32, handshake.name = "andi15"} : <i1>
    %175:3 = fork [3] %174 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i1>
    %176 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_0"} : <>
    %177 = constant %176 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_0", value = 1 : i32} : <>, <i32>
    %178 = shrsi %163#1, %177 {handshake.bb = 3 : ui32, handshake.name = "shrsi7"} : <i32>
    %179:2 = fork [2] %178 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %180 = trunci %179#0 {handshake.bb = 3 : ui32, handshake.name = "trunci9"} : <i32> to <i2>
    %181 = addi %46#0, %60 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %182 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs17_0"} : <>
    %183 = constant %182 {handshake.bb = 3 : ui32, handshake.name = "constant_cs17_0", value = -1 : i2} : <>, <i2>
    %184 = andi %180, %183 {handshake.bb = 3 : ui32, handshake.name = "andi9"} : <i2>
    %185 = constant %48 {handshake.bb = 3 : ui32, handshake.name = "constant36", value = -1 : i2} : <>, <i2>
    %186 = cmpi eq, %184, %185 {handshake.bb = 3 : ui32, handshake.name = "cmpi10"} : <i2>
    %187 = select %175#2[%179#1, %172] {handshake.bb = 3 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %188 = select %175#1[%181, %173] {handshake.bb = 3 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %189 = andi %175#0, %186 {handshake.bb = 3 : ui32, handshake.name = "andi16"} : <i1>
    %190:3 = fork [3] %189 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %190#2, %187 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_20, %falseResult_21 = cond_br %190#1, %188 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %191 = buffer %result_16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <>
    %192 = buffer %191, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <>
    %trueResult_22, %falseResult_23 = cond_br %190#0, %192 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %193 = mux %195#0 [%falseResult_13, %falseResult_21] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %194 = mux %195#1 [%falseResult_11, %falseResult_19] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result_24, %index_25 = control_merge [%falseResult_15, %falseResult_23]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %195:2 = fork [2] %index_25 {handshake.bb = 4 : ui32, handshake.name = "fork29"} : <i1>
    %196 = source {handshake.bb = 4 : ui32, handshake.name = "source12"} : <>
    %197 = constant %196 {handshake.bb = 4 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %198 = buffer %194, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer20"} : <i32>
    %199 = buffer %198, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer21"} : <i32>
    %200 = addi %199, %197 {handshake.bb = 4 : ui32, handshake.name = "addi8"} : <i32>
    %201 = buffer %193, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer18"} : <i32>
    %202 = buffer %201, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer19"} : <i32>
    %203 = buffer %result_24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer22"} : <>
    %204 = buffer %203, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer23"} : <>
    %205 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %206 = constant %205 {handshake.bb = 5 : ui32, handshake.name = "constant21", value = 1 : i32} : <>, <i32>
    %207 = buffer %trueResult_4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer24"} : <i32>
    %208 = buffer %207, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer25"} : <i32>
    %209 = shrsi %208, %206 {handshake.bb = 5 : ui32, handshake.name = "shrsi8"} : <i32>
    %210 = buffer %trueResult_6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer26"} : <i32>
    %211 = buffer %210, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer27"} : <i32>
    %212 = buffer %trueResult_8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer28"} : <>
    %213 = buffer %212, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer29"} : <>
    %214 = mux %219#0 [%202, %211] {handshake.bb = 6 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %215 = mux %219#1 [%200, %209] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %216 = buffer %215, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer32"} : <i32>
    %217 = buffer %216, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer33"} : <i32>
    %218:2 = fork [2] %217 {handshake.bb = 6 : ui32, handshake.name = "fork30"} : <i32>
    %result_26, %index_27 = control_merge [%204, %213]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %219:2 = fork [2] %index_27 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i1>
    %220 = source {handshake.bb = 6 : ui32, handshake.name = "source_cs18_1"} : <>
    %221 = constant %220 {handshake.bb = 6 : ui32, handshake.name = "constant_cs18_1", value = 1 : i32} : <>, <i32>
    %222 = buffer %214, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer30"} : <i32>
    %223 = buffer %222, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer31"} : <i32>
    %224 = addi %223, %221 {handshake.bb = 6 : ui32, handshake.name = "addi9"} : <i32>
    %225 = source {handshake.bb = 6 : ui32, handshake.name = "source_cs18_0"} : <>
    %226 = constant %225 {handshake.bb = 6 : ui32, handshake.name = "constant_cs18_0", value = 1 : i32} : <>, <i32>
    %227 = cmpi sgt, %218#1, %226 {handshake.bb = 6 : ui32, handshake.name = "cmpi11"} : <i32>
    %228:3 = fork [3] %227 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %228#2, %218#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink3"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %228#1, %224 {handshake.bb = 6 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %229 = buffer %result_26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer34"} : <>
    %230 = buffer %229, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer35"} : <>
    %trueResult_32, %falseResult_33 = cond_br %228#0, %230 {handshake.bb = 6 : ui32, handshake.name = "cond_br19"} : <i1>, <>
    %231 = mux %index_35 [%7, %falseResult_31] {handshake.bb = 7 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_34, %index_35 = control_merge [%falseResult_3, %falseResult_33]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>] to <>, <i1>
    %232 = buffer %result_34, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.name = "buffer38"} : <>
    %233 = buffer %232, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.name = "buffer39"} : <>
    sink %233 {handshake.name = "sink4"} : <>
    %234 = buffer %231, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer36"} : <i32>
    %235 = buffer %234, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer37"} : <i32>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %235, %0#1 : <i32>, <>
  }
}

