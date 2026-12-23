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
    %11 = trunci %10#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %12 = constant %17 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %13 = mux %15#1 [%8, %trueResult_30] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %14 = buffer %trueResult_32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <>
    %result, %index = control_merge [%trueResult_2, %14]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %15:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %18 = andi %11, %12 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %19 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %20 = cmpi eq, %18, %19 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %21:3 = fork [3] %20 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %21#0, %10#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %22 = buffer %13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %23 = buffer %22, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %24 = buffer %21#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i1>
    %25 = buffer %24, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %25, %23 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %26 = buffer %21#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %26, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %27:2 = fork [2] %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %28 = trunci %27#0 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i32> to <i2>
    %29 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %30 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs0_0"} : <>
    %31 = constant %30 {handshake.bb = 2 : ui32, handshake.name = "constant_cs0_0", value = -1 : i2} : <>, <i2>
    %32 = buffer %28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i2>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i2>
    %34 = andi %33, %31 {handshake.bb = 2 : ui32, handshake.name = "andi1"} : <i2>
    %35 = constant %29 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = -1 : i2} : <>, <i2>
    %36 = cmpi eq, %34, %35 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i2>
    %37:3 = fork [3] %36 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %38 = buffer %27#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %37#0, %39 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %37#1, %falseResult_7 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %40 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <>
    %trueResult_14, %falseResult_15 = cond_br %37#2, %40 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %41 = mux %46#0 [%trueResult_10, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %42 = mux %46#1 [%trueResult_12, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %45:4 = fork [4] %44 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i32>
    %result_16, %index_17 = control_merge [%trueResult_14, %trueResult_22]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %46:2 = fork [2] %index_17 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i1>
    %47 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %48 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %49 = constant %48 {handshake.bb = 3 : ui32, handshake.name = "constant10", value = 2 : i32} : <>, <i32>
    %50 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %51 = constant %50 {handshake.bb = 3 : ui32, handshake.name = "constant11", value = 4 : i32} : <>, <i32>
    %52 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_4"} : <>
    %53 = constant %52 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_4", value = 1 : i32} : <>, <i32>
    %54 = shrsi %41, %53 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %57:3 = fork [3] %56 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %58 = trunci %57#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %59 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_3"} : <>
    %60 = constant %59 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_3", value = 1 : i32} : <>, <i32>
    %61 = addi %45#3, %60 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i32>
    %62 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs3_0"} : <>
    %63 = constant %62 {handshake.bb = 3 : ui32, handshake.name = "constant_cs3_0", value = -1 : i2} : <>, <i2>
    %64 = andi %58, %63 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i2>
    %65 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs4_0"} : <>
    %66 = constant %65 {handshake.bb = 3 : ui32, handshake.name = "constant_cs4_0", value = -1 : i2} : <>, <i2>
    %67 = cmpi eq, %64, %66 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i2>
    %68:3 = fork [3] %67 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i1>
    %69 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_2"} : <>
    %70 = constant %69 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_2", value = 1 : i32} : <>, <i32>
    %71 = shrsi %57#2, %70 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %72:3 = fork [3] %71 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %73 = trunci %72#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i2>
    %74 = addi %45#2, %49 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %75 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs5_0"} : <>
    %76 = constant %75 {handshake.bb = 3 : ui32, handshake.name = "constant_cs5_0", value = -1 : i2} : <>, <i2>
    %77 = andi %73, %76 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i2>
    %78 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs6_0"} : <>
    %79 = constant %78 {handshake.bb = 3 : ui32, handshake.name = "constant_cs6_0", value = -1 : i2} : <>, <i2>
    %80 = cmpi eq, %77, %79 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i2>
    %81 = select %68#0[%72#2, %57#1] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %82 = select %68#1[%74, %61] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %83 = andi %68#2, %80 {handshake.bb = 3 : ui32, handshake.name = "andi6"} : <i1>
    %84:3 = fork [3] %83 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %85 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_1"} : <>
    %86 = constant %85 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_1", value = 1 : i32} : <>, <i32>
    %87 = shrsi %72#1, %86 {handshake.bb = 3 : ui32, handshake.name = "shrsi2"} : <i32>
    %88:3 = fork [3] %87 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %89 = trunci %88#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %90 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs1_0"} : <>
    %91 = constant %90 {handshake.bb = 3 : ui32, handshake.name = "constant_cs1_0", value = 3 : i32} : <>, <i32>
    %92 = addi %45#1, %91 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %93 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs7_0"} : <>
    %94 = constant %93 {handshake.bb = 3 : ui32, handshake.name = "constant_cs7_0", value = -1 : i2} : <>, <i2>
    %95 = andi %89, %94 {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i2>
    %96 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs8_0"} : <>
    %97 = constant %96 {handshake.bb = 3 : ui32, handshake.name = "constant_cs8_0", value = -1 : i2} : <>, <i2>
    %98 = cmpi eq, %95, %97 {handshake.bb = 3 : ui32, handshake.name = "cmpi5"} : <i2>
    %99 = select %84#2[%88#2, %81] {handshake.bb = 3 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %100 = select %84#1[%92, %82] {handshake.bb = 3 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %101 = andi %84#0, %98 {handshake.bb = 3 : ui32, handshake.name = "andi7"} : <i1>
    %102:3 = fork [3] %101 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i1>
    %103 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_0"} : <>
    %104 = constant %103 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_0", value = 1 : i32} : <>, <i32>
    %105 = shrsi %88#1, %104 {handshake.bb = 3 : ui32, handshake.name = "shrsi3"} : <i32>
    %106:2 = fork [2] %105 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %107 = trunci %106#0 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i32> to <i2>
    %108 = addi %45#0, %51 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %109 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs9_0"} : <>
    %110 = constant %109 {handshake.bb = 3 : ui32, handshake.name = "constant_cs9_0", value = -1 : i2} : <>, <i2>
    %111 = andi %107, %110 {handshake.bb = 3 : ui32, handshake.name = "andi5"} : <i2>
    %112 = constant %47 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = -1 : i2} : <>, <i2>
    %113 = cmpi eq, %111, %112 {handshake.bb = 3 : ui32, handshake.name = "cmpi6"} : <i2>
    %114 = select %102#2[%106#1, %99] {handshake.bb = 3 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %115 = select %102#1[%108, %100] {handshake.bb = 3 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %116 = andi %102#0, %113 {handshake.bb = 3 : ui32, handshake.name = "andi8"} : <i1>
    %117 = buffer %116, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i1>
    %118:3 = fork [3] %117 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %119 = buffer %114, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %118#2, %119 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %120 = buffer %115, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %118#1, %120 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %121 = buffer %result_16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <>
    %122 = buffer %121, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <>
    %trueResult_22, %falseResult_23 = cond_br %118#0, %122 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %123 = mux %125#0 [%falseResult_13, %falseResult_21] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %124 = mux %125#1 [%falseResult_11, %falseResult_19] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result_24, %index_25 = control_merge [%falseResult_15, %falseResult_23]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %125:2 = fork [2] %index_25 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i1>
    %126 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %127 = constant %126 {handshake.bb = 4 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %128 = addi %124, %127 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i32>
    %129 = buffer %123, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer16"} : <i32>
    %130 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %131 = constant %130 {handshake.bb = 5 : ui32, handshake.name = "constant13", value = 1 : i32} : <>, <i32>
    %132 = shrsi %trueResult_4, %131 {handshake.bb = 5 : ui32, handshake.name = "shrsi4"} : <i32>
    %133 = buffer %132, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer7"} : <i32>
    %134 = buffer %133, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer8"} : <i32>
    %135 = buffer %trueResult_8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer5"} : <>
    %136 = buffer %135, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer6"} : <>
    %137 = mux %144#0 [%129, %trueResult_6] {handshake.bb = 6 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %138 = buffer %128, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer17"} : <i32>
    %139 = buffer %138, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer18"} : <i32>
    %140 = mux %144#1 [%139, %134] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %141:2 = fork [2] %140 {handshake.bb = 6 : ui32, handshake.name = "fork22"} : <i32>
    %142 = buffer %result_24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer19"} : <>
    %143 = buffer %142, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer20"} : <>
    %result_26, %index_27 = control_merge [%143, %136]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %144:2 = fork [2] %index_27 {handshake.bb = 6 : ui32, handshake.name = "fork23"} : <i1>
    %145 = source {handshake.bb = 6 : ui32, handshake.name = "source_cs10_1"} : <>
    %146 = constant %145 {handshake.bb = 6 : ui32, handshake.name = "constant_cs10_1", value = 1 : i32} : <>, <i32>
    %147 = addi %137, %146 {handshake.bb = 6 : ui32, handshake.name = "addi5"} : <i32>
    %148 = source {handshake.bb = 6 : ui32, handshake.name = "source_cs10_0"} : <>
    %149 = constant %148 {handshake.bb = 6 : ui32, handshake.name = "constant_cs10_0", value = 1 : i32} : <>, <i32>
    %150 = cmpi sgt, %141#1, %149 {handshake.bb = 6 : ui32, handshake.name = "cmpi7"} : <i32>
    %151:3 = fork [3] %150 {handshake.bb = 6 : ui32, handshake.name = "fork25"} : <i1>
    %152 = buffer %141#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer9"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %151#2, %152 {handshake.bb = 6 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink3"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %151#1, %147 {handshake.bb = 6 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %trueResult_32, %falseResult_33 = cond_br %151#0, %result_26 {handshake.bb = 6 : ui32, handshake.name = "cond_br19"} : <i1>, <>
    %153 = mux %index_35 [%7, %falseResult_31] {handshake.bb = 7 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_34, %index_35 = control_merge [%falseResult_3, %falseResult_33]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>] to <>, <i1>
    sink %result_34 {handshake.name = "sink4"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %153, %0#1 : <i32>, <>
  }
}

