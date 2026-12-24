module {
  handshake.func @branchloop(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 5.000000e-01 : f64, "1" = 2.500000e-01 : f64, "2" = 0.11111111 : f64, "3" = 2.000000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [5 : ui32, 6 : ui32, 1 : ui32], "1" = [2 : ui32, 4 : ui32, 6 : ui32, 1 : ui32], "2" = [2 : ui32, 3 : ui32, 4 : ui32, 6 : ui32, 1 : ui32], "3" = [3 : ui32]}>, resNames = ["out0", "end"]} {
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
    %9 = mux %17#0 [%trueResult, %trueResult_28] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %12:2 = fork [2] %11 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %13 = trunci %12#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %14 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %15 = buffer %17#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i1>
    %16 = mux %15 [%8, %trueResult_30] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%trueResult_2, %trueResult_32]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %17:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %20 = andi %13, %14 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %21 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %22 = cmpi eq, %20, %21 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %23:3 = fork [3] %22 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %23#0, %12#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %24 = buffer %16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %25 = buffer %24, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %26 = buffer %23#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %26, %25 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %27 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <>
    %trueResult_8, %falseResult_9 = cond_br %23#2, %27 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %28 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i32>
    %29:2 = fork [2] %28 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %30 = trunci %29#0 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i32> to <i2>
    %31 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %32 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs0_0"} : <>
    %33 = constant %32 {handshake.bb = 2 : ui32, handshake.name = "constant_cs0_0", value = -1 : i2} : <>, <i2>
    %34 = andi %30, %33 {handshake.bb = 2 : ui32, handshake.name = "andi1"} : <i2>
    %35 = constant %31 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = -1 : i2} : <>, <i2>
    %36 = cmpi eq, %34, %35 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i2>
    %37 = buffer %36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i1>
    %38:3 = fork [3] %37 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %39 = buffer %29#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %38#0, %39 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %40 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %38#1, %40 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %41 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <>
    %trueResult_14, %falseResult_15 = cond_br %38#2, %41 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %42 = buffer %trueResult_18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer48"} : <i32>
    %43 = mux %47#0 [%trueResult_10, %42] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %44 = mux %47#1 [%trueResult_12, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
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
    %63 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %64 = shrsi %63, %62 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %65:3 = fork [3] %64 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %66 = trunci %65#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %67 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_7"} : <>
    %68 = constant %67 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_7", value = 1 : i32} : <>, <i32>
    %69 = addi %46#7, %68 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i32>
    %70 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs3_0"} : <>
    %71 = constant %70 {handshake.bb = 3 : ui32, handshake.name = "constant_cs3_0", value = -1 : i2} : <>, <i2>
    %72 = andi %66, %71 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i2>
    %73 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs4_0"} : <>
    %74 = constant %73 {handshake.bb = 3 : ui32, handshake.name = "constant_cs4_0", value = -1 : i2} : <>, <i2>
    %75 = cmpi eq, %72, %74 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i2>
    %76:3 = fork [3] %75 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i1>
    %77 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_6"} : <>
    %78 = constant %77 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_6", value = 1 : i32} : <>, <i32>
    %79 = shrsi %65#2, %78 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %80:3 = fork [3] %79 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %81 = trunci %80#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i2>
    %82 = addi %46#6, %50 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %83 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs5_0"} : <>
    %84 = constant %83 {handshake.bb = 3 : ui32, handshake.name = "constant_cs5_0", value = -1 : i2} : <>, <i2>
    %85 = andi %81, %84 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i2>
    %86 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs6_0"} : <>
    %87 = constant %86 {handshake.bb = 3 : ui32, handshake.name = "constant_cs6_0", value = -1 : i2} : <>, <i2>
    %88 = buffer %85, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i2>
    %89 = cmpi eq, %88, %87 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i2>
    %90 = buffer %65#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %91 = buffer %76#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i1>
    %92 = buffer %80#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %93 = select %91[%92, %90] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %94 = buffer %69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %95 = buffer %76#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i1>
    %96 = buffer %82, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %97 = select %95[%96, %94] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %98 = buffer %76#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i1>
    %99 = buffer %89, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i1>
    %100 = andi %98, %99 {handshake.bb = 3 : ui32, handshake.name = "andi10"} : <i1>
    %101:3 = fork [3] %100 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %102 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_5"} : <>
    %103 = constant %102 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_5", value = 1 : i32} : <>, <i32>
    %104 = buffer %80#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %105 = shrsi %104, %103 {handshake.bb = 3 : ui32, handshake.name = "shrsi2"} : <i32>
    %106:3 = fork [3] %105 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %107 = trunci %106#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %108 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs1_0"} : <>
    %109 = constant %108 {handshake.bb = 3 : ui32, handshake.name = "constant_cs1_0", value = 3 : i32} : <>, <i32>
    %110 = buffer %46#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %111 = addi %110, %109 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %112 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs7_0"} : <>
    %113 = constant %112 {handshake.bb = 3 : ui32, handshake.name = "constant_cs7_0", value = -1 : i2} : <>, <i2>
    %114 = andi %107, %113 {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i2>
    %115 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs8_0"} : <>
    %116 = constant %115 {handshake.bb = 3 : ui32, handshake.name = "constant_cs8_0", value = -1 : i2} : <>, <i2>
    %117 = cmpi eq, %114, %116 {handshake.bb = 3 : ui32, handshake.name = "cmpi5"} : <i2>
    %118 = select %101#2[%106#2, %93] {handshake.bb = 3 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %119 = select %101#1[%111, %97] {handshake.bb = 3 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %120 = buffer %117, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i1>
    %121 = andi %101#0, %120 {handshake.bb = 3 : ui32, handshake.name = "andi11"} : <i1>
    %122:3 = fork [3] %121 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i1>
    %123 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_4"} : <>
    %124 = constant %123 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_4", value = 1 : i32} : <>, <i32>
    %125 = shrsi %106#1, %124 {handshake.bb = 3 : ui32, handshake.name = "shrsi3"} : <i32>
    %126:3 = fork [3] %125 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %127 = trunci %126#0 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i32> to <i2>
    %128 = addi %46#4, %52 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %129 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs9_0"} : <>
    %130 = constant %129 {handshake.bb = 3 : ui32, handshake.name = "constant_cs9_0", value = -1 : i2} : <>, <i2>
    %131 = andi %127, %130 {handshake.bb = 3 : ui32, handshake.name = "andi5"} : <i2>
    %132 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs10_0"} : <>
    %133 = constant %132 {handshake.bb = 3 : ui32, handshake.name = "constant_cs10_0", value = -1 : i2} : <>, <i2>
    %134 = cmpi eq, %131, %133 {handshake.bb = 3 : ui32, handshake.name = "cmpi6"} : <i2>
    %135 = select %122#2[%126#2, %118] {handshake.bb = 3 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %136 = buffer %119, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i32>
    %137 = buffer %122#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i1>
    %138 = buffer %128, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i32>
    %139 = select %137[%138, %136] {handshake.bb = 3 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %140 = buffer %134, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i1>
    %141 = andi %122#0, %140 {handshake.bb = 3 : ui32, handshake.name = "andi12"} : <i1>
    %142 = buffer %141, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i1>
    %143:3 = fork [3] %142 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %144 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_3"} : <>
    %145 = constant %144 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_3", value = 1 : i32} : <>, <i32>
    %146 = shrsi %126#1, %145 {handshake.bb = 3 : ui32, handshake.name = "shrsi4"} : <i32>
    %147:3 = fork [3] %146 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %148 = trunci %147#0 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i32> to <i2>
    %149 = addi %46#3, %54 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %150 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs11_0"} : <>
    %151 = constant %150 {handshake.bb = 3 : ui32, handshake.name = "constant_cs11_0", value = -1 : i2} : <>, <i2>
    %152 = andi %148, %151 {handshake.bb = 3 : ui32, handshake.name = "andi6"} : <i2>
    %153 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs12_0"} : <>
    %154 = constant %153 {handshake.bb = 3 : ui32, handshake.name = "constant_cs12_0", value = -1 : i2} : <>, <i2>
    %155 = buffer %152, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i2>
    %156 = cmpi eq, %155, %154 {handshake.bb = 3 : ui32, handshake.name = "cmpi7"} : <i2>
    %157 = buffer %135, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i32>
    %158 = select %143#2[%147#2, %157] {handshake.bb = 3 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %159 = buffer %149, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i32>
    %160 = select %143#1[%159, %139] {handshake.bb = 3 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %161 = andi %143#0, %156 {handshake.bb = 3 : ui32, handshake.name = "andi13"} : <i1>
    %162:3 = fork [3] %161 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i1>
    %163 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_2"} : <>
    %164 = constant %163 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_2", value = 1 : i32} : <>, <i32>
    %165 = shrsi %147#1, %164 {handshake.bb = 3 : ui32, handshake.name = "shrsi5"} : <i32>
    %166:3 = fork [3] %165 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %167 = buffer %166#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i32>
    %168 = trunci %167 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i32> to <i2>
    %169 = buffer %46#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %170 = addi %169, %56 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %171 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs13_0"} : <>
    %172 = constant %171 {handshake.bb = 3 : ui32, handshake.name = "constant_cs13_0", value = -1 : i2} : <>, <i2>
    %173 = andi %168, %172 {handshake.bb = 3 : ui32, handshake.name = "andi7"} : <i2>
    %174 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs14_0"} : <>
    %175 = constant %174 {handshake.bb = 3 : ui32, handshake.name = "constant_cs14_0", value = -1 : i2} : <>, <i2>
    %176 = cmpi eq, %173, %175 {handshake.bb = 3 : ui32, handshake.name = "cmpi8"} : <i2>
    %177 = select %162#2[%166#2, %158] {handshake.bb = 3 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %178 = buffer %162#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i1>
    %179 = select %178[%170, %160] {handshake.bb = 3 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %180 = andi %162#0, %176 {handshake.bb = 3 : ui32, handshake.name = "andi14"} : <i1>
    %181 = buffer %180, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i1>
    %182:3 = fork [3] %181 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i1>
    %183 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_1"} : <>
    %184 = constant %183 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_1", value = 1 : i32} : <>, <i32>
    %185 = shrsi %166#1, %184 {handshake.bb = 3 : ui32, handshake.name = "shrsi6"} : <i32>
    %186:3 = fork [3] %185 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %187 = trunci %186#0 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i32> to <i2>
    %188 = addi %46#1, %58 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %189 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs15_0"} : <>
    %190 = constant %189 {handshake.bb = 3 : ui32, handshake.name = "constant_cs15_0", value = -1 : i2} : <>, <i2>
    %191 = andi %187, %190 {handshake.bb = 3 : ui32, handshake.name = "andi8"} : <i2>
    %192 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs16_0"} : <>
    %193 = constant %192 {handshake.bb = 3 : ui32, handshake.name = "constant_cs16_0", value = -1 : i2} : <>, <i2>
    %194 = cmpi eq, %191, %193 {handshake.bb = 3 : ui32, handshake.name = "cmpi9"} : <i2>
    %195 = buffer %177, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i32>
    %196 = select %182#2[%186#2, %195] {handshake.bb = 3 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %197 = buffer %179, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i32>
    %198 = buffer %188, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <i32>
    %199 = select %182#1[%198, %197] {handshake.bb = 3 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %200 = buffer %194, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <i1>
    %201 = andi %182#0, %200 {handshake.bb = 3 : ui32, handshake.name = "andi15"} : <i1>
    %202:3 = fork [3] %201 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i1>
    %203 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_0"} : <>
    %204 = constant %203 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_0", value = 1 : i32} : <>, <i32>
    %205 = buffer %186#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <i32>
    %206 = shrsi %205, %204 {handshake.bb = 3 : ui32, handshake.name = "shrsi7"} : <i32>
    %207:2 = fork [2] %206 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %208 = trunci %207#0 {handshake.bb = 3 : ui32, handshake.name = "trunci9"} : <i32> to <i2>
    %209 = buffer %46#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %210 = addi %209, %60 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %211 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs17_0"} : <>
    %212 = constant %211 {handshake.bb = 3 : ui32, handshake.name = "constant_cs17_0", value = -1 : i2} : <>, <i2>
    %213 = andi %208, %212 {handshake.bb = 3 : ui32, handshake.name = "andi9"} : <i2>
    %214 = constant %48 {handshake.bb = 3 : ui32, handshake.name = "constant36", value = -1 : i2} : <>, <i2>
    %215 = cmpi eq, %213, %214 {handshake.bb = 3 : ui32, handshake.name = "cmpi10"} : <i2>
    %216 = select %202#2[%207#1, %196] {handshake.bb = 3 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %217 = select %202#1[%210, %199] {handshake.bb = 3 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %218 = andi %202#0, %215 {handshake.bb = 3 : ui32, handshake.name = "andi16"} : <i1>
    %219:3 = fork [3] %218 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %219#2, %216 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %220 = buffer %217, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer45"} : <i32>
    %221 = buffer %219#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer47"} : <i1>
    %trueResult_20, %falseResult_21 = cond_br %221, %220 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %222 = buffer %result_16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <>
    %223 = buffer %219#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer46"} : <i1>
    %trueResult_22, %falseResult_23 = cond_br %223, %222 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %224 = mux %227#0 [%falseResult_13, %falseResult_21] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %225 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer49"} : <i32>
    %226 = mux %227#1 [%falseResult_11, %225] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result_24, %index_25 = control_merge [%falseResult_15, %falseResult_23]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %227:2 = fork [2] %index_25 {handshake.bb = 4 : ui32, handshake.name = "fork29"} : <i1>
    %228 = source {handshake.bb = 4 : ui32, handshake.name = "source12"} : <>
    %229 = constant %228 {handshake.bb = 4 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %230 = buffer %226, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer51"} : <i32>
    %231 = addi %230, %229 {handshake.bb = 4 : ui32, handshake.name = "addi8"} : <i32>
    %232 = buffer %224, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer50"} : <i32>
    %233 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %234 = constant %233 {handshake.bb = 5 : ui32, handshake.name = "constant21", value = 1 : i32} : <>, <i32>
    %235 = buffer %trueResult_4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer53"} : <i32>
    %236 = shrsi %235, %234 {handshake.bb = 5 : ui32, handshake.name = "shrsi8"} : <i32>
    %237 = buffer %244#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer58"} : <i1>
    %238 = mux %237 [%232, %trueResult_6] {handshake.bb = 6 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %239 = buffer %231, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer52"} : <i32>
    %240 = buffer %244#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer59"} : <i1>
    %241 = mux %240 [%239, %236] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %242 = buffer %241, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer56"} : <i32>
    %243:2 = fork [2] %242 {handshake.bb = 6 : ui32, handshake.name = "fork30"} : <i32>
    %result_26, %index_27 = control_merge [%result_24, %trueResult_8]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %244:2 = fork [2] %index_27 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i1>
    %245 = source {handshake.bb = 6 : ui32, handshake.name = "source_cs18_1"} : <>
    %246 = constant %245 {handshake.bb = 6 : ui32, handshake.name = "constant_cs18_1", value = 1 : i32} : <>, <i32>
    %247 = buffer %238, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer54"} : <i32>
    %248 = buffer %247, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer55"} : <i32>
    %249 = addi %248, %246 {handshake.bb = 6 : ui32, handshake.name = "addi9"} : <i32>
    %250 = source {handshake.bb = 6 : ui32, handshake.name = "source_cs18_0"} : <>
    %251 = constant %250 {handshake.bb = 6 : ui32, handshake.name = "constant_cs18_0", value = 1 : i32} : <>, <i32>
    %252 = cmpi sgt, %243#1, %251 {handshake.bb = 6 : ui32, handshake.name = "cmpi11"} : <i32>
    %253:3 = fork [3] %252 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %253#2, %243#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink3"} : <i32>
    %254 = buffer %253#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer60"} : <i1>
    %trueResult_30, %falseResult_31 = cond_br %254, %249 {handshake.bb = 6 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %255 = buffer %result_26, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer57"} : <>
    %trueResult_32, %falseResult_33 = cond_br %253#0, %255 {handshake.bb = 6 : ui32, handshake.name = "cond_br19"} : <i1>, <>
    %256 = mux %index_35 [%7, %falseResult_31] {handshake.bb = 7 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_34, %index_35 = control_merge [%falseResult_3, %falseResult_33]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>] to <>, <i1>
    sink %result_34 {handshake.name = "sink4"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %256, %0#1 : <i32>, <>
  }
}

