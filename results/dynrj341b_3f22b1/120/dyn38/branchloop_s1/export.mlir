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
    %9 = mux %17#0 [%trueResult, %trueResult_28] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %10:2 = fork [2] %9 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %11 = trunci %10#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %12 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %13 = buffer %trueResult_30, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i32>
    %14 = mux %17#1 [%8, %13] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %15 = buffer %trueResult_32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <>
    %result, %index = control_merge [%trueResult_2, %15]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %16 = buffer %index, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i1>
    %17:2 = fork [2] %16 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %20 = andi %11, %12 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %21 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %22 = buffer %20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i1>
    %23 = cmpi eq, %22, %21 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %24 = buffer %23, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i1>
    %25:3 = fork [3] %24 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %26 = buffer %10#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %27 = buffer %26, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %25#0, %27 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %28 = buffer %14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %29 = buffer %25#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %29, %28 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %30 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <>
    %trueResult_8, %falseResult_9 = cond_br %25#2, %30 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %31:2 = fork [2] %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %32 = trunci %31#0 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i32> to <i2>
    %33 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %34 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs0_0"} : <>
    %35 = constant %34 {handshake.bb = 2 : ui32, handshake.name = "constant_cs0_0", value = -1 : i2} : <>, <i2>
    %36 = andi %32, %35 {handshake.bb = 2 : ui32, handshake.name = "andi1"} : <i2>
    %37 = constant %33 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = -1 : i2} : <>, <i2>
    %38 = cmpi eq, %36, %37 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i2>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i1>
    %40 = buffer %39, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i1>
    %41:3 = fork [3] %40 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %42 = buffer %31#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i32>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %41#0, %43 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %44 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i32>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %41#1, %45 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %46 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <>
    %trueResult_14, %falseResult_15 = cond_br %41#2, %47 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %48 = buffer %trueResult_18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer48"} : <i32>
    %49 = mux %55#0 [%trueResult_10, %48] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %50 = buffer %trueResult_20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer49"} : <i32>
    %51 = mux %55#1 [%trueResult_12, %50] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %53:4 = fork [4] %52 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i32>
    %54 = buffer %trueResult_22, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer50"} : <>
    %result_16, %index_17 = control_merge [%trueResult_14, %54]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %55:2 = fork [2] %index_17 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i1>
    %56 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %57 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %58 = constant %57 {handshake.bb = 3 : ui32, handshake.name = "constant10", value = 2 : i32} : <>, <i32>
    %59 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %60 = constant %59 {handshake.bb = 3 : ui32, handshake.name = "constant11", value = 4 : i32} : <>, <i32>
    %61 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_4"} : <>
    %62 = constant %61 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_4", value = 1 : i32} : <>, <i32>
    %63 = shrsi %49, %62 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %64:3 = fork [3] %63 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %65 = buffer %64#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i32>
    %66 = trunci %65 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %67 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_3"} : <>
    %68 = constant %67 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_3", value = 1 : i32} : <>, <i32>
    %69 = addi %53#3, %68 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i32>
    %70 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs3_0"} : <>
    %71 = constant %70 {handshake.bb = 3 : ui32, handshake.name = "constant_cs3_0", value = -1 : i2} : <>, <i2>
    %72 = andi %66, %71 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i2>
    %73 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs4_0"} : <>
    %74 = constant %73 {handshake.bb = 3 : ui32, handshake.name = "constant_cs4_0", value = -1 : i2} : <>, <i2>
    %75 = buffer %72, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i2>
    %76 = cmpi eq, %75, %74 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i2>
    %77:3 = fork [3] %76 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i1>
    %78 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_2"} : <>
    %79 = constant %78 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_2", value = 1 : i32} : <>, <i32>
    %80 = shrsi %64#2, %79 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %81:3 = fork [3] %80 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %82 = buffer %81#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i32>
    %83 = buffer %82, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i32>
    %84 = trunci %83 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i2>
    %85 = addi %53#2, %58 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %86 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs5_0"} : <>
    %87 = constant %86 {handshake.bb = 3 : ui32, handshake.name = "constant_cs5_0", value = -1 : i2} : <>, <i2>
    %88 = andi %84, %87 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i2>
    %89 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs6_0"} : <>
    %90 = constant %89 {handshake.bb = 3 : ui32, handshake.name = "constant_cs6_0", value = -1 : i2} : <>, <i2>
    %91 = buffer %88, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i2>
    %92 = cmpi eq, %91, %90 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i2>
    %93 = buffer %64#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i32>
    %94 = buffer %81#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i32>
    %95 = buffer %94, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i32>
    %96 = select %77#0[%95, %93] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %97 = select %77#1[%85, %69] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %98 = andi %77#2, %92 {handshake.bb = 3 : ui32, handshake.name = "andi6"} : <i1>
    %99:3 = fork [3] %98 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %100 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_1"} : <>
    %101 = constant %100 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_1", value = 1 : i32} : <>, <i32>
    %102 = buffer %81#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i32>
    %103 = buffer %102, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i32>
    %104 = shrsi %103, %101 {handshake.bb = 3 : ui32, handshake.name = "shrsi2"} : <i32>
    %105:3 = fork [3] %104 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %106 = buffer %105#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i32>
    %107 = trunci %106 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %108 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs1_0"} : <>
    %109 = constant %108 {handshake.bb = 3 : ui32, handshake.name = "constant_cs1_0", value = 3 : i32} : <>, <i32>
    %110 = addi %53#1, %109 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %111 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs7_0"} : <>
    %112 = constant %111 {handshake.bb = 3 : ui32, handshake.name = "constant_cs7_0", value = -1 : i2} : <>, <i2>
    %113 = andi %107, %112 {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i2>
    %114 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs8_0"} : <>
    %115 = constant %114 {handshake.bb = 3 : ui32, handshake.name = "constant_cs8_0", value = -1 : i2} : <>, <i2>
    %116 = cmpi eq, %113, %115 {handshake.bb = 3 : ui32, handshake.name = "cmpi5"} : <i2>
    %117 = select %99#2[%105#2, %96] {handshake.bb = 3 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %118 = select %99#1[%110, %97] {handshake.bb = 3 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %119 = andi %99#0, %116 {handshake.bb = 3 : ui32, handshake.name = "andi7"} : <i1>
    %120:3 = fork [3] %119 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i1>
    %121 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_0"} : <>
    %122 = constant %121 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_0", value = 1 : i32} : <>, <i32>
    %123 = shrsi %105#1, %122 {handshake.bb = 3 : ui32, handshake.name = "shrsi3"} : <i32>
    %124:2 = fork [2] %123 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %125 = trunci %124#0 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i32> to <i2>
    %126 = addi %53#0, %60 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %127 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs9_0"} : <>
    %128 = constant %127 {handshake.bb = 3 : ui32, handshake.name = "constant_cs9_0", value = -1 : i2} : <>, <i2>
    %129 = andi %125, %128 {handshake.bb = 3 : ui32, handshake.name = "andi5"} : <i2>
    %130 = constant %56 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = -1 : i2} : <>, <i2>
    %131 = cmpi eq, %129, %130 {handshake.bb = 3 : ui32, handshake.name = "cmpi6"} : <i2>
    %132 = select %120#2[%124#1, %117] {handshake.bb = 3 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %133 = select %120#1[%126, %118] {handshake.bb = 3 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %134 = buffer %120#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i1>
    %135 = buffer %131, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <i1>
    %136 = andi %134, %135 {handshake.bb = 3 : ui32, handshake.name = "andi8"} : <i1>
    %137 = buffer %136, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer47"} : <i1>
    %138:3 = fork [3] %137 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %139 = buffer %132, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <i32>
    %140 = buffer %139, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %138#2, %140 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %141 = buffer %133, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer45"} : <i32>
    %142 = buffer %141, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer46"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %138#1, %142 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %143 = buffer %result_16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <>
    %trueResult_22, %falseResult_23 = cond_br %138#0, %143 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %144 = mux %146#0 [%falseResult_13, %falseResult_21] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %145 = mux %146#1 [%falseResult_11, %falseResult_19] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result_24, %index_25 = control_merge [%falseResult_15, %falseResult_23]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %146:2 = fork [2] %index_25 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i1>
    %147 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %148 = constant %147 {handshake.bb = 4 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %149 = addi %145, %148 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i32>
    %150 = buffer %144, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer25"} : <i32>
    %151 = buffer %149, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer26"} : <i32>
    %152 = buffer %151, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer27"} : <i32>
    %153 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %154 = constant %153 {handshake.bb = 5 : ui32, handshake.name = "constant13", value = 1 : i32} : <>, <i32>
    %155 = buffer %trueResult_4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer8"} : <i32>
    %156 = shrsi %155, %154 {handshake.bb = 5 : ui32, handshake.name = "shrsi4"} : <i32>
    %157 = buffer %trueResult_6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer9"} : <i32>
    %158 = mux %163#0 [%150, %157] {handshake.bb = 6 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %159 = mux %163#1 [%152, %156] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %160 = buffer %159, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer10"} : <i32>
    %161:2 = fork [2] %160 {handshake.bb = 6 : ui32, handshake.name = "fork22"} : <i32>
    %result_26, %index_27 = control_merge [%result_24, %trueResult_8]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %162 = buffer %index_27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer13"} : <i1>
    %163:2 = fork [2] %162 {handshake.bb = 6 : ui32, handshake.name = "fork23"} : <i1>
    %164 = source {handshake.bb = 6 : ui32, handshake.name = "source_cs10_1"} : <>
    %165 = constant %164 {handshake.bb = 6 : ui32, handshake.name = "constant_cs10_1", value = 1 : i32} : <>, <i32>
    %166 = addi %158, %165 {handshake.bb = 6 : ui32, handshake.name = "addi5"} : <i32>
    %167 = source {handshake.bb = 6 : ui32, handshake.name = "source_cs10_0"} : <>
    %168 = constant %167 {handshake.bb = 6 : ui32, handshake.name = "constant_cs10_0", value = 1 : i32} : <>, <i32>
    %169 = cmpi sgt, %161#1, %168 {handshake.bb = 6 : ui32, handshake.name = "cmpi7"} : <i32>
    %170:3 = fork [3] %169 {handshake.bb = 6 : ui32, handshake.name = "fork25"} : <i1>
    %171 = buffer %161#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer11"} : <i32>
    %172 = buffer %170#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer14"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %172, %171 {handshake.bb = 6 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink3"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %170#1, %166 {handshake.bb = 6 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %173 = buffer %result_26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer12"} : <>
    %trueResult_32, %falseResult_33 = cond_br %170#0, %173 {handshake.bb = 6 : ui32, handshake.name = "cond_br19"} : <i1>, <>
    %174 = mux %index_35 [%7, %falseResult_31] {handshake.bb = 7 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_34, %index_35 = control_merge [%falseResult_3, %falseResult_33]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>] to <>, <i1>
    sink %result_34 {handshake.name = "sink4"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %174, %0#1 : <i32>, <>
  }
}

