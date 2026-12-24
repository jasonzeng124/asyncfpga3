module {
  handshake.func @branchloop(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.16666666999999999 : f64, "1" = 1.000000e-01 : f64, "2" = 5.000000e-02 : f64, "3" = 1.000000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [5 : ui32, 6 : ui32, 1 : ui32], "1" = [2 : ui32, 4 : ui32, 6 : ui32, 1 : ui32], "2" = [2 : ui32, 3 : ui32, 4 : ui32, 6 : ui32, 1 : ui32], "3" = [3 : ui32]}>, resNames = ["out0", "end"]} {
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
    %10 = mux %17#0 [%trueResult, %trueResult_28] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %13:2 = fork [2] %12 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %14 = trunci %13#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %15 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %16 = mux %17#1 [%9, %trueResult_30] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%trueResult_2, %trueResult_32]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %17:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %20 = andi %14, %15 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %21 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %22 = buffer %20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %23 = cmpi eq, %22, %21 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %24 = buffer %23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %25:3 = fork [3] %24 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %26 = buffer %13#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %25#0, %26 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %27 = buffer %16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %28 = buffer %27, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %25#1, %28 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %29 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %trueResult_8, %falseResult_9 = cond_br %25#2, %29 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %30 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i32>
    %31:2 = fork [2] %30 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %32 = trunci %31#0 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i32> to <i2>
    %33 = buffer %falseResult_9, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <>
    %34 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %35 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs0_0"} : <>
    %36 = constant %35 {handshake.bb = 2 : ui32, handshake.name = "constant_cs0_0", value = -1 : i2} : <>, <i2>
    %37 = andi %32, %36 {handshake.bb = 2 : ui32, handshake.name = "andi1"} : <i2>
    %38 = constant %34 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = -1 : i2} : <>, <i2>
    %39 = buffer %37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i2>
    %40 = cmpi eq, %39, %38 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i2>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i1>
    %42:3 = fork [3] %41 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %43 = buffer %31#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %42#0, %43 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %44 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %42#1, %44 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_14, %falseResult_15 = cond_br %42#2, %33 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %45 = mux %50#0 [%trueResult_10, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %46 = mux %50#1 [%trueResult_12, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %49:8 = fork [8] %48 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i32>
    %result_16, %index_17 = control_merge [%trueResult_14, %trueResult_22]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %50:2 = fork [2] %index_17 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i1>
    %51 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %52 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %53 = constant %52 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 2 : i32} : <>, <i32>
    %54 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %55 = constant %54 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 4 : i32} : <>, <i32>
    %56 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %57 = constant %56 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 5 : i32} : <>, <i32>
    %58 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %59 = constant %58 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 6 : i32} : <>, <i32>
    %60 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %61 = constant %60 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 7 : i32} : <>, <i32>
    %62 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %63 = constant %62 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 8 : i32} : <>, <i32>
    %64 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_8"} : <>
    %65 = constant %64 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_8", value = 1 : i32} : <>, <i32>
    %66 = buffer %45, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %67 = shrsi %66, %65 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %69:3 = fork [3] %68 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %70 = trunci %69#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %71 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_7"} : <>
    %72 = constant %71 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_7", value = 1 : i32} : <>, <i32>
    %73 = addi %49#7, %72 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i32>
    %74 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs3_0"} : <>
    %75 = constant %74 {handshake.bb = 3 : ui32, handshake.name = "constant_cs3_0", value = -1 : i2} : <>, <i2>
    %76 = andi %70, %75 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i2>
    %77 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs4_0"} : <>
    %78 = constant %77 {handshake.bb = 3 : ui32, handshake.name = "constant_cs4_0", value = -1 : i2} : <>, <i2>
    %79 = buffer %76, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i2>
    %80 = cmpi eq, %79, %78 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i2>
    %81 = buffer %80, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i1>
    %82:3 = fork [3] %81 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i1>
    %83 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_6"} : <>
    %84 = constant %83 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_6", value = 1 : i32} : <>, <i32>
    %85 = shrsi %69#2, %84 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %86:3 = fork [3] %85 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %87 = trunci %86#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i2>
    %88 = addi %49#6, %53 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %89 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs5_0"} : <>
    %90 = constant %89 {handshake.bb = 3 : ui32, handshake.name = "constant_cs5_0", value = -1 : i2} : <>, <i2>
    %91 = andi %87, %90 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i2>
    %92 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs6_0"} : <>
    %93 = constant %92 {handshake.bb = 3 : ui32, handshake.name = "constant_cs6_0", value = -1 : i2} : <>, <i2>
    %94 = buffer %91, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i2>
    %95 = cmpi eq, %94, %93 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i2>
    %96 = buffer %69#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %97 = select %82#0[%86#2, %96] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %98 = buffer %73, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %99 = buffer %88, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %100 = select %82#1[%99, %98] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %101 = buffer %95, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i1>
    %102 = andi %82#2, %101 {handshake.bb = 3 : ui32, handshake.name = "andi10"} : <i1>
    %103 = buffer %102, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i1>
    %104:3 = fork [3] %103 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %105 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_5"} : <>
    %106 = constant %105 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_5", value = 1 : i32} : <>, <i32>
    %107 = shrsi %86#1, %106 {handshake.bb = 3 : ui32, handshake.name = "shrsi2"} : <i32>
    %108:3 = fork [3] %107 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %109 = trunci %108#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %110 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs1_0"} : <>
    %111 = constant %110 {handshake.bb = 3 : ui32, handshake.name = "constant_cs1_0", value = 3 : i32} : <>, <i32>
    %112 = addi %49#5, %111 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %113 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs7_0"} : <>
    %114 = constant %113 {handshake.bb = 3 : ui32, handshake.name = "constant_cs7_0", value = -1 : i2} : <>, <i2>
    %115 = andi %109, %114 {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i2>
    %116 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs8_0"} : <>
    %117 = constant %116 {handshake.bb = 3 : ui32, handshake.name = "constant_cs8_0", value = -1 : i2} : <>, <i2>
    %118 = buffer %115, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i2>
    %119 = cmpi eq, %118, %117 {handshake.bb = 3 : ui32, handshake.name = "cmpi5"} : <i2>
    %120 = buffer %97, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i32>
    %121 = select %104#2[%108#2, %120] {handshake.bb = 3 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %122 = buffer %100, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %123 = buffer %112, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i32>
    %124 = select %104#1[%123, %122] {handshake.bb = 3 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %125 = buffer %119, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i1>
    %126 = andi %104#0, %125 {handshake.bb = 3 : ui32, handshake.name = "andi11"} : <i1>
    %127 = buffer %126, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i1>
    %128:3 = fork [3] %127 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i1>
    %129 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_4"} : <>
    %130 = constant %129 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_4", value = 1 : i32} : <>, <i32>
    %131 = shrsi %108#1, %130 {handshake.bb = 3 : ui32, handshake.name = "shrsi3"} : <i32>
    %132:3 = fork [3] %131 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %133 = trunci %132#0 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i32> to <i2>
    %134 = addi %49#4, %55 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %135 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs9_0"} : <>
    %136 = constant %135 {handshake.bb = 3 : ui32, handshake.name = "constant_cs9_0", value = -1 : i2} : <>, <i2>
    %137 = andi %133, %136 {handshake.bb = 3 : ui32, handshake.name = "andi5"} : <i2>
    %138 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs10_0"} : <>
    %139 = constant %138 {handshake.bb = 3 : ui32, handshake.name = "constant_cs10_0", value = -1 : i2} : <>, <i2>
    %140 = buffer %137, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i2>
    %141 = cmpi eq, %140, %139 {handshake.bb = 3 : ui32, handshake.name = "cmpi6"} : <i2>
    %142 = buffer %121, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i32>
    %143 = select %128#2[%132#2, %142] {handshake.bb = 3 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %144 = buffer %124, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i32>
    %145 = buffer %134, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i32>
    %146 = select %128#1[%145, %144] {handshake.bb = 3 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %147 = buffer %141, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i1>
    %148 = andi %128#0, %147 {handshake.bb = 3 : ui32, handshake.name = "andi12"} : <i1>
    %149 = buffer %148, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i1>
    %150:3 = fork [3] %149 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %151 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_3"} : <>
    %152 = constant %151 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_3", value = 1 : i32} : <>, <i32>
    %153 = shrsi %132#1, %152 {handshake.bb = 3 : ui32, handshake.name = "shrsi4"} : <i32>
    %154:3 = fork [3] %153 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %155 = trunci %154#0 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i32> to <i2>
    %156 = addi %49#3, %57 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %157 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs11_0"} : <>
    %158 = constant %157 {handshake.bb = 3 : ui32, handshake.name = "constant_cs11_0", value = -1 : i2} : <>, <i2>
    %159 = andi %155, %158 {handshake.bb = 3 : ui32, handshake.name = "andi6"} : <i2>
    %160 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs12_0"} : <>
    %161 = constant %160 {handshake.bb = 3 : ui32, handshake.name = "constant_cs12_0", value = -1 : i2} : <>, <i2>
    %162 = buffer %159, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <i2>
    %163 = cmpi eq, %162, %161 {handshake.bb = 3 : ui32, handshake.name = "cmpi7"} : <i2>
    %164 = buffer %143, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i32>
    %165 = select %150#2[%154#2, %164] {handshake.bb = 3 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %166 = buffer %146, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i32>
    %167 = buffer %156, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <i32>
    %168 = select %150#1[%167, %166] {handshake.bb = 3 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %169 = buffer %163, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <i1>
    %170 = andi %150#0, %169 {handshake.bb = 3 : ui32, handshake.name = "andi13"} : <i1>
    %171 = buffer %170, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer47"} : <i1>
    %172:3 = fork [3] %171 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i1>
    %173 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_2"} : <>
    %174 = constant %173 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_2", value = 1 : i32} : <>, <i32>
    %175 = shrsi %154#1, %174 {handshake.bb = 3 : ui32, handshake.name = "shrsi5"} : <i32>
    %176:3 = fork [3] %175 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %177 = trunci %176#0 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i32> to <i2>
    %178 = addi %49#2, %59 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %179 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs13_0"} : <>
    %180 = constant %179 {handshake.bb = 3 : ui32, handshake.name = "constant_cs13_0", value = -1 : i2} : <>, <i2>
    %181 = andi %177, %180 {handshake.bb = 3 : ui32, handshake.name = "andi7"} : <i2>
    %182 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs14_0"} : <>
    %183 = constant %182 {handshake.bb = 3 : ui32, handshake.name = "constant_cs14_0", value = -1 : i2} : <>, <i2>
    %184 = buffer %181, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer49"} : <i2>
    %185 = cmpi eq, %184, %183 {handshake.bb = 3 : ui32, handshake.name = "cmpi8"} : <i2>
    %186 = buffer %165, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer45"} : <i32>
    %187 = select %172#2[%176#2, %186] {handshake.bb = 3 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %188 = buffer %168, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer46"} : <i32>
    %189 = buffer %178, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer48"} : <i32>
    %190 = select %172#1[%189, %188] {handshake.bb = 3 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %191 = buffer %185, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer50"} : <i1>
    %192 = andi %172#0, %191 {handshake.bb = 3 : ui32, handshake.name = "andi14"} : <i1>
    %193 = buffer %192, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer53"} : <i1>
    %194:3 = fork [3] %193 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i1>
    %195 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_1"} : <>
    %196 = constant %195 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_1", value = 1 : i32} : <>, <i32>
    %197 = shrsi %176#1, %196 {handshake.bb = 3 : ui32, handshake.name = "shrsi6"} : <i32>
    %198:3 = fork [3] %197 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %199 = trunci %198#0 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i32> to <i2>
    %200 = addi %49#1, %61 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %201 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs15_0"} : <>
    %202 = constant %201 {handshake.bb = 3 : ui32, handshake.name = "constant_cs15_0", value = -1 : i2} : <>, <i2>
    %203 = andi %199, %202 {handshake.bb = 3 : ui32, handshake.name = "andi8"} : <i2>
    %204 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs16_0"} : <>
    %205 = constant %204 {handshake.bb = 3 : ui32, handshake.name = "constant_cs16_0", value = -1 : i2} : <>, <i2>
    %206 = buffer %203, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer55"} : <i2>
    %207 = cmpi eq, %206, %205 {handshake.bb = 3 : ui32, handshake.name = "cmpi9"} : <i2>
    %208 = buffer %187, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer51"} : <i32>
    %209 = select %194#2[%198#2, %208] {handshake.bb = 3 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %210 = buffer %190, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer52"} : <i32>
    %211 = buffer %200, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer54"} : <i32>
    %212 = select %194#1[%211, %210] {handshake.bb = 3 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %213 = buffer %207, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer56"} : <i1>
    %214 = andi %194#0, %213 {handshake.bb = 3 : ui32, handshake.name = "andi15"} : <i1>
    %215 = buffer %214, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer59"} : <i1>
    %216:3 = fork [3] %215 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i1>
    %217 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_0"} : <>
    %218 = constant %217 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_0", value = 1 : i32} : <>, <i32>
    %219 = shrsi %198#1, %218 {handshake.bb = 3 : ui32, handshake.name = "shrsi7"} : <i32>
    %220:2 = fork [2] %219 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %221 = trunci %220#0 {handshake.bb = 3 : ui32, handshake.name = "trunci9"} : <i32> to <i2>
    %222 = addi %49#0, %63 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %223 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs17_0"} : <>
    %224 = constant %223 {handshake.bb = 3 : ui32, handshake.name = "constant_cs17_0", value = -1 : i2} : <>, <i2>
    %225 = andi %221, %224 {handshake.bb = 3 : ui32, handshake.name = "andi9"} : <i2>
    %226 = constant %51 {handshake.bb = 3 : ui32, handshake.name = "constant36", value = -1 : i2} : <>, <i2>
    %227 = buffer %225, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer61"} : <i2>
    %228 = cmpi eq, %227, %226 {handshake.bb = 3 : ui32, handshake.name = "cmpi10"} : <i2>
    %229 = buffer %209, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer57"} : <i32>
    %230 = select %216#2[%220#1, %229] {handshake.bb = 3 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %231 = buffer %212, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer58"} : <i32>
    %232 = buffer %222, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer60"} : <i32>
    %233 = select %216#1[%232, %231] {handshake.bb = 3 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %234 = buffer %228, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer62"} : <i1>
    %235 = andi %216#0, %234 {handshake.bb = 3 : ui32, handshake.name = "andi16"} : <i1>
    %236 = buffer %235, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer65"} : <i1>
    %237:3 = fork [3] %236 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i1>
    %238 = buffer %230, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer63"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %237#2, %238 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %239 = buffer %233, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer64"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %237#1, %239 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %240 = buffer %result_16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <>
    %trueResult_22, %falseResult_23 = cond_br %237#0, %240 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %241 = mux %243#0 [%falseResult_13, %falseResult_21] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %242 = mux %243#1 [%falseResult_11, %falseResult_19] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result_24, %index_25 = control_merge [%falseResult_15, %falseResult_23]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %243:2 = fork [2] %index_25 {handshake.bb = 4 : ui32, handshake.name = "fork29"} : <i1>
    %244 = source {handshake.bb = 4 : ui32, handshake.name = "source12"} : <>
    %245 = constant %244 {handshake.bb = 4 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %246 = buffer %242, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer68"} : <i32>
    %247 = buffer %246, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer69"} : <i32>
    %248 = addi %247, %245 {handshake.bb = 4 : ui32, handshake.name = "addi8"} : <i32>
    %249 = buffer %241, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer66"} : <i32>
    %250 = buffer %249, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer67"} : <i32>
    %251 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %252 = constant %251 {handshake.bb = 5 : ui32, handshake.name = "constant21", value = 1 : i32} : <>, <i32>
    %253 = shrsi %trueResult_4, %252 {handshake.bb = 5 : ui32, handshake.name = "shrsi8"} : <i32>
    %254 = buffer %trueResult_6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer71"} : <i32>
    %255 = mux %263#0 [%250, %254] {handshake.bb = 6 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %256 = buffer %248, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer70"} : <i32>
    %257 = buffer %253, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer72"} : <i32>
    %258 = mux %263#1 [%256, %257] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %259 = buffer %258, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer75"} : <i32>
    %260 = buffer %259, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer76"} : <i32>
    %261:2 = fork [2] %260 {handshake.bb = 6 : ui32, handshake.name = "fork30"} : <i32>
    %result_26, %index_27 = control_merge [%result_24, %trueResult_8]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %262 = buffer %index_27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer79"} : <i1>
    %263:2 = fork [2] %262 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i1>
    %264 = source {handshake.bb = 6 : ui32, handshake.name = "source_cs18_1"} : <>
    %265 = constant %264 {handshake.bb = 6 : ui32, handshake.name = "constant_cs18_1", value = 1 : i32} : <>, <i32>
    %266 = buffer %255, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer73"} : <i32>
    %267 = buffer %266, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer74"} : <i32>
    %268 = addi %267, %265 {handshake.bb = 6 : ui32, handshake.name = "addi9"} : <i32>
    %269 = source {handshake.bb = 6 : ui32, handshake.name = "source_cs18_0"} : <>
    %270 = constant %269 {handshake.bb = 6 : ui32, handshake.name = "constant_cs18_0", value = 1 : i32} : <>, <i32>
    %271 = cmpi sgt, %261#1, %270 {handshake.bb = 6 : ui32, handshake.name = "cmpi11"} : <i32>
    %272 = buffer %271, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer81"} : <i1>
    %273:3 = fork [3] %272 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i1>
    %274 = buffer %261#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer77"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %273#2, %274 {handshake.bb = 6 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink3"} : <i32>
    %275 = buffer %268, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer80"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %273#1, %275 {handshake.bb = 6 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %276 = buffer %result_26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer78"} : <>
    %trueResult_32, %falseResult_33 = cond_br %273#0, %276 {handshake.bb = 6 : ui32, handshake.name = "cond_br19"} : <i1>, <>
    %277 = mux %index_35 [%8, %falseResult_31] {handshake.bb = 7 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_34, %index_35 = control_merge [%falseResult_3, %falseResult_33]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>] to <>, <i1>
    sink %result_34 {handshake.name = "sink4"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %277, %0#1 : <i32>, <>
  }
}

