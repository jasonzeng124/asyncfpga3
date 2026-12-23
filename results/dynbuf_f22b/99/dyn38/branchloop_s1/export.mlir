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
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %11:2 = fork [2] %10 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %12 = trunci %11#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %13 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %14 = mux %16#1 [%8, %trueResult_30] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %15 = buffer %trueResult_32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %result, %index = control_merge [%trueResult_2, %15]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %16:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %19 = andi %12, %13 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %20 = constant %17 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %21 = cmpi eq, %19, %20 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %22:3 = fork [3] %21 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %22#0, %11#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %22#1, %14 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %22#2, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %23:2 = fork [2] %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %24 = trunci %23#0 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i32> to <i2>
    %25 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %26 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs0_0"} : <>
    %27 = constant %26 {handshake.bb = 2 : ui32, handshake.name = "constant_cs0_0", value = -1 : i2} : <>, <i2>
    %28 = andi %24, %27 {handshake.bb = 2 : ui32, handshake.name = "andi1"} : <i2>
    %29 = constant %25 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = -1 : i2} : <>, <i2>
    %30 = cmpi eq, %28, %29 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i2>
    %31:3 = fork [3] %30 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %trueResult_10, %falseResult_11 = cond_br %31#0, %23#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %31#1, %falseResult_7 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_14, %falseResult_15 = cond_br %31#2, %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %32 = buffer %trueResult_18, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %33 = mux %39#0 [%trueResult_10, %32] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %34 = mux %39#1 [%trueResult_12, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %36 = buffer %35, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %37:8 = fork [8] %36 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i32>
    %result_16, %index_17 = control_merge [%trueResult_14, %trueResult_22]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %38 = buffer %index_17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i1>
    %39:2 = fork [2] %38 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i1>
    %40 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %41 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %42 = constant %41 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 2 : i32} : <>, <i32>
    %43 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %44 = constant %43 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 4 : i32} : <>, <i32>
    %45 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %46 = constant %45 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 5 : i32} : <>, <i32>
    %47 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %48 = constant %47 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 6 : i32} : <>, <i32>
    %49 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %50 = constant %49 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 7 : i32} : <>, <i32>
    %51 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %52 = constant %51 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 8 : i32} : <>, <i32>
    %53 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_8"} : <>
    %54 = constant %53 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_8", value = 1 : i32} : <>, <i32>
    %55 = buffer %33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %56 = shrsi %55, %54 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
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
    %74 = addi %37#6, %42 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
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
    %108 = addi %37#4, %44 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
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
    %124 = addi %37#3, %46 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %125 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs11_0"} : <>
    %126 = constant %125 {handshake.bb = 3 : ui32, handshake.name = "constant_cs11_0", value = -1 : i2} : <>, <i2>
    %127 = andi %123, %126 {handshake.bb = 3 : ui32, handshake.name = "andi6"} : <i2>
    %128 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs12_0"} : <>
    %129 = constant %128 {handshake.bb = 3 : ui32, handshake.name = "constant_cs12_0", value = -1 : i2} : <>, <i2>
    %130 = cmpi eq, %127, %129 {handshake.bb = 3 : ui32, handshake.name = "cmpi7"} : <i2>
    %131 = select %118#2[%122#2, %115] {handshake.bb = 3 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %132 = select %118#1[%124, %116] {handshake.bb = 3 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %133 = andi %118#0, %130 {handshake.bb = 3 : ui32, handshake.name = "andi13"} : <i1>
    %134:3 = fork [3] %133 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i1>
    %135 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_2"} : <>
    %136 = constant %135 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_2", value = 1 : i32} : <>, <i32>
    %137 = shrsi %122#1, %136 {handshake.bb = 3 : ui32, handshake.name = "shrsi5"} : <i32>
    %138:3 = fork [3] %137 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %139 = trunci %138#0 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i32> to <i2>
    %140 = addi %37#2, %48 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %141 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs13_0"} : <>
    %142 = constant %141 {handshake.bb = 3 : ui32, handshake.name = "constant_cs13_0", value = -1 : i2} : <>, <i2>
    %143 = andi %139, %142 {handshake.bb = 3 : ui32, handshake.name = "andi7"} : <i2>
    %144 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs14_0"} : <>
    %145 = constant %144 {handshake.bb = 3 : ui32, handshake.name = "constant_cs14_0", value = -1 : i2} : <>, <i2>
    %146 = cmpi eq, %143, %145 {handshake.bb = 3 : ui32, handshake.name = "cmpi8"} : <i2>
    %147 = select %134#2[%138#2, %131] {handshake.bb = 3 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %148 = select %134#1[%140, %132] {handshake.bb = 3 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %149 = andi %134#0, %146 {handshake.bb = 3 : ui32, handshake.name = "andi14"} : <i1>
    %150:3 = fork [3] %149 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i1>
    %151 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_1"} : <>
    %152 = constant %151 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_1", value = 1 : i32} : <>, <i32>
    %153 = shrsi %138#1, %152 {handshake.bb = 3 : ui32, handshake.name = "shrsi6"} : <i32>
    %154:3 = fork [3] %153 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %155 = trunci %154#0 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i32> to <i2>
    %156 = addi %37#1, %50 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %157 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs15_0"} : <>
    %158 = constant %157 {handshake.bb = 3 : ui32, handshake.name = "constant_cs15_0", value = -1 : i2} : <>, <i2>
    %159 = andi %155, %158 {handshake.bb = 3 : ui32, handshake.name = "andi8"} : <i2>
    %160 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs16_0"} : <>
    %161 = constant %160 {handshake.bb = 3 : ui32, handshake.name = "constant_cs16_0", value = -1 : i2} : <>, <i2>
    %162 = cmpi eq, %159, %161 {handshake.bb = 3 : ui32, handshake.name = "cmpi9"} : <i2>
    %163 = select %150#2[%154#2, %147] {handshake.bb = 3 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %164 = select %150#1[%156, %148] {handshake.bb = 3 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %165 = andi %150#0, %162 {handshake.bb = 3 : ui32, handshake.name = "andi15"} : <i1>
    %166:3 = fork [3] %165 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i1>
    %167 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_0"} : <>
    %168 = constant %167 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_0", value = 1 : i32} : <>, <i32>
    %169 = shrsi %154#1, %168 {handshake.bb = 3 : ui32, handshake.name = "shrsi7"} : <i32>
    %170:2 = fork [2] %169 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %171 = trunci %170#0 {handshake.bb = 3 : ui32, handshake.name = "trunci9"} : <i32> to <i2>
    %172 = addi %37#0, %52 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %173 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs17_0"} : <>
    %174 = constant %173 {handshake.bb = 3 : ui32, handshake.name = "constant_cs17_0", value = -1 : i2} : <>, <i2>
    %175 = andi %171, %174 {handshake.bb = 3 : ui32, handshake.name = "andi9"} : <i2>
    %176 = constant %40 {handshake.bb = 3 : ui32, handshake.name = "constant36", value = -1 : i2} : <>, <i2>
    %177 = cmpi eq, %175, %176 {handshake.bb = 3 : ui32, handshake.name = "cmpi10"} : <i2>
    %178 = select %166#2[%170#1, %163] {handshake.bb = 3 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %179 = select %166#1[%172, %164] {handshake.bb = 3 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %180 = andi %166#0, %177 {handshake.bb = 3 : ui32, handshake.name = "andi16"} : <i1>
    %181:3 = fork [3] %180 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %181#2, %178 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_20, %falseResult_21 = cond_br %181#1, %179 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %182 = buffer %result_16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <>
    %183 = buffer %182, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <>
    %trueResult_22, %falseResult_23 = cond_br %181#0, %183 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %184 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer8"} : <i32>
    %185 = buffer %184, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer9"} : <i32>
    %186 = mux %190#0 [%185, %falseResult_21] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %187 = buffer %falseResult_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer7"} : <i32>
    %188 = mux %190#1 [%187, %falseResult_19] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %189 = buffer %falseResult_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer10"} : <>
    %result_24, %index_25 = control_merge [%189, %falseResult_23]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %190:2 = fork [2] %index_25 {handshake.bb = 4 : ui32, handshake.name = "fork29"} : <i1>
    %191 = source {handshake.bb = 4 : ui32, handshake.name = "source12"} : <>
    %192 = constant %191 {handshake.bb = 4 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %193 = addi %188, %192 {handshake.bb = 4 : ui32, handshake.name = "addi8"} : <i32>
    %194 = buffer %trueResult_6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer1"} : <i32>
    %195 = buffer %194, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer2"} : <i32>
    %196 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %197 = constant %196 {handshake.bb = 5 : ui32, handshake.name = "constant21", value = 1 : i32} : <>, <i32>
    %198 = shrsi %trueResult_4, %197 {handshake.bb = 5 : ui32, handshake.name = "shrsi8"} : <i32>
    %199 = buffer %trueResult_8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer3"} : <>
    %200 = buffer %199, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer4"} : <>
    %201 = mux %205#0 [%186, %195] {handshake.bb = 6 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %202 = buffer %198, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer5"} : <i32>
    %203 = mux %205#1 [%193, %202] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %204:2 = fork [2] %203 {handshake.bb = 6 : ui32, handshake.name = "fork30"} : <i32>
    %result_26, %index_27 = control_merge [%result_24, %200]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %205:2 = fork [2] %index_27 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i1>
    %206 = source {handshake.bb = 6 : ui32, handshake.name = "source_cs18_1"} : <>
    %207 = constant %206 {handshake.bb = 6 : ui32, handshake.name = "constant_cs18_1", value = 1 : i32} : <>, <i32>
    %208 = addi %201, %207 {handshake.bb = 6 : ui32, handshake.name = "addi9"} : <i32>
    %209 = source {handshake.bb = 6 : ui32, handshake.name = "source_cs18_0"} : <>
    %210 = constant %209 {handshake.bb = 6 : ui32, handshake.name = "constant_cs18_0", value = 1 : i32} : <>, <i32>
    %211 = cmpi sgt, %204#1, %210 {handshake.bb = 6 : ui32, handshake.name = "cmpi11"} : <i32>
    %212:3 = fork [3] %211 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %212#2, %204#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink3"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %212#1, %208 {handshake.bb = 6 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %trueResult_32, %falseResult_33 = cond_br %212#0, %result_26 {handshake.bb = 6 : ui32, handshake.name = "cond_br19"} : <i1>, <>
    %213 = mux %index_35 [%7, %falseResult_31] {handshake.bb = 7 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_34, %index_35 = control_merge [%falseResult_3, %falseResult_33]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>] to <>, <i1>
    sink %result_34 {handshake.name = "sink4"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %213, %0#1 : <i32>, <>
  }
}

