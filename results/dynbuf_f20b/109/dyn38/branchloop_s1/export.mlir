module {
  handshake.func @branchloop(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.16666666999999999 : f64, "1" = 1.000000e-01 : f64, "2" = 6.250000e-02 : f64, "3" = 0.16666666999999999 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [5 : ui32, 6 : ui32, 1 : ui32], "1" = [2 : ui32, 4 : ui32, 6 : ui32, 1 : ui32], "2" = [2 : ui32, 3 : ui32, 4 : ui32, 6 : ui32, 1 : ui32], "3" = [3 : ui32]}>, resNames = ["out0", "end"]} {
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
    %10 = buffer %trueResult_28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i32>
    %11 = mux %17#0 [%trueResult, %10] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %13:2 = fork [2] %12 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %14 = trunci %13#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %15 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %16 = mux %17#1 [%9, %trueResult_30] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%trueResult_2, %trueResult_32]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %17:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %20 = buffer %14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i1>
    %21 = andi %20, %15 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %22 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %23 = buffer %21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %24 = cmpi eq, %23, %22 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %25 = buffer %24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %26:3 = fork [3] %25 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %27 = buffer %13#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %26#0, %27 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %28 = buffer %16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %26#1, %29 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %30 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %trueResult_8, %falseResult_9 = cond_br %26#2, %30 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %31:2 = fork [2] %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %32 = buffer %31#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i32>
    %33 = trunci %32 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i32> to <i2>
    %34 = buffer %falseResult_9, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <>
    %35 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %36 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs0_0"} : <>
    %37 = constant %36 {handshake.bb = 2 : ui32, handshake.name = "constant_cs0_0", value = -1 : i2} : <>, <i2>
    %38 = andi %33, %37 {handshake.bb = 2 : ui32, handshake.name = "andi1"} : <i2>
    %39 = constant %35 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = -1 : i2} : <>, <i2>
    %40 = buffer %38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i2>
    %41 = cmpi eq, %40, %39 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i2>
    %42:3 = fork [3] %41 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %43 = buffer %31#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %44 = buffer %42#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i1>
    %trueResult_10, %falseResult_11 = cond_br %44, %43 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %45 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %46 = buffer %42#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i1>
    %trueResult_12, %falseResult_13 = cond_br %46, %45 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %47 = buffer %42#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %47, %34 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %48 = mux %53#0 [%trueResult_10, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %49 = mux %53#1 [%trueResult_12, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %52:4 = fork [4] %51 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i32>
    %result_16, %index_17 = control_merge [%trueResult_14, %trueResult_22]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %53:2 = fork [2] %index_17 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i1>
    %54 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %55 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %56 = constant %55 {handshake.bb = 3 : ui32, handshake.name = "constant10", value = 2 : i32} : <>, <i32>
    %57 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %58 = constant %57 {handshake.bb = 3 : ui32, handshake.name = "constant11", value = 4 : i32} : <>, <i32>
    %59 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_4"} : <>
    %60 = constant %59 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_4", value = 1 : i32} : <>, <i32>
    %61 = buffer %48, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %62 = shrsi %61, %60 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %64:3 = fork [3] %63 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %65 = trunci %64#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %66 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_3"} : <>
    %67 = constant %66 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_3", value = 1 : i32} : <>, <i32>
    %68 = addi %52#3, %67 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i32>
    %69 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs3_0"} : <>
    %70 = constant %69 {handshake.bb = 3 : ui32, handshake.name = "constant_cs3_0", value = -1 : i2} : <>, <i2>
    %71 = andi %65, %70 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i2>
    %72 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs4_0"} : <>
    %73 = constant %72 {handshake.bb = 3 : ui32, handshake.name = "constant_cs4_0", value = -1 : i2} : <>, <i2>
    %74 = buffer %71, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i2>
    %75 = cmpi eq, %74, %73 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i2>
    %76 = buffer %75, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i1>
    %77:3 = fork [3] %76 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i1>
    %78 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_2"} : <>
    %79 = constant %78 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_2", value = 1 : i32} : <>, <i32>
    %80 = shrsi %64#2, %79 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %81:3 = fork [3] %80 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %82 = trunci %81#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i2>
    %83 = addi %52#2, %56 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %84 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs5_0"} : <>
    %85 = constant %84 {handshake.bb = 3 : ui32, handshake.name = "constant_cs5_0", value = -1 : i2} : <>, <i2>
    %86 = andi %82, %85 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i2>
    %87 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs6_0"} : <>
    %88 = constant %87 {handshake.bb = 3 : ui32, handshake.name = "constant_cs6_0", value = -1 : i2} : <>, <i2>
    %89 = buffer %86, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i2>
    %90 = cmpi eq, %89, %88 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i2>
    %91 = buffer %64#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %92 = select %77#0[%81#2, %91] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %93 = buffer %68, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %94 = buffer %83, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %95 = select %77#1[%94, %93] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %96 = buffer %90, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i1>
    %97 = andi %77#2, %96 {handshake.bb = 3 : ui32, handshake.name = "andi6"} : <i1>
    %98 = buffer %97, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i1>
    %99:3 = fork [3] %98 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %100 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_1"} : <>
    %101 = constant %100 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_1", value = 1 : i32} : <>, <i32>
    %102 = shrsi %81#1, %101 {handshake.bb = 3 : ui32, handshake.name = "shrsi2"} : <i32>
    %103:3 = fork [3] %102 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %104 = trunci %103#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %105 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs1_0"} : <>
    %106 = constant %105 {handshake.bb = 3 : ui32, handshake.name = "constant_cs1_0", value = 3 : i32} : <>, <i32>
    %107 = addi %52#1, %106 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %108 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs7_0"} : <>
    %109 = constant %108 {handshake.bb = 3 : ui32, handshake.name = "constant_cs7_0", value = -1 : i2} : <>, <i2>
    %110 = andi %104, %109 {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i2>
    %111 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs8_0"} : <>
    %112 = constant %111 {handshake.bb = 3 : ui32, handshake.name = "constant_cs8_0", value = -1 : i2} : <>, <i2>
    %113 = buffer %110, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i2>
    %114 = cmpi eq, %113, %112 {handshake.bb = 3 : ui32, handshake.name = "cmpi5"} : <i2>
    %115 = buffer %92, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i32>
    %116 = select %99#2[%103#2, %115] {handshake.bb = 3 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %117 = buffer %95, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i32>
    %118 = buffer %107, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i32>
    %119 = select %99#1[%118, %117] {handshake.bb = 3 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %120 = buffer %114, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i1>
    %121 = andi %99#0, %120 {handshake.bb = 3 : ui32, handshake.name = "andi7"} : <i1>
    %122 = buffer %121, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i1>
    %123:3 = fork [3] %122 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i1>
    %124 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_0"} : <>
    %125 = constant %124 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_0", value = 1 : i32} : <>, <i32>
    %126 = shrsi %103#1, %125 {handshake.bb = 3 : ui32, handshake.name = "shrsi3"} : <i32>
    %127:2 = fork [2] %126 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %128 = trunci %127#0 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i32> to <i2>
    %129 = addi %52#0, %58 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %130 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs9_0"} : <>
    %131 = constant %130 {handshake.bb = 3 : ui32, handshake.name = "constant_cs9_0", value = -1 : i2} : <>, <i2>
    %132 = andi %128, %131 {handshake.bb = 3 : ui32, handshake.name = "andi5"} : <i2>
    %133 = constant %54 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = -1 : i2} : <>, <i2>
    %134 = buffer %132, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i2>
    %135 = cmpi eq, %134, %133 {handshake.bb = 3 : ui32, handshake.name = "cmpi6"} : <i2>
    %136 = buffer %116, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i32>
    %137 = select %123#2[%127#1, %136] {handshake.bb = 3 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %138 = buffer %119, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i32>
    %139 = buffer %129, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i32>
    %140 = select %123#1[%139, %138] {handshake.bb = 3 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %141 = buffer %135, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i1>
    %142 = andi %123#0, %141 {handshake.bb = 3 : ui32, handshake.name = "andi8"} : <i1>
    %143 = buffer %142, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <i1>
    %144:3 = fork [3] %143 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %145 = buffer %137, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %144#2, %145 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %146 = buffer %140, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %144#1, %146 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %147 = buffer %result_16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <>
    %trueResult_22, %falseResult_23 = cond_br %144#0, %147 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %148 = mux %150#0 [%falseResult_13, %falseResult_21] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %149 = mux %150#1 [%falseResult_11, %falseResult_19] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result_24, %index_25 = control_merge [%falseResult_15, %falseResult_23]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %150:2 = fork [2] %index_25 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i1>
    %151 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %152 = constant %151 {handshake.bb = 4 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %153 = buffer %149, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer46"} : <i32>
    %154 = buffer %153, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer47"} : <i32>
    %155 = addi %154, %152 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i32>
    %156 = buffer %148, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer44"} : <i32>
    %157 = buffer %156, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer45"} : <i32>
    %158 = buffer %155, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer48"} : <i32>
    %159 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %160 = constant %159 {handshake.bb = 5 : ui32, handshake.name = "constant13", value = 1 : i32} : <>, <i32>
    %161 = shrsi %trueResult_4, %160 {handshake.bb = 5 : ui32, handshake.name = "shrsi4"} : <i32>
    %162 = buffer %trueResult_6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer49"} : <i32>
    %163 = mux %170#0 [%157, %162] {handshake.bb = 6 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %164 = buffer %161, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer50"} : <i32>
    %165 = mux %170#1 [%158, %164] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %166 = buffer %165, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer53"} : <i32>
    %167 = buffer %166, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer54"} : <i32>
    %168:2 = fork [2] %167 {handshake.bb = 6 : ui32, handshake.name = "fork22"} : <i32>
    %result_26, %index_27 = control_merge [%result_24, %trueResult_8]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %169 = buffer %index_27, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer56"} : <i1>
    %170:2 = fork [2] %169 {handshake.bb = 6 : ui32, handshake.name = "fork23"} : <i1>
    %171 = source {handshake.bb = 6 : ui32, handshake.name = "source_cs10_1"} : <>
    %172 = constant %171 {handshake.bb = 6 : ui32, handshake.name = "constant_cs10_1", value = 1 : i32} : <>, <i32>
    %173 = buffer %163, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer51"} : <i32>
    %174 = buffer %173, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer52"} : <i32>
    %175 = addi %174, %172 {handshake.bb = 6 : ui32, handshake.name = "addi5"} : <i32>
    %176 = source {handshake.bb = 6 : ui32, handshake.name = "source_cs10_0"} : <>
    %177 = constant %176 {handshake.bb = 6 : ui32, handshake.name = "constant_cs10_0", value = 1 : i32} : <>, <i32>
    %178 = cmpi sgt, %168#1, %177 {handshake.bb = 6 : ui32, handshake.name = "cmpi7"} : <i32>
    %179:3 = fork [3] %178 {handshake.bb = 6 : ui32, handshake.name = "fork25"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %179#2, %168#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink3"} : <i32>
    %180 = buffer %175, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer57"} : <i32>
    %181 = buffer %179#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer59"} : <i1>
    %trueResult_30, %falseResult_31 = cond_br %181, %180 {handshake.bb = 6 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %182 = buffer %result_26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer55"} : <>
    %183 = buffer %179#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer58"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %183, %182 {handshake.bb = 6 : ui32, handshake.name = "cond_br19"} : <i1>, <>
    %184 = mux %index_35 [%8, %falseResult_31] {handshake.bb = 7 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_34, %index_35 = control_merge [%falseResult_3, %falseResult_33]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>] to <>, <i1>
    sink %result_34 {handshake.name = "sink4"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %184, %0#1 : <i32>, <>
  }
}

