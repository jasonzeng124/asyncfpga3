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
    %9 = buffer %trueResult_28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %11 = mux %20#0 [%trueResult, %10] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %12:2 = fork [2] %11 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %13 = trunci %12#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %14 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %15 = buffer %trueResult_30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %17 = mux %20#1 [%8, %16] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %18 = buffer %trueResult_32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <>
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %result, %index = control_merge [%trueResult_2, %19]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %20:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %23 = andi %13, %14 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %24 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %25 = cmpi eq, %23, %24 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %26:3 = fork [3] %25 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %26#0, %12#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %26#1, %17 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %26#2, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %27:2 = fork [2] %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %28 = trunci %27#0 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i32> to <i2>
    %29 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %30 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs0_0"} : <>
    %31 = constant %30 {handshake.bb = 2 : ui32, handshake.name = "constant_cs0_0", value = -1 : i2} : <>, <i2>
    %32 = andi %28, %31 {handshake.bb = 2 : ui32, handshake.name = "andi1"} : <i2>
    %33 = constant %29 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = -1 : i2} : <>, <i2>
    %34 = cmpi eq, %32, %33 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i2>
    %35:3 = fork [3] %34 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %trueResult_10, %falseResult_11 = cond_br %35#0, %27#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %35#1, %falseResult_7 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_14, %falseResult_15 = cond_br %35#2, %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %36 = buffer %trueResult_18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %37 = buffer %36, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %38 = mux %45#0 [%trueResult_10, %37] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %39 = buffer %trueResult_20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %40 = buffer %39, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %41 = mux %45#1 [%trueResult_12, %40] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %42:4 = fork [4] %41 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i32>
    %43 = buffer %trueResult_22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <>
    %result_16, %index_17 = control_merge [%trueResult_14, %44]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %45:2 = fork [2] %index_17 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i1>
    %46 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %47 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %48 = constant %47 {handshake.bb = 3 : ui32, handshake.name = "constant10", value = 2 : i32} : <>, <i32>
    %49 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %50 = constant %49 {handshake.bb = 3 : ui32, handshake.name = "constant11", value = 4 : i32} : <>, <i32>
    %51 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_4"} : <>
    %52 = constant %51 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_4", value = 1 : i32} : <>, <i32>
    %53 = shrsi %38, %52 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %54:3 = fork [3] %53 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %55 = trunci %54#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %56 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_3"} : <>
    %57 = constant %56 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_3", value = 1 : i32} : <>, <i32>
    %58 = addi %42#3, %57 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i32>
    %59 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs3_0"} : <>
    %60 = constant %59 {handshake.bb = 3 : ui32, handshake.name = "constant_cs3_0", value = -1 : i2} : <>, <i2>
    %61 = andi %55, %60 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i2>
    %62 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs4_0"} : <>
    %63 = constant %62 {handshake.bb = 3 : ui32, handshake.name = "constant_cs4_0", value = -1 : i2} : <>, <i2>
    %64 = cmpi eq, %61, %63 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i2>
    %65:3 = fork [3] %64 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i1>
    %66 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_2"} : <>
    %67 = constant %66 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_2", value = 1 : i32} : <>, <i32>
    %68 = shrsi %54#2, %67 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %69:3 = fork [3] %68 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %70 = trunci %69#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i2>
    %71 = addi %42#2, %48 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %72 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs5_0"} : <>
    %73 = constant %72 {handshake.bb = 3 : ui32, handshake.name = "constant_cs5_0", value = -1 : i2} : <>, <i2>
    %74 = andi %70, %73 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i2>
    %75 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs6_0"} : <>
    %76 = constant %75 {handshake.bb = 3 : ui32, handshake.name = "constant_cs6_0", value = -1 : i2} : <>, <i2>
    %77 = cmpi eq, %74, %76 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i2>
    %78 = select %65#0[%69#2, %54#1] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %79 = select %65#1[%71, %58] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %80 = andi %65#2, %77 {handshake.bb = 3 : ui32, handshake.name = "andi6"} : <i1>
    %81:3 = fork [3] %80 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %82 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_1"} : <>
    %83 = constant %82 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_1", value = 1 : i32} : <>, <i32>
    %84 = shrsi %69#1, %83 {handshake.bb = 3 : ui32, handshake.name = "shrsi2"} : <i32>
    %85:3 = fork [3] %84 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %86 = trunci %85#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %87 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs1_0"} : <>
    %88 = constant %87 {handshake.bb = 3 : ui32, handshake.name = "constant_cs1_0", value = 3 : i32} : <>, <i32>
    %89 = addi %42#1, %88 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %90 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs7_0"} : <>
    %91 = constant %90 {handshake.bb = 3 : ui32, handshake.name = "constant_cs7_0", value = -1 : i2} : <>, <i2>
    %92 = andi %86, %91 {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i2>
    %93 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs8_0"} : <>
    %94 = constant %93 {handshake.bb = 3 : ui32, handshake.name = "constant_cs8_0", value = -1 : i2} : <>, <i2>
    %95 = cmpi eq, %92, %94 {handshake.bb = 3 : ui32, handshake.name = "cmpi5"} : <i2>
    %96 = select %81#2[%85#2, %78] {handshake.bb = 3 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %97 = select %81#1[%89, %79] {handshake.bb = 3 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %98 = andi %81#0, %95 {handshake.bb = 3 : ui32, handshake.name = "andi7"} : <i1>
    %99:3 = fork [3] %98 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i1>
    %100 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_0"} : <>
    %101 = constant %100 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_0", value = 1 : i32} : <>, <i32>
    %102 = shrsi %85#1, %101 {handshake.bb = 3 : ui32, handshake.name = "shrsi3"} : <i32>
    %103:2 = fork [2] %102 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %104 = trunci %103#0 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i32> to <i2>
    %105 = addi %42#0, %50 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %106 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs9_0"} : <>
    %107 = constant %106 {handshake.bb = 3 : ui32, handshake.name = "constant_cs9_0", value = -1 : i2} : <>, <i2>
    %108 = andi %104, %107 {handshake.bb = 3 : ui32, handshake.name = "andi5"} : <i2>
    %109 = constant %46 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = -1 : i2} : <>, <i2>
    %110 = cmpi eq, %108, %109 {handshake.bb = 3 : ui32, handshake.name = "cmpi6"} : <i2>
    %111 = select %99#2[%103#1, %96] {handshake.bb = 3 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %112 = select %99#1[%105, %97] {handshake.bb = 3 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %113 = andi %99#0, %110 {handshake.bb = 3 : ui32, handshake.name = "andi8"} : <i1>
    %114:3 = fork [3] %113 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %114#2, %111 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_20, %falseResult_21 = cond_br %114#1, %112 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %trueResult_22, %falseResult_23 = cond_br %114#0, %result_16 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %115 = mux %117#0 [%falseResult_13, %falseResult_21] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %116 = mux %117#1 [%falseResult_11, %falseResult_19] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result_24, %index_25 = control_merge [%falseResult_15, %falseResult_23]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %117:2 = fork [2] %index_25 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i1>
    %118 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %119 = constant %118 {handshake.bb = 4 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %120 = addi %116, %119 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i32>
    %121 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %122 = constant %121 {handshake.bb = 5 : ui32, handshake.name = "constant13", value = 1 : i32} : <>, <i32>
    %123 = shrsi %trueResult_4, %122 {handshake.bb = 5 : ui32, handshake.name = "shrsi4"} : <i32>
    %124 = mux %127#0 [%115, %trueResult_6] {handshake.bb = 6 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %125 = mux %127#1 [%120, %123] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %126:2 = fork [2] %125 {handshake.bb = 6 : ui32, handshake.name = "fork22"} : <i32>
    %result_26, %index_27 = control_merge [%result_24, %trueResult_8]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %127:2 = fork [2] %index_27 {handshake.bb = 6 : ui32, handshake.name = "fork23"} : <i1>
    %128 = source {handshake.bb = 6 : ui32, handshake.name = "source_cs10_1"} : <>
    %129 = constant %128 {handshake.bb = 6 : ui32, handshake.name = "constant_cs10_1", value = 1 : i32} : <>, <i32>
    %130 = addi %124, %129 {handshake.bb = 6 : ui32, handshake.name = "addi5"} : <i32>
    %131 = source {handshake.bb = 6 : ui32, handshake.name = "source_cs10_0"} : <>
    %132 = constant %131 {handshake.bb = 6 : ui32, handshake.name = "constant_cs10_0", value = 1 : i32} : <>, <i32>
    %133 = cmpi sgt, %126#1, %132 {handshake.bb = 6 : ui32, handshake.name = "cmpi7"} : <i32>
    %134:3 = fork [3] %133 {handshake.bb = 6 : ui32, handshake.name = "fork25"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %134#2, %126#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink3"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %134#1, %130 {handshake.bb = 6 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %trueResult_32, %falseResult_33 = cond_br %134#0, %result_26 {handshake.bb = 6 : ui32, handshake.name = "cond_br19"} : <i1>, <>
    %135 = mux %index_35 [%7, %falseResult_31] {handshake.bb = 7 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_34, %index_35 = control_merge [%falseResult_3, %falseResult_33]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>] to <>, <i1>
    sink %result_34 {handshake.name = "sink4"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %135, %0#1 : <i32>, <>
  }
}

