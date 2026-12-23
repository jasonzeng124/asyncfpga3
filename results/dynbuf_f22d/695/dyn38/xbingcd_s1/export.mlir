module {
  handshake.func @xbingcd(%arg0: !handshake.channel<i64>, %arg1: !handshake.channel<i64>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "b", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:5 = fork [5] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i64>
    %2 = constant %0#4 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i64} : <>, <i64>
    %3 = cmpi eq, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i64>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer104"} : <i1>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 0 : ui32, handshake.name = "buffer105"} : <i1>
    %6:5 = fork [5] %5 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %7 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = true} : <>, <i1>
    %trueResult, %falseResult = cond_br %6#0, %7 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    %8 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i64>
    %9 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i64>
    %10 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_0, %falseResult_1 = cond_br %6#1, %10 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <i1>
    %11 = extui %falseResult_1 {handshake.bb = 0 : ui32, handshake.name = "extui2"} : <i1> to <i64>
    %12 = extui %trueResult_0 {handshake.bb = 0 : ui32, handshake.name = "extui3"} : <i1> to <i64>
    %trueResult_2, %falseResult_3 = cond_br %6#4, %0#3 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    %trueResult_4, %falseResult_5 = cond_br %6#3, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i64>
    %13:2 = fork [2] %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "fork3"} : <i64>
    sink %trueResult_4 {handshake.name = "sink0"} : <i64>
    %trueResult_6, %falseResult_7 = cond_br %6#2, %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br6"} : <i1>, <i64>
    sink %trueResult_6 {handshake.name = "sink1"} : <i64>
    %14 = mux %31#0 [%13#1, %falseResult_15] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %15 = mux %31#1 [%11, %falseResult_11] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %18:2 = fork [2] %17 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i64>
    %19 = mux %31#2 [%8, %falseResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i64>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i64>
    %22:4 = fork [4] %21 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i64>
    %23 = trunci %22#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i1>
    %24 = mux %31#3 [%13#0, %falseResult_17] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i64>, <i64>] to <i64>
    %25 = buffer %24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i64>
    %26 = buffer %25, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i64>
    %27:5 = fork [5] %26 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i64>
    %28 = mux %31#4 [%falseResult_7, %falseResult_19] {handshake.bb = 1 : ui32, handshake.name = "mux4"} : <i1>, [<i64>, <i64>] to <i64>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i64>
    %30:9 = fork [9] %29 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i64>
    %result, %index = control_merge [%falseResult_3, %falseResult_13]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %31:5 = fork [5] %index {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i1>
    %32 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %33 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %34 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %35 = constant %34 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %36 = andi %23, %35 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %37 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %38 = constant %37 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = false} : <>, <i1>
    %39 = cmpi eq, %36, %38 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %40 = buffer %39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i1>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i1>
    %42:2 = fork [2] %41 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %43 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_19"} : <>
    %44 = constant %43 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_19", value = 1 : i64} : <>, <i64>
    %45 = shrui %22#3, %44 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i64>
    %46 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_18"} : <>
    %47 = constant %46 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_18", value = 1 : i64} : <>, <i64>
    %48 = shrui %18#1, %47 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i64>
    %49 = xori %22#2, %30#8 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i64>
    %50 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_17"} : <>
    %51 = constant %50 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_17", value = 1 : i64} : <>, <i64>
    %52 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i64>
    %53 = shrui %52, %51 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i64>
    %54 = andi %22#1, %30#7 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i64>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i64>
    %56 = addi %53, %55 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i64>
    %57 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_16"} : <>
    %58 = constant %57 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_16", value = 1 : i64} : <>, <i64>
    %59 = shrui %18#0, %58 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i64>
    %60 = addi %59, %27#4 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i64>
    %61 = buffer %45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i64>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i64>
    %63 = buffer %56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i64>
    %64 = buffer %63, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i64>
    %65 = select %42#0[%62, %64] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %66:5 = fork [5] %65 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %67 = trunci %66#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i64> to <i1>
    %68 = select %42#1[%48, %60] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %69 = buffer %68, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i64>
    %70 = buffer %69, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i64>
    %71:3 = fork [3] %70 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %72 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_15"} : <>
    %73 = constant %72 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_15", value = 1 : i64} : <>, <i64>
    %74 = buffer %14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i64>
    %75 = buffer %74, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %76 = shrui %75, %73 {handshake.bb = 1 : ui32, handshake.name = "shrui4"} : <i64>
    %77:4 = fork [4] %76 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %78 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_4"} : <>
    %79 = constant %78 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_4", value = 0 : i64} : <>, <i64>
    %80 = cmpi eq, %77#3, %79 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %81 = buffer %80, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i1>
    %82 = buffer %81, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i1>
    %83:4 = fork [4] %82 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %84 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %85 = constant %84 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = true} : <>, <i1>
    %86 = andi %67, %85 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %87 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %88 = constant %87 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = false} : <>, <i1>
    %89 = cmpi eq, %86, %88 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %90 = buffer %89, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i1>
    %91 = buffer %90, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i1>
    %92:2 = fork [2] %91 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %93 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_14"} : <>
    %94 = constant %93 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_14", value = 1 : i64} : <>, <i64>
    %95 = shrui %66#4, %94 {handshake.bb = 1 : ui32, handshake.name = "shrui5"} : <i64>
    %96 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_13"} : <>
    %97 = constant %96 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_13", value = 1 : i64} : <>, <i64>
    %98 = shrui %71#2, %97 {handshake.bb = 1 : ui32, handshake.name = "shrui6"} : <i64>
    %99 = buffer %30#6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i64>
    %100 = xori %66#3, %99 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i64>
    %101 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_12"} : <>
    %102 = constant %101 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_12", value = 1 : i64} : <>, <i64>
    %103 = shrui %100, %102 {handshake.bb = 1 : ui32, handshake.name = "shrui7"} : <i64>
    %104 = buffer %30#5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i64>
    %105 = andi %66#2, %104 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i64>
    %106 = buffer %103, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i64>
    %107 = buffer %106, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i64>
    %108 = buffer %105, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i64>
    %109 = buffer %108, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i64>
    %110 = addi %107, %109 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i64>
    %111 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_11"} : <>
    %112 = constant %111 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_11", value = 1 : i64} : <>, <i64>
    %113 = shrui %71#1, %112 {handshake.bb = 1 : ui32, handshake.name = "shrui8"} : <i64>
    %114 = buffer %27#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i64>
    %115 = addi %113, %114 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %116 = select %92#0[%95, %110] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %117:5 = fork [5] %116 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i64>
    %118 = trunci %117#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i1>
    %119 = select %92#1[%98, %115] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %120 = buffer %119, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i64>
    %121 = buffer %120, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i64>
    %122:3 = fork [3] %121 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i64>
    %123 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_10"} : <>
    %124 = constant %123 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_10", value = 1 : i64} : <>, <i64>
    %125 = shrui %77#2, %124 {handshake.bb = 1 : ui32, handshake.name = "shrui9"} : <i64>
    %126:3 = fork [3] %125 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i64>
    %127 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_3"} : <>
    %128 = constant %127 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_3", value = 0 : i64} : <>, <i64>
    %129 = cmpi eq, %126#2, %128 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %130 = buffer %117#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i64>
    %131 = buffer %130, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i64>
    %132 = select %83#3[%66#1, %131] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %133 = select %83#2[%71#0, %122#2] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i64>
    %134 = buffer %126#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i64>
    %135 = buffer %134, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i64>
    %136 = select %83#1[%77#1, %135] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i64>
    %137 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_2"} : <>
    %138 = constant %137 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_2", value = 0 : i64} : <>, <i64>
    %139 = buffer %77#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i64>
    %140 = buffer %139, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i64>
    %141 = cmpi ne, %140, %138 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i64>
    %142 = buffer %129, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i1>
    %143 = buffer %142, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i1>
    %144 = andi %141, %143 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %145 = ori %83#0, %144 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %146 = buffer %145, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i1>
    %147 = buffer %146, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i1>
    %148:5 = fork [5] %147 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i1>
    %149 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %150 = constant %149 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = true} : <>, <i1>
    %151 = buffer %118, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i1>
    %152 = buffer %151, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i1>
    %153 = andi %152, %150 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %154 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %155 = constant %154 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = false} : <>, <i1>
    %156 = cmpi eq, %153, %155 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %157 = buffer %156, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i1>
    %158:2 = fork [2] %157 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i1>
    %159 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_9"} : <>
    %160 = constant %159 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_9", value = 1 : i64} : <>, <i64>
    %161 = buffer %117#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i64>
    %162 = buffer %161, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i64>
    %163 = shrui %162, %160 {handshake.bb = 1 : ui32, handshake.name = "shrui10"} : <i64>
    %164 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %165 = constant %164 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 1 : i64} : <>, <i64>
    %166 = shrui %122#1, %165 {handshake.bb = 1 : ui32, handshake.name = "shrui11"} : <i64>
    %167 = buffer %30#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i64>
    %168 = buffer %117#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i64>
    %169 = buffer %168, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i64>
    %170 = xori %169, %167 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i64>
    %171 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %172 = constant %171 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 1 : i64} : <>, <i64>
    %173 = buffer %170, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i64>
    %174 = buffer %173, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <i64>
    %175 = shrui %174, %172 {handshake.bb = 1 : ui32, handshake.name = "shrui12"} : <i64>
    %176 = buffer %30#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i64>
    %177 = buffer %117#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i64>
    %178 = buffer %177, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i64>
    %179 = andi %178, %176 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i64>
    %180 = buffer %179, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <i64>
    %181 = addi %175, %180 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i64>
    %182 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %183 = constant %182 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 1 : i64} : <>, <i64>
    %184 = shrui %122#0, %183 {handshake.bb = 1 : ui32, handshake.name = "shrui13"} : <i64>
    %185 = buffer %27#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i64>
    %186 = addi %184, %185 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %187 = select %158#0[%163, %181] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i64>
    %188:5 = fork [5] %187 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i64>
    %189 = trunci %188#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i64> to <i1>
    %190 = constant %32 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = true} : <>, <i1>
    %191 = select %158#1[%166, %186] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i64>
    %192 = buffer %191, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer76"} : <i64>
    %193 = buffer %192, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer77"} : <i64>
    %194:3 = fork [3] %193 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i64>
    %195 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %196 = constant %195 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 1 : i64} : <>, <i64>
    %197 = shrui %126#0, %196 {handshake.bb = 1 : ui32, handshake.name = "shrui14"} : <i64>
    %198 = buffer %197, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer78"} : <i64>
    %199 = buffer %198, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer79"} : <i64>
    %200:3 = fork [3] %199 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i64>
    %201 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_1"} : <>
    %202 = constant %201 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_1", value = 0 : i64} : <>, <i64>
    %203 = cmpi eq, %200#2, %202 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i64>
    %204 = buffer %188#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer72"} : <i64>
    %205 = buffer %204, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer73"} : <i64>
    %206 = select %148#4[%132, %205] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i64>
    %207 = buffer %148#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i1>
    %208 = select %207[%133, %194#2] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i64>
    %209 = select %148#2[%136, %200#1] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i64>
    %210 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %211 = constant %210 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %212 = xori %148#1, %211 {handshake.bb = 1 : ui32, handshake.name = "xori7"} : <i1>
    %213 = andi %212, %203 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %214 = ori %148#0, %213 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %215 = buffer %214, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer86"} : <i1>
    %216 = buffer %215, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer87"} : <i1>
    %217:5 = fork [5] %216 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i1>
    %218 = buffer %189, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer74"} : <i1>
    %219 = buffer %218, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer75"} : <i1>
    %220 = andi %219, %190 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %221 = constant %33 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = false} : <>, <i1>
    %222 = cmpi eq, %220, %221 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %223:2 = fork [2] %222 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i1>
    %224 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %225 = constant %224 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 1 : i64} : <>, <i64>
    %226 = buffer %188#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer70"} : <i64>
    %227 = buffer %226, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer71"} : <i64>
    %228 = shrui %227, %225 {handshake.bb = 1 : ui32, handshake.name = "shrui15"} : <i64>
    %229 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %230 = constant %229 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 1 : i64} : <>, <i64>
    %231 = shrui %194#1, %230 {handshake.bb = 1 : ui32, handshake.name = "shrui16"} : <i64>
    %232 = buffer %30#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i64>
    %233 = buffer %188#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer68"} : <i64>
    %234 = buffer %233, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer69"} : <i64>
    %235 = xori %234, %232 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i64>
    %236 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %237 = constant %236 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 1 : i64} : <>, <i64>
    %238 = buffer %235, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer91"} : <i64>
    %239 = buffer %238, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer92"} : <i64>
    %240 = shrui %239, %237 {handshake.bb = 1 : ui32, handshake.name = "shrui17"} : <i64>
    %241 = buffer %30#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i64>
    %242 = buffer %188#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i64>
    %243 = buffer %242, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i64>
    %244 = andi %243, %241 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i64>
    %245 = buffer %244, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer93"} : <i64>
    %246 = addi %240, %245 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i64>
    %247 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %248 = constant %247 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 1 : i64} : <>, <i64>
    %249 = shrui %194#0, %248 {handshake.bb = 1 : ui32, handshake.name = "shrui18"} : <i64>
    %250 = buffer %27#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i64>
    %251 = addi %249, %250 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i64>
    %252 = select %223#0[%228, %246] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i64>
    %253 = select %223#1[%231, %251] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i64>
    %254 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %255 = constant %254 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 1 : i64} : <>, <i64>
    %256 = shrui %200#0, %255 {handshake.bb = 1 : ui32, handshake.name = "shrui19"} : <i64>
    %257 = buffer %256, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer98"} : <i64>
    %258 = buffer %257, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer99"} : <i64>
    %259:2 = fork [2] %258 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i64>
    %260 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %261 = constant %260 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = 0 : i64} : <>, <i64>
    %262 = cmpi eq, %259#1, %261 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i64>
    %263 = buffer %206, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer80"} : <i64>
    %264 = buffer %263, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer81"} : <i64>
    %265 = buffer %217#4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer90"} : <i1>
    %266 = buffer %252, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer94"} : <i64>
    %267 = buffer %266, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer95"} : <i64>
    %268 = select %265[%264, %267] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i64>
    %269 = buffer %208, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer82"} : <i64>
    %270 = buffer %269, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer83"} : <i64>
    %271 = buffer %217#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer89"} : <i1>
    %272 = buffer %253, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer96"} : <i64>
    %273 = buffer %272, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer97"} : <i64>
    %274 = select %271[%270, %273] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i64>
    %275 = buffer %209, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer84"} : <i64>
    %276 = buffer %275, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer85"} : <i64>
    %277 = buffer %217#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer88"} : <i1>
    %278 = buffer %259#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer100"} : <i64>
    %279 = select %277[%276, %278] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i64>
    %280 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %281 = constant %280 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %282 = xori %217#1, %281 {handshake.bb = 1 : ui32, handshake.name = "xori8"} : <i1>
    %283 = andi %282, %262 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %284 = ori %217#0, %283 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %285 = buffer %284, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer101"} : <i1>
    %286 = buffer %285, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer102"} : <i1>
    %287:6 = fork [6] %286 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %287#5, %268 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    %288 = buffer %287#4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer103"} : <i1>
    %trueResult_10, %falseResult_11 = cond_br %288, %274 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i64>
    %289 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <>
    %290 = buffer %289, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <>
    %trueResult_12, %falseResult_13 = cond_br %287#3, %290 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %trueResult_14, %falseResult_15 = cond_br %287#2, %279 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i64>
    sink %trueResult_14 {handshake.name = "sink2"} : <i64>
    %291 = buffer %27#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i64>
    %trueResult_16, %falseResult_17 = cond_br %287#1, %291 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i64>
    sink %trueResult_16 {handshake.name = "sink3"} : <i64>
    %292 = buffer %30#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i64>
    %293 = buffer %292, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i64>
    %trueResult_18, %falseResult_19 = cond_br %287#0, %293 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i64>
    sink %trueResult_18 {handshake.name = "sink4"} : <i64>
    %294 = mux %301#0 [%9, %trueResult_8] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %295 = buffer %294, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer106"} : <i64>
    %296:2 = fork [2] %295 {handshake.bb = 2 : ui32, handshake.name = "fork32"} : <i64>
    %297 = mux %301#1 [%12, %trueResult_10] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i64>, <i64>] to <i64>
    %298 = buffer %297, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer107"} : <i64>
    %299:2 = fork [2] %298 {handshake.bb = 2 : ui32, handshake.name = "fork33"} : <i64>
    %result_20, %index_21 = control_merge [%trueResult_2, %trueResult_12]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %300 = buffer %index_21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer109"} : <i1>
    %301:2 = fork [2] %300 {handshake.bb = 2 : ui32, handshake.name = "fork34"} : <i1>
    sink %result_20 {handshake.name = "sink5"} : <>
    %302 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %303 = constant %302 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = 32 : i64} : <>, <i64>
    %304 = xori %296#1, %299#1 {handshake.bb = 2 : ui32, handshake.name = "xori4"} : <i64>
    %305 = buffer %304, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer110"} : <i64>
    %306 = shrui %305, %303 {handshake.bb = 2 : ui32, handshake.name = "shrui20"} : <i64>
    %307 = buffer %299#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer108"} : <i64>
    %308 = xori %307, %306 {handshake.bb = 2 : ui32, handshake.name = "xori5"} : <i64>
    %309 = buffer %308, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer111"} : <i64>
    %310 = xori %309, %296#0 {handshake.bb = 2 : ui32, handshake.name = "xori6"} : <i64>
    %311 = trunci %310 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %311, %0#2 : <i32>, <>
  }
}

