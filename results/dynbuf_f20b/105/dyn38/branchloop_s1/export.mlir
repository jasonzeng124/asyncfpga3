module {
  handshake.func @branchloop(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 5.000000e-01 : f64, "1" = 0.33333332999999998 : f64, "2" = 0.16666666999999999 : f64, "3" = 0.33333332999999998 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [5 : ui32, 6 : ui32, 1 : ui32], "1" = [2 : ui32, 4 : ui32, 6 : ui32, 1 : ui32], "2" = [2 : ui32, 3 : ui32, 4 : ui32, 6 : ui32, 1 : ui32], "3" = [3 : ui32]}>, resNames = ["out0", "end"]} {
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
    %9 = mux %18#0 [%trueResult, %trueResult_28] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %12:2 = fork [2] %11 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %13 = trunci %12#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %14 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %15 = buffer %18#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i1>
    %16 = buffer %trueResult_30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i32>
    %17 = mux %15 [%8, %16] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%trueResult_2, %trueResult_32]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %18:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %21 = andi %13, %14 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %22 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %23 = cmpi eq, %21, %22 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %24:3 = fork [3] %23 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %24#0, %12#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %25 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %24#1, %25 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %26 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <>
    %trueResult_8, %falseResult_9 = cond_br %24#2, %26 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %27:2 = fork [2] %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %28 = trunci %27#0 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i32> to <i2>
    %29 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %30 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs0_0"} : <>
    %31 = constant %30 {handshake.bb = 2 : ui32, handshake.name = "constant_cs0_0", value = -1 : i2} : <>, <i2>
    %32 = andi %28, %31 {handshake.bb = 2 : ui32, handshake.name = "andi1"} : <i2>
    %33 = constant %29 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = -1 : i2} : <>, <i2>
    %34 = cmpi eq, %32, %33 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i2>
    %35:3 = fork [3] %34 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %36 = buffer %27#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i32>
    %37 = buffer %35#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i1>
    %trueResult_10, %falseResult_11 = cond_br %37, %36 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %35#1, %falseResult_7 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %38 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <>
    %39 = buffer %35#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %39, %38 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %40 = buffer %trueResult_18, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %41 = mux %46#0 [%trueResult_10, %40] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %42 = buffer %trueResult_12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %43 = mux %46#1 [%42, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %45:8 = fork [8] %44 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i32>
    %result_16, %index_17 = control_merge [%trueResult_14, %trueResult_22]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %46:2 = fork [2] %index_17 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i1>
    %47 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %48 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %49 = constant %48 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 2 : i32} : <>, <i32>
    %50 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %51 = constant %50 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 4 : i32} : <>, <i32>
    %52 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %53 = constant %52 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 5 : i32} : <>, <i32>
    %54 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %55 = constant %54 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 6 : i32} : <>, <i32>
    %56 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %57 = constant %56 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 7 : i32} : <>, <i32>
    %58 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %59 = constant %58 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 8 : i32} : <>, <i32>
    %60 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_8"} : <>
    %61 = constant %60 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_8", value = 1 : i32} : <>, <i32>
    %62 = buffer %41, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %63 = shrsi %62, %61 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %64:3 = fork [3] %63 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %65 = trunci %64#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %66 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_7"} : <>
    %67 = constant %66 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_7", value = 1 : i32} : <>, <i32>
    %68 = addi %45#7, %67 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i32>
    %69 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs3_0"} : <>
    %70 = constant %69 {handshake.bb = 3 : ui32, handshake.name = "constant_cs3_0", value = -1 : i2} : <>, <i2>
    %71 = andi %65, %70 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i2>
    %72 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs4_0"} : <>
    %73 = constant %72 {handshake.bb = 3 : ui32, handshake.name = "constant_cs4_0", value = -1 : i2} : <>, <i2>
    %74 = cmpi eq, %71, %73 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i2>
    %75:3 = fork [3] %74 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i1>
    %76 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_6"} : <>
    %77 = constant %76 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_6", value = 1 : i32} : <>, <i32>
    %78 = shrsi %64#2, %77 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %79:3 = fork [3] %78 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %80 = trunci %79#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i2>
    %81 = addi %45#6, %49 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %82 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs5_0"} : <>
    %83 = constant %82 {handshake.bb = 3 : ui32, handshake.name = "constant_cs5_0", value = -1 : i2} : <>, <i2>
    %84 = andi %80, %83 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i2>
    %85 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs6_0"} : <>
    %86 = constant %85 {handshake.bb = 3 : ui32, handshake.name = "constant_cs6_0", value = -1 : i2} : <>, <i2>
    %87 = cmpi eq, %84, %86 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i2>
    %88 = select %75#0[%79#2, %64#1] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %89 = select %75#1[%81, %68] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %90 = andi %75#2, %87 {handshake.bb = 3 : ui32, handshake.name = "andi10"} : <i1>
    %91:3 = fork [3] %90 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %92 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_5"} : <>
    %93 = constant %92 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_5", value = 1 : i32} : <>, <i32>
    %94 = shrsi %79#1, %93 {handshake.bb = 3 : ui32, handshake.name = "shrsi2"} : <i32>
    %95:3 = fork [3] %94 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %96 = trunci %95#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %97 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs1_0"} : <>
    %98 = constant %97 {handshake.bb = 3 : ui32, handshake.name = "constant_cs1_0", value = 3 : i32} : <>, <i32>
    %99 = addi %45#5, %98 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %100 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs7_0"} : <>
    %101 = constant %100 {handshake.bb = 3 : ui32, handshake.name = "constant_cs7_0", value = -1 : i2} : <>, <i2>
    %102 = andi %96, %101 {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i2>
    %103 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs8_0"} : <>
    %104 = constant %103 {handshake.bb = 3 : ui32, handshake.name = "constant_cs8_0", value = -1 : i2} : <>, <i2>
    %105 = cmpi eq, %102, %104 {handshake.bb = 3 : ui32, handshake.name = "cmpi5"} : <i2>
    %106 = select %91#2[%95#2, %88] {handshake.bb = 3 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %107 = select %91#1[%99, %89] {handshake.bb = 3 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %108 = andi %91#0, %105 {handshake.bb = 3 : ui32, handshake.name = "andi11"} : <i1>
    %109 = buffer %108, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i1>
    %110:3 = fork [3] %109 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i1>
    %111 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_4"} : <>
    %112 = constant %111 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_4", value = 1 : i32} : <>, <i32>
    %113 = buffer %95#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %114 = shrsi %113, %112 {handshake.bb = 3 : ui32, handshake.name = "shrsi3"} : <i32>
    %115:3 = fork [3] %114 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %116 = trunci %115#0 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i32> to <i2>
    %117 = addi %45#4, %51 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %118 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs9_0"} : <>
    %119 = constant %118 {handshake.bb = 3 : ui32, handshake.name = "constant_cs9_0", value = -1 : i2} : <>, <i2>
    %120 = andi %116, %119 {handshake.bb = 3 : ui32, handshake.name = "andi5"} : <i2>
    %121 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs10_0"} : <>
    %122 = constant %121 {handshake.bb = 3 : ui32, handshake.name = "constant_cs10_0", value = -1 : i2} : <>, <i2>
    %123 = cmpi eq, %120, %122 {handshake.bb = 3 : ui32, handshake.name = "cmpi6"} : <i2>
    %124 = buffer %106, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %125 = select %110#2[%115#2, %124] {handshake.bb = 3 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %126 = buffer %107, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %127 = select %110#1[%117, %126] {handshake.bb = 3 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %128 = andi %110#0, %123 {handshake.bb = 3 : ui32, handshake.name = "andi12"} : <i1>
    %129:3 = fork [3] %128 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %130 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_3"} : <>
    %131 = constant %130 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_3", value = 1 : i32} : <>, <i32>
    %132 = shrsi %115#1, %131 {handshake.bb = 3 : ui32, handshake.name = "shrsi4"} : <i32>
    %133:3 = fork [3] %132 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %134 = trunci %133#0 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i32> to <i2>
    %135 = addi %45#3, %53 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %136 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs11_0"} : <>
    %137 = constant %136 {handshake.bb = 3 : ui32, handshake.name = "constant_cs11_0", value = -1 : i2} : <>, <i2>
    %138 = andi %134, %137 {handshake.bb = 3 : ui32, handshake.name = "andi6"} : <i2>
    %139 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs12_0"} : <>
    %140 = constant %139 {handshake.bb = 3 : ui32, handshake.name = "constant_cs12_0", value = -1 : i2} : <>, <i2>
    %141 = cmpi eq, %138, %140 {handshake.bb = 3 : ui32, handshake.name = "cmpi7"} : <i2>
    %142 = select %129#2[%133#2, %125] {handshake.bb = 3 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %143 = select %129#1[%135, %127] {handshake.bb = 3 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %144 = andi %129#0, %141 {handshake.bb = 3 : ui32, handshake.name = "andi13"} : <i1>
    %145 = buffer %144, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i1>
    %146:3 = fork [3] %145 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i1>
    %147 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_2"} : <>
    %148 = constant %147 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_2", value = 1 : i32} : <>, <i32>
    %149 = buffer %133#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %150 = shrsi %149, %148 {handshake.bb = 3 : ui32, handshake.name = "shrsi5"} : <i32>
    %151:3 = fork [3] %150 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %152 = trunci %151#0 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i32> to <i2>
    %153 = buffer %45#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %154 = addi %153, %55 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %155 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs13_0"} : <>
    %156 = constant %155 {handshake.bb = 3 : ui32, handshake.name = "constant_cs13_0", value = -1 : i2} : <>, <i2>
    %157 = andi %152, %156 {handshake.bb = 3 : ui32, handshake.name = "andi7"} : <i2>
    %158 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs14_0"} : <>
    %159 = constant %158 {handshake.bb = 3 : ui32, handshake.name = "constant_cs14_0", value = -1 : i2} : <>, <i2>
    %160 = cmpi eq, %157, %159 {handshake.bb = 3 : ui32, handshake.name = "cmpi8"} : <i2>
    %161 = buffer %142, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %162 = select %146#2[%151#2, %161] {handshake.bb = 3 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %163 = buffer %143, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %164 = select %146#1[%154, %163] {handshake.bb = 3 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %165 = andi %146#0, %160 {handshake.bb = 3 : ui32, handshake.name = "andi14"} : <i1>
    %166:3 = fork [3] %165 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i1>
    %167 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_1"} : <>
    %168 = constant %167 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_1", value = 1 : i32} : <>, <i32>
    %169 = shrsi %151#1, %168 {handshake.bb = 3 : ui32, handshake.name = "shrsi6"} : <i32>
    %170:3 = fork [3] %169 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %171 = trunci %170#0 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i32> to <i2>
    %172 = addi %45#1, %57 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %173 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs15_0"} : <>
    %174 = constant %173 {handshake.bb = 3 : ui32, handshake.name = "constant_cs15_0", value = -1 : i2} : <>, <i2>
    %175 = andi %171, %174 {handshake.bb = 3 : ui32, handshake.name = "andi8"} : <i2>
    %176 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs16_0"} : <>
    %177 = constant %176 {handshake.bb = 3 : ui32, handshake.name = "constant_cs16_0", value = -1 : i2} : <>, <i2>
    %178 = cmpi eq, %175, %177 {handshake.bb = 3 : ui32, handshake.name = "cmpi9"} : <i2>
    %179 = select %166#2[%170#2, %162] {handshake.bb = 3 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %180 = select %166#1[%172, %164] {handshake.bb = 3 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %181 = andi %166#0, %178 {handshake.bb = 3 : ui32, handshake.name = "andi15"} : <i1>
    %182:3 = fork [3] %181 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i1>
    %183 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_0"} : <>
    %184 = constant %183 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_0", value = 1 : i32} : <>, <i32>
    %185 = shrsi %170#1, %184 {handshake.bb = 3 : ui32, handshake.name = "shrsi7"} : <i32>
    %186:2 = fork [2] %185 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %187 = trunci %186#0 {handshake.bb = 3 : ui32, handshake.name = "trunci9"} : <i32> to <i2>
    %188 = addi %45#0, %59 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %189 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs17_0"} : <>
    %190 = constant %189 {handshake.bb = 3 : ui32, handshake.name = "constant_cs17_0", value = -1 : i2} : <>, <i2>
    %191 = andi %187, %190 {handshake.bb = 3 : ui32, handshake.name = "andi9"} : <i2>
    %192 = constant %47 {handshake.bb = 3 : ui32, handshake.name = "constant36", value = -1 : i2} : <>, <i2>
    %193 = cmpi eq, %191, %192 {handshake.bb = 3 : ui32, handshake.name = "cmpi10"} : <i2>
    %194 = select %182#2[%186#1, %179] {handshake.bb = 3 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %195 = select %182#1[%188, %180] {handshake.bb = 3 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %196 = andi %182#0, %193 {handshake.bb = 3 : ui32, handshake.name = "andi16"} : <i1>
    %197 = buffer %196, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i1>
    %198:3 = fork [3] %197 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i1>
    %199 = buffer %194, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %198#2, %199 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %200 = buffer %195, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %198#1, %200 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %201 = buffer %result_16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <>
    %trueResult_22, %falseResult_23 = cond_br %198#0, %201 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %202 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer12"} : <i32>
    %203 = mux %206#0 [%202, %falseResult_21] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %204 = buffer %206#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer31"} : <i1>
    %205 = mux %204 [%falseResult_11, %falseResult_19] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result_24, %index_25 = control_merge [%falseResult_15, %falseResult_23]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %206:2 = fork [2] %index_25 {handshake.bb = 4 : ui32, handshake.name = "fork29"} : <i1>
    %207 = source {handshake.bb = 4 : ui32, handshake.name = "source12"} : <>
    %208 = constant %207 {handshake.bb = 4 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %209 = buffer %205, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer30"} : <i32>
    %210 = addi %209, %208 {handshake.bb = 4 : ui32, handshake.name = "addi8"} : <i32>
    %211 = buffer %203, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer29"} : <i32>
    %212 = buffer %210, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer32"} : <i32>
    %213 = buffer %trueResult_4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer5"} : <i32>
    %214 = buffer %trueResult_6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer6"} : <i32>
    %215 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %216 = constant %215 {handshake.bb = 5 : ui32, handshake.name = "constant21", value = 1 : i32} : <>, <i32>
    %217 = shrsi %213, %216 {handshake.bb = 5 : ui32, handshake.name = "shrsi8"} : <i32>
    %218 = buffer %211, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer33"} : <i32>
    %219 = mux %224#0 [%218, %214] {handshake.bb = 6 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %220 = mux %224#1 [%212, %217] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %221 = buffer %220, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer35"} : <i32>
    %222:2 = fork [2] %221 {handshake.bb = 6 : ui32, handshake.name = "fork30"} : <i32>
    %result_26, %index_27 = control_merge [%result_24, %trueResult_8]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %223 = buffer %index_27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer37"} : <i1>
    %224:2 = fork [2] %223 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i1>
    %225 = source {handshake.bb = 6 : ui32, handshake.name = "source_cs18_1"} : <>
    %226 = constant %225 {handshake.bb = 6 : ui32, handshake.name = "constant_cs18_1", value = 1 : i32} : <>, <i32>
    %227 = buffer %219, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer34"} : <i32>
    %228 = addi %227, %226 {handshake.bb = 6 : ui32, handshake.name = "addi9"} : <i32>
    %229 = source {handshake.bb = 6 : ui32, handshake.name = "source_cs18_0"} : <>
    %230 = constant %229 {handshake.bb = 6 : ui32, handshake.name = "constant_cs18_0", value = 1 : i32} : <>, <i32>
    %231 = cmpi sgt, %222#1, %230 {handshake.bb = 6 : ui32, handshake.name = "cmpi11"} : <i32>
    %232:3 = fork [3] %231 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %232#2, %222#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink3"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %232#1, %228 {handshake.bb = 6 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %233 = buffer %result_26, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer36"} : <>
    %trueResult_32, %falseResult_33 = cond_br %232#0, %233 {handshake.bb = 6 : ui32, handshake.name = "cond_br19"} : <i1>, <>
    %234 = mux %index_35 [%7, %falseResult_31] {handshake.bb = 7 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_34, %index_35 = control_merge [%falseResult_3, %falseResult_33]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>] to <>, <i1>
    sink %result_34 {handshake.name = "sink4"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %234, %0#1 : <i32>, <>
  }
}

