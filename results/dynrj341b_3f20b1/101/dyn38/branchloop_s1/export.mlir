module {
  handshake.func @branchloop(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.33333332999999998 : f64, "1" = 2.000000e-01 : f64, "2" = 0.090909090999999997 : f64, "3" = 0.14285713999999999 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [5 : ui32, 6 : ui32, 1 : ui32], "1" = [2 : ui32, 4 : ui32, 6 : ui32, 1 : ui32], "2" = [2 : ui32, 3 : ui32, 4 : ui32, 6 : ui32, 1 : ui32], "3" = [3 : ui32]}>, resNames = ["out0", "end"]} {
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
    %15 = buffer %17#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i1>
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
    %24 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %23#1, %24 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %25 = buffer %result, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <>
    %26 = buffer %23#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %26, %25 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %27 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i32>
    %28:2 = fork [2] %27 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %29 = trunci %28#0 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i32> to <i2>
    %30 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %31 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %32 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs0_0"} : <>
    %33 = constant %32 {handshake.bb = 2 : ui32, handshake.name = "constant_cs0_0", value = -1 : i2} : <>, <i2>
    %34 = andi %29, %33 {handshake.bb = 2 : ui32, handshake.name = "andi1"} : <i2>
    %35 = constant %31 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = -1 : i2} : <>, <i2>
    %36 = buffer %34, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i2>
    %37 = cmpi eq, %36, %35 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i2>
    %38:3 = fork [3] %37 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %39 = buffer %28#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %38#0, %39 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %38#1, %30 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_14, %falseResult_15 = cond_br %38#2, %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %40 = mux %46#0 [%trueResult_10, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %41 = buffer %46#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i1>
    %42 = mux %41 [%trueResult_12, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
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
    %62 = buffer %40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %64 = shrsi %63, %61 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %65:3 = fork [3] %64 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %66 = trunci %65#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %67 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_7"} : <>
    %68 = constant %67 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_7", value = 1 : i32} : <>, <i32>
    %69 = buffer %45#7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %70 = addi %69, %68 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i32>
    %71 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs3_0"} : <>
    %72 = constant %71 {handshake.bb = 3 : ui32, handshake.name = "constant_cs3_0", value = -1 : i2} : <>, <i2>
    %73 = andi %66, %72 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i2>
    %74 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs4_0"} : <>
    %75 = constant %74 {handshake.bb = 3 : ui32, handshake.name = "constant_cs4_0", value = -1 : i2} : <>, <i2>
    %76 = cmpi eq, %73, %75 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i2>
    %77 = buffer %76, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i1>
    %78:3 = fork [3] %77 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i1>
    %79 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_6"} : <>
    %80 = constant %79 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_6", value = 1 : i32} : <>, <i32>
    %81 = shrsi %65#2, %80 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %82:3 = fork [3] %81 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %83 = trunci %82#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i2>
    %84 = addi %45#6, %49 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %85 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs5_0"} : <>
    %86 = constant %85 {handshake.bb = 3 : ui32, handshake.name = "constant_cs5_0", value = -1 : i2} : <>, <i2>
    %87 = andi %83, %86 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i2>
    %88 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs6_0"} : <>
    %89 = constant %88 {handshake.bb = 3 : ui32, handshake.name = "constant_cs6_0", value = -1 : i2} : <>, <i2>
    %90 = buffer %87, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i2>
    %91 = cmpi eq, %90, %89 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i2>
    %92 = buffer %65#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %93 = select %78#0[%82#2, %92] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %94 = buffer %78#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i1>
    %95 = select %94[%84, %70] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %96 = andi %78#2, %91 {handshake.bb = 3 : ui32, handshake.name = "andi10"} : <i1>
    %97 = buffer %96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i1>
    %98:3 = fork [3] %97 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %99 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_5"} : <>
    %100 = constant %99 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_5", value = 1 : i32} : <>, <i32>
    %101 = shrsi %82#1, %100 {handshake.bb = 3 : ui32, handshake.name = "shrsi2"} : <i32>
    %102:3 = fork [3] %101 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %103 = trunci %102#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %104 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs1_0"} : <>
    %105 = constant %104 {handshake.bb = 3 : ui32, handshake.name = "constant_cs1_0", value = 3 : i32} : <>, <i32>
    %106 = addi %45#5, %105 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %107 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs7_0"} : <>
    %108 = constant %107 {handshake.bb = 3 : ui32, handshake.name = "constant_cs7_0", value = -1 : i2} : <>, <i2>
    %109 = andi %103, %108 {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i2>
    %110 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs8_0"} : <>
    %111 = constant %110 {handshake.bb = 3 : ui32, handshake.name = "constant_cs8_0", value = -1 : i2} : <>, <i2>
    %112 = cmpi eq, %109, %111 {handshake.bb = 3 : ui32, handshake.name = "cmpi5"} : <i2>
    %113 = buffer %93, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %114 = select %98#2[%102#2, %113] {handshake.bb = 3 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %115 = buffer %95, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %116 = buffer %106, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %117 = select %98#1[%116, %115] {handshake.bb = 3 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %118 = buffer %112, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i1>
    %119 = andi %98#0, %118 {handshake.bb = 3 : ui32, handshake.name = "andi11"} : <i1>
    %120:3 = fork [3] %119 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i1>
    %121 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_4"} : <>
    %122 = constant %121 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_4", value = 1 : i32} : <>, <i32>
    %123 = shrsi %102#1, %122 {handshake.bb = 3 : ui32, handshake.name = "shrsi3"} : <i32>
    %124:3 = fork [3] %123 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %125 = trunci %124#0 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i32> to <i2>
    %126 = addi %45#4, %51 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %127 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs9_0"} : <>
    %128 = constant %127 {handshake.bb = 3 : ui32, handshake.name = "constant_cs9_0", value = -1 : i2} : <>, <i2>
    %129 = andi %125, %128 {handshake.bb = 3 : ui32, handshake.name = "andi5"} : <i2>
    %130 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs10_0"} : <>
    %131 = constant %130 {handshake.bb = 3 : ui32, handshake.name = "constant_cs10_0", value = -1 : i2} : <>, <i2>
    %132 = cmpi eq, %129, %131 {handshake.bb = 3 : ui32, handshake.name = "cmpi6"} : <i2>
    %133 = buffer %114, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %134 = buffer %120#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i1>
    %135 = select %134[%124#2, %133] {handshake.bb = 3 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %136 = select %120#1[%126, %117] {handshake.bb = 3 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %137 = buffer %132, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i1>
    %138 = andi %120#0, %137 {handshake.bb = 3 : ui32, handshake.name = "andi12"} : <i1>
    %139 = buffer %138, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i1>
    %140:3 = fork [3] %139 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %141 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_3"} : <>
    %142 = constant %141 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_3", value = 1 : i32} : <>, <i32>
    %143 = shrsi %124#1, %142 {handshake.bb = 3 : ui32, handshake.name = "shrsi4"} : <i32>
    %144:3 = fork [3] %143 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %145 = trunci %144#0 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i32> to <i2>
    %146 = addi %45#3, %53 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %147 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs11_0"} : <>
    %148 = constant %147 {handshake.bb = 3 : ui32, handshake.name = "constant_cs11_0", value = -1 : i2} : <>, <i2>
    %149 = andi %145, %148 {handshake.bb = 3 : ui32, handshake.name = "andi6"} : <i2>
    %150 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs12_0"} : <>
    %151 = constant %150 {handshake.bb = 3 : ui32, handshake.name = "constant_cs12_0", value = -1 : i2} : <>, <i2>
    %152 = cmpi eq, %149, %151 {handshake.bb = 3 : ui32, handshake.name = "cmpi7"} : <i2>
    %153 = select %140#2[%144#2, %135] {handshake.bb = 3 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %154 = buffer %136, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i32>
    %155 = select %140#1[%146, %154] {handshake.bb = 3 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %156 = buffer %152, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i1>
    %157 = andi %140#0, %156 {handshake.bb = 3 : ui32, handshake.name = "andi13"} : <i1>
    %158 = buffer %157, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i1>
    %159:3 = fork [3] %158 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i1>
    %160 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_2"} : <>
    %161 = constant %160 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_2", value = 1 : i32} : <>, <i32>
    %162 = shrsi %144#1, %161 {handshake.bb = 3 : ui32, handshake.name = "shrsi5"} : <i32>
    %163:3 = fork [3] %162 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %164 = trunci %163#0 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i32> to <i2>
    %165 = addi %45#2, %55 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %166 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs13_0"} : <>
    %167 = constant %166 {handshake.bb = 3 : ui32, handshake.name = "constant_cs13_0", value = -1 : i2} : <>, <i2>
    %168 = andi %164, %167 {handshake.bb = 3 : ui32, handshake.name = "andi7"} : <i2>
    %169 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs14_0"} : <>
    %170 = constant %169 {handshake.bb = 3 : ui32, handshake.name = "constant_cs14_0", value = -1 : i2} : <>, <i2>
    %171 = cmpi eq, %168, %170 {handshake.bb = 3 : ui32, handshake.name = "cmpi8"} : <i2>
    %172 = buffer %153, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i32>
    %173 = select %159#2[%163#2, %172] {handshake.bb = 3 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %174 = buffer %155, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i32>
    %175 = buffer %165, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i32>
    %176 = select %159#1[%175, %174] {handshake.bb = 3 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %177 = buffer %171, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i1>
    %178 = andi %159#0, %177 {handshake.bb = 3 : ui32, handshake.name = "andi14"} : <i1>
    %179:3 = fork [3] %178 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i1>
    %180 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_1"} : <>
    %181 = constant %180 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_1", value = 1 : i32} : <>, <i32>
    %182 = shrsi %163#1, %181 {handshake.bb = 3 : ui32, handshake.name = "shrsi6"} : <i32>
    %183:3 = fork [3] %182 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %184 = trunci %183#0 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i32> to <i2>
    %185 = addi %45#1, %57 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %186 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs15_0"} : <>
    %187 = constant %186 {handshake.bb = 3 : ui32, handshake.name = "constant_cs15_0", value = -1 : i2} : <>, <i2>
    %188 = andi %184, %187 {handshake.bb = 3 : ui32, handshake.name = "andi8"} : <i2>
    %189 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs16_0"} : <>
    %190 = constant %189 {handshake.bb = 3 : ui32, handshake.name = "constant_cs16_0", value = -1 : i2} : <>, <i2>
    %191 = cmpi eq, %188, %190 {handshake.bb = 3 : ui32, handshake.name = "cmpi9"} : <i2>
    %192 = select %179#2[%183#2, %173] {handshake.bb = 3 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %193 = select %179#1[%185, %176] {handshake.bb = 3 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %194 = buffer %191, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i1>
    %195 = andi %179#0, %194 {handshake.bb = 3 : ui32, handshake.name = "andi15"} : <i1>
    %196 = buffer %195, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <i1>
    %197:3 = fork [3] %196 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i1>
    %198 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_0"} : <>
    %199 = constant %198 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_0", value = 1 : i32} : <>, <i32>
    %200 = shrsi %183#1, %199 {handshake.bb = 3 : ui32, handshake.name = "shrsi7"} : <i32>
    %201:2 = fork [2] %200 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %202 = trunci %201#0 {handshake.bb = 3 : ui32, handshake.name = "trunci9"} : <i32> to <i2>
    %203 = addi %45#0, %59 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %204 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs17_0"} : <>
    %205 = constant %204 {handshake.bb = 3 : ui32, handshake.name = "constant_cs17_0", value = -1 : i2} : <>, <i2>
    %206 = andi %202, %205 {handshake.bb = 3 : ui32, handshake.name = "andi9"} : <i2>
    %207 = constant %47 {handshake.bb = 3 : ui32, handshake.name = "constant36", value = -1 : i2} : <>, <i2>
    %208 = cmpi eq, %206, %207 {handshake.bb = 3 : ui32, handshake.name = "cmpi10"} : <i2>
    %209 = buffer %192, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i32>
    %210 = select %197#2[%201#1, %209] {handshake.bb = 3 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %211 = buffer %193, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i32>
    %212 = buffer %197#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <i1>
    %213 = select %212[%203, %211] {handshake.bb = 3 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %214 = buffer %208, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <i1>
    %215 = andi %197#0, %214 {handshake.bb = 3 : ui32, handshake.name = "andi16"} : <i1>
    %216:3 = fork [3] %215 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %216#2, %210 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %217 = buffer %213, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer45"} : <i32>
    %218 = buffer %216#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer46"} : <i1>
    %trueResult_20, %falseResult_21 = cond_br %218, %217 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %219 = buffer %result_16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <>
    %trueResult_22, %falseResult_23 = cond_br %216#0, %219 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %220 = buffer %223#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer51"} : <i1>
    %221 = mux %220 [%falseResult_13, %falseResult_21] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %222 = mux %223#1 [%falseResult_11, %falseResult_19] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result_24, %index_25 = control_merge [%falseResult_15, %falseResult_23]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %223:2 = fork [2] %index_25 {handshake.bb = 4 : ui32, handshake.name = "fork29"} : <i1>
    %224 = source {handshake.bb = 4 : ui32, handshake.name = "source12"} : <>
    %225 = constant %224 {handshake.bb = 4 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %226 = buffer %222, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer49"} : <i32>
    %227 = buffer %226, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer50"} : <i32>
    %228 = addi %227, %225 {handshake.bb = 4 : ui32, handshake.name = "addi8"} : <i32>
    %229 = buffer %221, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer47"} : <i32>
    %230 = buffer %229, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer48"} : <i32>
    %231 = buffer %trueResult_4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer6"} : <i32>
    %232 = buffer %trueResult_6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer8"} : <i32>
    %233 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %234 = constant %233 {handshake.bb = 5 : ui32, handshake.name = "constant21", value = 1 : i32} : <>, <i32>
    %235 = shrsi %231, %234 {handshake.bb = 5 : ui32, handshake.name = "shrsi8"} : <i32>
    %236 = buffer %243#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer58"} : <i1>
    %237 = mux %236 [%230, %232] {handshake.bb = 6 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %238 = mux %243#1 [%228, %235] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %239 = buffer %238, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer54"} : <i32>
    %240 = buffer %239, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer55"} : <i32>
    %241:2 = fork [2] %240 {handshake.bb = 6 : ui32, handshake.name = "fork30"} : <i32>
    %result_26, %index_27 = control_merge [%result_24, %trueResult_8]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %242 = buffer %index_27, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer57"} : <i1>
    %243:2 = fork [2] %242 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i1>
    %244 = source {handshake.bb = 6 : ui32, handshake.name = "source_cs18_1"} : <>
    %245 = constant %244 {handshake.bb = 6 : ui32, handshake.name = "constant_cs18_1", value = 1 : i32} : <>, <i32>
    %246 = buffer %237, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer52"} : <i32>
    %247 = buffer %246, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer53"} : <i32>
    %248 = addi %247, %245 {handshake.bb = 6 : ui32, handshake.name = "addi9"} : <i32>
    %249 = source {handshake.bb = 6 : ui32, handshake.name = "source_cs18_0"} : <>
    %250 = constant %249 {handshake.bb = 6 : ui32, handshake.name = "constant_cs18_0", value = 1 : i32} : <>, <i32>
    %251 = cmpi sgt, %241#1, %250 {handshake.bb = 6 : ui32, handshake.name = "cmpi11"} : <i32>
    %252:3 = fork [3] %251 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %252#2, %241#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink3"} : <i32>
    %253 = buffer %252#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer59"} : <i1>
    %trueResult_30, %falseResult_31 = cond_br %253, %248 {handshake.bb = 6 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %254 = buffer %result_26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer56"} : <>
    %trueResult_32, %falseResult_33 = cond_br %252#0, %254 {handshake.bb = 6 : ui32, handshake.name = "cond_br19"} : <i1>, <>
    %255 = mux %index_35 [%7, %falseResult_31] {handshake.bb = 7 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_34, %index_35 = control_merge [%falseResult_3, %falseResult_33]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>] to <>, <i1>
    sink %result_34 {handshake.name = "sink4"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %255, %0#1 : <i32>, <>
  }
}

