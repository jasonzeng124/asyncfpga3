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
    %32 = constant %28 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = -1 : i2} : <>, <i2>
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
    %40:8 = fork [8] %39 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i32>
    %41 = buffer %trueResult_22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <>
    %result_16, %index_17 = control_merge [%trueResult_14, %41]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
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
    %58 = buffer %36, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i32>
    %59 = shrsi %58, %57 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %60:3 = fork [3] %59 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %61 = trunci %60#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %62 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_7"} : <>
    %63 = constant %62 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_7", value = 1 : i32} : <>, <i32>
    %64 = addi %40#7, %63 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i32>
    %65 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs3_0"} : <>
    %66 = constant %65 {handshake.bb = 3 : ui32, handshake.name = "constant_cs3_0", value = -1 : i2} : <>, <i2>
    %67 = andi %61, %66 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i2>
    %68 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs4_0"} : <>
    %69 = constant %68 {handshake.bb = 3 : ui32, handshake.name = "constant_cs4_0", value = -1 : i2} : <>, <i2>
    %70 = cmpi eq, %67, %69 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i2>
    %71:3 = fork [3] %70 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i1>
    %72 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_6"} : <>
    %73 = constant %72 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_6", value = 1 : i32} : <>, <i32>
    %74 = shrsi %60#2, %73 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %75:3 = fork [3] %74 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %76 = trunci %75#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i2>
    %77 = addi %40#6, %45 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %78 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs5_0"} : <>
    %79 = constant %78 {handshake.bb = 3 : ui32, handshake.name = "constant_cs5_0", value = -1 : i2} : <>, <i2>
    %80 = andi %76, %79 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i2>
    %81 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs6_0"} : <>
    %82 = constant %81 {handshake.bb = 3 : ui32, handshake.name = "constant_cs6_0", value = -1 : i2} : <>, <i2>
    %83 = cmpi eq, %80, %82 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i2>
    %84 = select %71#0[%75#2, %60#1] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %85 = select %71#1[%77, %64] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %86 = andi %71#2, %83 {handshake.bb = 3 : ui32, handshake.name = "andi10"} : <i1>
    %87:3 = fork [3] %86 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %88 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_5"} : <>
    %89 = constant %88 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_5", value = 1 : i32} : <>, <i32>
    %90 = shrsi %75#1, %89 {handshake.bb = 3 : ui32, handshake.name = "shrsi2"} : <i32>
    %91:3 = fork [3] %90 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %92 = trunci %91#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %93 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs1_0"} : <>
    %94 = constant %93 {handshake.bb = 3 : ui32, handshake.name = "constant_cs1_0", value = 3 : i32} : <>, <i32>
    %95 = addi %40#5, %94 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %96 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs7_0"} : <>
    %97 = constant %96 {handshake.bb = 3 : ui32, handshake.name = "constant_cs7_0", value = -1 : i2} : <>, <i2>
    %98 = andi %92, %97 {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i2>
    %99 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs8_0"} : <>
    %100 = constant %99 {handshake.bb = 3 : ui32, handshake.name = "constant_cs8_0", value = -1 : i2} : <>, <i2>
    %101 = cmpi eq, %98, %100 {handshake.bb = 3 : ui32, handshake.name = "cmpi5"} : <i2>
    %102 = select %87#2[%91#2, %84] {handshake.bb = 3 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %103 = select %87#1[%95, %85] {handshake.bb = 3 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %104 = andi %87#0, %101 {handshake.bb = 3 : ui32, handshake.name = "andi11"} : <i1>
    %105:3 = fork [3] %104 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i1>
    %106 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_4"} : <>
    %107 = constant %106 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_4", value = 1 : i32} : <>, <i32>
    %108 = shrsi %91#1, %107 {handshake.bb = 3 : ui32, handshake.name = "shrsi3"} : <i32>
    %109:3 = fork [3] %108 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %110 = trunci %109#0 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i32> to <i2>
    %111 = addi %40#4, %47 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %112 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs9_0"} : <>
    %113 = constant %112 {handshake.bb = 3 : ui32, handshake.name = "constant_cs9_0", value = -1 : i2} : <>, <i2>
    %114 = andi %110, %113 {handshake.bb = 3 : ui32, handshake.name = "andi5"} : <i2>
    %115 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs10_0"} : <>
    %116 = constant %115 {handshake.bb = 3 : ui32, handshake.name = "constant_cs10_0", value = -1 : i2} : <>, <i2>
    %117 = cmpi eq, %114, %116 {handshake.bb = 3 : ui32, handshake.name = "cmpi6"} : <i2>
    %118 = select %105#2[%109#2, %102] {handshake.bb = 3 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %119 = select %105#1[%111, %103] {handshake.bb = 3 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %120 = andi %105#0, %117 {handshake.bb = 3 : ui32, handshake.name = "andi12"} : <i1>
    %121:3 = fork [3] %120 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %122 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_3"} : <>
    %123 = constant %122 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_3", value = 1 : i32} : <>, <i32>
    %124 = shrsi %109#1, %123 {handshake.bb = 3 : ui32, handshake.name = "shrsi4"} : <i32>
    %125:3 = fork [3] %124 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %126 = trunci %125#0 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i32> to <i2>
    %127 = addi %40#3, %49 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %128 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs11_0"} : <>
    %129 = constant %128 {handshake.bb = 3 : ui32, handshake.name = "constant_cs11_0", value = -1 : i2} : <>, <i2>
    %130 = andi %126, %129 {handshake.bb = 3 : ui32, handshake.name = "andi6"} : <i2>
    %131 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs12_0"} : <>
    %132 = constant %131 {handshake.bb = 3 : ui32, handshake.name = "constant_cs12_0", value = -1 : i2} : <>, <i2>
    %133 = cmpi eq, %130, %132 {handshake.bb = 3 : ui32, handshake.name = "cmpi7"} : <i2>
    %134 = select %121#2[%125#2, %118] {handshake.bb = 3 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %135 = select %121#1[%127, %119] {handshake.bb = 3 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %136 = andi %121#0, %133 {handshake.bb = 3 : ui32, handshake.name = "andi13"} : <i1>
    %137:3 = fork [3] %136 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i1>
    %138 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_2"} : <>
    %139 = constant %138 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_2", value = 1 : i32} : <>, <i32>
    %140 = shrsi %125#1, %139 {handshake.bb = 3 : ui32, handshake.name = "shrsi5"} : <i32>
    %141:3 = fork [3] %140 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %142 = trunci %141#0 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i32> to <i2>
    %143 = addi %40#2, %51 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %144 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs13_0"} : <>
    %145 = constant %144 {handshake.bb = 3 : ui32, handshake.name = "constant_cs13_0", value = -1 : i2} : <>, <i2>
    %146 = andi %142, %145 {handshake.bb = 3 : ui32, handshake.name = "andi7"} : <i2>
    %147 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs14_0"} : <>
    %148 = constant %147 {handshake.bb = 3 : ui32, handshake.name = "constant_cs14_0", value = -1 : i2} : <>, <i2>
    %149 = cmpi eq, %146, %148 {handshake.bb = 3 : ui32, handshake.name = "cmpi8"} : <i2>
    %150 = select %137#2[%141#2, %134] {handshake.bb = 3 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %151 = select %137#1[%143, %135] {handshake.bb = 3 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %152 = andi %137#0, %149 {handshake.bb = 3 : ui32, handshake.name = "andi14"} : <i1>
    %153:3 = fork [3] %152 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i1>
    %154 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_1"} : <>
    %155 = constant %154 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_1", value = 1 : i32} : <>, <i32>
    %156 = shrsi %141#1, %155 {handshake.bb = 3 : ui32, handshake.name = "shrsi6"} : <i32>
    %157:3 = fork [3] %156 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %158 = trunci %157#0 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i32> to <i2>
    %159 = addi %40#1, %53 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %160 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs15_0"} : <>
    %161 = constant %160 {handshake.bb = 3 : ui32, handshake.name = "constant_cs15_0", value = -1 : i2} : <>, <i2>
    %162 = andi %158, %161 {handshake.bb = 3 : ui32, handshake.name = "andi8"} : <i2>
    %163 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs16_0"} : <>
    %164 = constant %163 {handshake.bb = 3 : ui32, handshake.name = "constant_cs16_0", value = -1 : i2} : <>, <i2>
    %165 = cmpi eq, %162, %164 {handshake.bb = 3 : ui32, handshake.name = "cmpi9"} : <i2>
    %166 = select %153#2[%157#2, %150] {handshake.bb = 3 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %167 = select %153#1[%159, %151] {handshake.bb = 3 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %168 = andi %153#0, %165 {handshake.bb = 3 : ui32, handshake.name = "andi15"} : <i1>
    %169:3 = fork [3] %168 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i1>
    %170 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_0"} : <>
    %171 = constant %170 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_0", value = 1 : i32} : <>, <i32>
    %172 = shrsi %157#1, %171 {handshake.bb = 3 : ui32, handshake.name = "shrsi7"} : <i32>
    %173:2 = fork [2] %172 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %174 = trunci %173#0 {handshake.bb = 3 : ui32, handshake.name = "trunci9"} : <i32> to <i2>
    %175 = addi %40#0, %55 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %176 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs17_0"} : <>
    %177 = constant %176 {handshake.bb = 3 : ui32, handshake.name = "constant_cs17_0", value = -1 : i2} : <>, <i2>
    %178 = andi %174, %177 {handshake.bb = 3 : ui32, handshake.name = "andi9"} : <i2>
    %179 = constant %43 {handshake.bb = 3 : ui32, handshake.name = "constant36", value = -1 : i2} : <>, <i2>
    %180 = cmpi eq, %178, %179 {handshake.bb = 3 : ui32, handshake.name = "cmpi10"} : <i2>
    %181 = select %169#2[%173#1, %166] {handshake.bb = 3 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %182 = select %169#1[%175, %167] {handshake.bb = 3 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %183 = andi %169#0, %180 {handshake.bb = 3 : ui32, handshake.name = "andi16"} : <i1>
    %184:3 = fork [3] %183 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %184#2, %181 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_20, %falseResult_21 = cond_br %184#1, %182 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %trueResult_22, %falseResult_23 = cond_br %184#0, %result_16 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %185 = mux %187#0 [%falseResult_13, %falseResult_21] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %186 = mux %187#1 [%falseResult_11, %falseResult_19] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result_24, %index_25 = control_merge [%falseResult_15, %falseResult_23]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %187:2 = fork [2] %index_25 {handshake.bb = 4 : ui32, handshake.name = "fork29"} : <i1>
    %188 = source {handshake.bb = 4 : ui32, handshake.name = "source12"} : <>
    %189 = constant %188 {handshake.bb = 4 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %190 = buffer %186, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer8"} : <i32>
    %191 = addi %190, %189 {handshake.bb = 4 : ui32, handshake.name = "addi8"} : <i32>
    %192 = buffer %185, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer7"} : <i32>
    %193 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %194 = constant %193 {handshake.bb = 5 : ui32, handshake.name = "constant21", value = 1 : i32} : <>, <i32>
    %195 = shrsi %trueResult_4, %194 {handshake.bb = 5 : ui32, handshake.name = "shrsi8"} : <i32>
    %196 = mux %200#0 [%192, %trueResult_6] {handshake.bb = 6 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %197 = mux %200#1 [%191, %195] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %198 = buffer %197, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer10"} : <i32>
    %199:2 = fork [2] %198 {handshake.bb = 6 : ui32, handshake.name = "fork30"} : <i32>
    %result_26, %index_27 = control_merge [%result_24, %trueResult_8]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %200:2 = fork [2] %index_27 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i1>
    %201 = source {handshake.bb = 6 : ui32, handshake.name = "source_cs18_1"} : <>
    %202 = constant %201 {handshake.bb = 6 : ui32, handshake.name = "constant_cs18_1", value = 1 : i32} : <>, <i32>
    %203 = buffer %196, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer9"} : <i32>
    %204 = addi %203, %202 {handshake.bb = 6 : ui32, handshake.name = "addi9"} : <i32>
    %205 = source {handshake.bb = 6 : ui32, handshake.name = "source_cs18_0"} : <>
    %206 = constant %205 {handshake.bb = 6 : ui32, handshake.name = "constant_cs18_0", value = 1 : i32} : <>, <i32>
    %207 = cmpi sgt, %199#1, %206 {handshake.bb = 6 : ui32, handshake.name = "cmpi11"} : <i32>
    %208:3 = fork [3] %207 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %208#2, %199#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink3"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %208#1, %204 {handshake.bb = 6 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %trueResult_32, %falseResult_33 = cond_br %208#0, %result_26 {handshake.bb = 6 : ui32, handshake.name = "cond_br19"} : <i1>, <>
    %209 = mux %index_35 [%7, %falseResult_31] {handshake.bb = 7 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_34, %index_35 = control_merge [%falseResult_3, %falseResult_33]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>] to <>, <i1>
    sink %result_34 {handshake.name = "sink4"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %209, %0#1 : <i32>, <>
  }
}

