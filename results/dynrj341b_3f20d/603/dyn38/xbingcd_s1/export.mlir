module {
  handshake.func @xbingcd(%arg0: !handshake.channel<i64>, %arg1: !handshake.channel<i64>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "b", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.11111111 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:5 = fork [5] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i64>
    %2 = constant %0#4 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i64} : <>, <i64>
    %3 = cmpi eq, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i64>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer0"} : <i1>
    %5:5 = fork [5] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = true} : <>, <i1>
    %trueResult, %falseResult = cond_br %5#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    %7 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i64>
    %8 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i64>
    %9 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_0, %falseResult_1 = cond_br %5#1, %9 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <i1>
    %10 = extui %falseResult_1 {handshake.bb = 0 : ui32, handshake.name = "extui2"} : <i1> to <i64>
    %11 = extui %trueResult_0 {handshake.bb = 0 : ui32, handshake.name = "extui3"} : <i1> to <i64>
    %trueResult_2, %falseResult_3 = cond_br %5#4, %0#3 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    %trueResult_4, %falseResult_5 = cond_br %5#3, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i64>
    %12:2 = fork [2] %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "fork3"} : <i64>
    sink %trueResult_4 {handshake.name = "sink0"} : <i64>
    %trueResult_6, %falseResult_7 = cond_br %5#2, %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br6"} : <i1>, <i64>
    sink %trueResult_6 {handshake.name = "sink1"} : <i64>
    %13 = mux %29#0 [%12#1, %falseResult_15] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %14 = mux %29#1 [%10, %falseResult_11] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i64>
    %17:2 = fork [2] %16 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i64>
    %18 = mux %29#2 [%7, %falseResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i64>
    %20:4 = fork [4] %19 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i64>
    %21 = trunci %20#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i1>
    %22 = mux %29#3 [%12#0, %falseResult_17] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i64>, <i64>] to <i64>
    %23 = buffer %22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i64>
    %24 = buffer %23, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i64>
    %25:5 = fork [5] %24 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i64>
    %26 = mux %29#4 [%falseResult_7, %falseResult_19] {handshake.bb = 1 : ui32, handshake.name = "mux4"} : <i1>, [<i64>, <i64>] to <i64>
    %27 = buffer %26, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i64>
    %28:9 = fork [9] %27 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i64>
    %result, %index = control_merge [%falseResult_3, %falseResult_13]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %29:5 = fork [5] %index {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i1>
    %30 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %31 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %32 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %33 = constant %32 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %34 = andi %21, %33 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %35 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %36 = constant %35 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = false} : <>, <i1>
    %37 = buffer %34, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i1>
    %38 = cmpi eq, %37, %36 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i1>
    %40:2 = fork [2] %39 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %41 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_19"} : <>
    %42 = constant %41 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_19", value = 1 : i64} : <>, <i64>
    %43 = buffer %20#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i64>
    %44 = shrui %43, %42 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i64>
    %45 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_18"} : <>
    %46 = constant %45 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_18", value = 1 : i64} : <>, <i64>
    %47 = shrui %17#1, %46 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i64>
    %48 = xori %20#2, %28#8 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i64>
    %49 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_17"} : <>
    %50 = constant %49 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_17", value = 1 : i64} : <>, <i64>
    %51 = buffer %48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i64>
    %52 = shrui %51, %50 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i64>
    %53 = andi %20#1, %28#7 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i64>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i64>
    %55 = addi %52, %54 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i64>
    %56 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_16"} : <>
    %57 = constant %56 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_16", value = 1 : i64} : <>, <i64>
    %58 = shrui %17#0, %57 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i64>
    %59 = addi %58, %25#4 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i64>
    %60 = buffer %55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i64>
    %61 = select %40#0[%44, %60] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %62:5 = fork [5] %61 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %63 = trunci %62#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i64> to <i1>
    %64 = buffer %59, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i64>
    %65 = select %40#1[%47, %64] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %66 = buffer %65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i64>
    %67:3 = fork [3] %66 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %68 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_15"} : <>
    %69 = constant %68 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_15", value = 1 : i64} : <>, <i64>
    %70 = buffer %13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %71 = buffer %70, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
    %72 = shrui %71, %69 {handshake.bb = 1 : ui32, handshake.name = "shrui4"} : <i64>
    %73:4 = fork [4] %72 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %74 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_4"} : <>
    %75 = constant %74 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_4", value = 0 : i64} : <>, <i64>
    %76 = cmpi eq, %73#3, %75 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %77 = buffer %76, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i1>
    %78:4 = fork [4] %77 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %79 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %80 = constant %79 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = true} : <>, <i1>
    %81 = andi %63, %80 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %82 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %83 = constant %82 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = false} : <>, <i1>
    %84 = buffer %81, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i1>
    %85 = cmpi eq, %84, %83 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %86 = buffer %85, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i1>
    %87:2 = fork [2] %86 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %88 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_14"} : <>
    %89 = constant %88 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_14", value = 1 : i64} : <>, <i64>
    %90 = shrui %62#4, %89 {handshake.bb = 1 : ui32, handshake.name = "shrui5"} : <i64>
    %91 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_13"} : <>
    %92 = constant %91 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_13", value = 1 : i64} : <>, <i64>
    %93 = shrui %67#2, %92 {handshake.bb = 1 : ui32, handshake.name = "shrui6"} : <i64>
    %94 = buffer %28#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i64>
    %95 = xori %62#3, %94 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i64>
    %96 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_12"} : <>
    %97 = constant %96 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_12", value = 1 : i64} : <>, <i64>
    %98 = buffer %95, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i64>
    %99 = shrui %98, %97 {handshake.bb = 1 : ui32, handshake.name = "shrui7"} : <i64>
    %100 = buffer %28#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i64>
    %101 = andi %62#2, %100 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i64>
    %102 = buffer %101, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i64>
    %103 = addi %99, %102 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i64>
    %104 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_11"} : <>
    %105 = constant %104 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_11", value = 1 : i64} : <>, <i64>
    %106 = shrui %67#1, %105 {handshake.bb = 1 : ui32, handshake.name = "shrui8"} : <i64>
    %107 = buffer %25#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i64>
    %108 = addi %106, %107 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %109 = buffer %90, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i64>
    %110 = buffer %103, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i64>
    %111 = select %87#0[%109, %110] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %112:5 = fork [5] %111 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i64>
    %113 = trunci %112#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i1>
    %114 = buffer %108, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i64>
    %115 = select %87#1[%93, %114] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %116:3 = fork [3] %115 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i64>
    %117 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_10"} : <>
    %118 = constant %117 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_10", value = 1 : i64} : <>, <i64>
    %119 = shrui %73#2, %118 {handshake.bb = 1 : ui32, handshake.name = "shrui9"} : <i64>
    %120 = buffer %119, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i64>
    %121:3 = fork [3] %120 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i64>
    %122 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_3"} : <>
    %123 = constant %122 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_3", value = 0 : i64} : <>, <i64>
    %124 = cmpi eq, %121#2, %123 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %125 = select %78#3[%62#1, %112#4] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %126 = select %78#2[%67#0, %116#2] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i64>
    %127 = select %78#1[%73#1, %121#1] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i64>
    %128 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_2"} : <>
    %129 = constant %128 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_2", value = 0 : i64} : <>, <i64>
    %130 = cmpi ne, %73#0, %129 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i64>
    %131 = buffer %124, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i1>
    %132 = buffer %130, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i1>
    %133 = andi %132, %131 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %134 = buffer %78#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i1>
    %135 = ori %134, %133 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %136 = buffer %135, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i1>
    %137:5 = fork [5] %136 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i1>
    %138 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %139 = constant %138 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = true} : <>, <i1>
    %140 = andi %113, %139 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %141 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %142 = constant %141 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = false} : <>, <i1>
    %143 = buffer %140, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i1>
    %144 = cmpi eq, %143, %142 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %145 = buffer %144, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i1>
    %146:2 = fork [2] %145 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i1>
    %147 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_9"} : <>
    %148 = constant %147 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_9", value = 1 : i64} : <>, <i64>
    %149 = buffer %112#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i64>
    %150 = shrui %149, %148 {handshake.bb = 1 : ui32, handshake.name = "shrui10"} : <i64>
    %151 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %152 = constant %151 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 1 : i64} : <>, <i64>
    %153 = buffer %116#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i64>
    %154 = shrui %153, %152 {handshake.bb = 1 : ui32, handshake.name = "shrui11"} : <i64>
    %155 = buffer %28#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i64>
    %156 = xori %112#2, %155 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i64>
    %157 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %158 = constant %157 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 1 : i64} : <>, <i64>
    %159 = buffer %156, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i64>
    %160 = shrui %159, %158 {handshake.bb = 1 : ui32, handshake.name = "shrui12"} : <i64>
    %161 = buffer %28#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i64>
    %162 = andi %112#1, %161 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i64>
    %163 = buffer %162, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i64>
    %164 = addi %160, %163 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i64>
    %165 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %166 = constant %165 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 1 : i64} : <>, <i64>
    %167 = buffer %116#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i64>
    %168 = shrui %167, %166 {handshake.bb = 1 : ui32, handshake.name = "shrui13"} : <i64>
    %169 = buffer %25#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i64>
    %170 = addi %168, %169 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %171 = buffer %164, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i64>
    %172 = select %146#0[%150, %171] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i64>
    %173:5 = fork [5] %172 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i64>
    %174 = buffer %173#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i64>
    %175 = trunci %174 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i64> to <i1>
    %176 = constant %30 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = true} : <>, <i1>
    %177 = buffer %170, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i64>
    %178 = select %146#1[%154, %177] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i64>
    %179 = buffer %178, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i64>
    %180:3 = fork [3] %179 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i64>
    %181 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %182 = constant %181 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 1 : i64} : <>, <i64>
    %183 = shrui %121#0, %182 {handshake.bb = 1 : ui32, handshake.name = "shrui14"} : <i64>
    %184:3 = fork [3] %183 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i64>
    %185 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_1"} : <>
    %186 = constant %185 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_1", value = 0 : i64} : <>, <i64>
    %187 = cmpi eq, %184#2, %186 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i64>
    %188 = buffer %125, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i64>
    %189 = buffer %137#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i1>
    %190 = buffer %173#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i64>
    %191 = select %189[%188, %190] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i64>
    %192 = buffer %126, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i64>
    %193 = select %137#3[%192, %180#2] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i64>
    %194 = buffer %127, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i64>
    %195 = buffer %184#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i64>
    %196 = select %137#2[%194, %195] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i64>
    %197 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %198 = constant %197 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %199 = xori %137#1, %198 {handshake.bb = 1 : ui32, handshake.name = "xori7"} : <i1>
    %200 = buffer %187, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i1>
    %201 = andi %199, %200 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %202 = buffer %137#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i1>
    %203 = buffer %201, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i1>
    %204 = ori %202, %203 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %205:5 = fork [5] %204 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i1>
    %206 = andi %175, %176 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %207 = constant %31 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = false} : <>, <i1>
    %208 = cmpi eq, %206, %207 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %209 = buffer %208, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i1>
    %210:2 = fork [2] %209 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i1>
    %211 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %212 = constant %211 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 1 : i64} : <>, <i64>
    %213 = buffer %173#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i64>
    %214 = shrui %213, %212 {handshake.bb = 1 : ui32, handshake.name = "shrui15"} : <i64>
    %215 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %216 = constant %215 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 1 : i64} : <>, <i64>
    %217 = shrui %180#1, %216 {handshake.bb = 1 : ui32, handshake.name = "shrui16"} : <i64>
    %218 = buffer %28#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i64>
    %219 = xori %173#2, %218 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i64>
    %220 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %221 = constant %220 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 1 : i64} : <>, <i64>
    %222 = buffer %219, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer69"} : <i64>
    %223 = shrui %222, %221 {handshake.bb = 1 : ui32, handshake.name = "shrui17"} : <i64>
    %224 = buffer %28#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i64>
    %225 = andi %173#1, %224 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i64>
    %226 = buffer %225, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer70"} : <i64>
    %227 = addi %223, %226 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i64>
    %228 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %229 = constant %228 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 1 : i64} : <>, <i64>
    %230 = shrui %180#0, %229 {handshake.bb = 1 : ui32, handshake.name = "shrui18"} : <i64>
    %231 = buffer %25#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i64>
    %232 = buffer %230, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer72"} : <i64>
    %233 = addi %232, %231 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i64>
    %234 = buffer %227, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer71"} : <i64>
    %235 = select %210#0[%214, %234] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i64>
    %236 = buffer %217, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer68"} : <i64>
    %237 = buffer %233, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer73"} : <i64>
    %238 = select %210#1[%236, %237] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i64>
    %239 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %240 = constant %239 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 1 : i64} : <>, <i64>
    %241 = shrui %184#0, %240 {handshake.bb = 1 : ui32, handshake.name = "shrui19"} : <i64>
    %242 = buffer %241, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer74"} : <i64>
    %243:2 = fork [2] %242 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i64>
    %244 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %245 = constant %244 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = 0 : i64} : <>, <i64>
    %246 = cmpi eq, %243#1, %245 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i64>
    %247 = buffer %205#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i1>
    %248 = select %247[%191, %235] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i64>
    %249 = buffer %193, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i64>
    %250 = buffer %205#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <i1>
    %251 = select %250[%249, %238] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i64>
    %252 = select %205#2[%196, %243#0] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i64>
    %253 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %254 = constant %253 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %255 = xori %205#1, %254 {handshake.bb = 1 : ui32, handshake.name = "xori8"} : <i1>
    %256 = buffer %246, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer75"} : <i1>
    %257 = buffer %255, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer79"} : <i1>
    %258 = andi %257, %256 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %259 = buffer %205#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <i1>
    %260 = ori %259, %258 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %261 = buffer %260, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer80"} : <i1>
    %262:6 = fork [6] %261 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i1>
    %263 = buffer %248, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer76"} : <i64>
    %trueResult_8, %falseResult_9 = cond_br %262#5, %263 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    %264 = buffer %251, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer77"} : <i64>
    %trueResult_10, %falseResult_11 = cond_br %262#4, %264 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i64>
    %265 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <>
    %trueResult_12, %falseResult_13 = cond_br %262#3, %265 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %266 = buffer %252, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer78"} : <i64>
    %trueResult_14, %falseResult_15 = cond_br %262#2, %266 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i64>
    sink %trueResult_14 {handshake.name = "sink2"} : <i64>
    %267 = buffer %25#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i64>
    %trueResult_16, %falseResult_17 = cond_br %262#1, %267 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i64>
    sink %trueResult_16 {handshake.name = "sink3"} : <i64>
    %268 = buffer %28#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i64>
    %trueResult_18, %falseResult_19 = cond_br %262#0, %268 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i64>
    sink %trueResult_18 {handshake.name = "sink4"} : <i64>
    %269 = mux %274#0 [%8, %trueResult_8] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %270:2 = fork [2] %269 {handshake.bb = 2 : ui32, handshake.name = "fork32"} : <i64>
    %271 = mux %274#1 [%11, %trueResult_10] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i64>, <i64>] to <i64>
    %272 = buffer %271, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer81"} : <i64>
    %273:2 = fork [2] %272 {handshake.bb = 2 : ui32, handshake.name = "fork33"} : <i64>
    %result_20, %index_21 = control_merge [%trueResult_2, %trueResult_12]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %274:2 = fork [2] %index_21 {handshake.bb = 2 : ui32, handshake.name = "fork34"} : <i1>
    sink %result_20 {handshake.name = "sink5"} : <>
    %275 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %276 = constant %275 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = 32 : i64} : <>, <i64>
    %277 = xori %270#1, %273#1 {handshake.bb = 2 : ui32, handshake.name = "xori4"} : <i64>
    %278 = shrui %277, %276 {handshake.bb = 2 : ui32, handshake.name = "shrui20"} : <i64>
    %279 = buffer %278, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer82"} : <i64>
    %280 = xori %273#0, %279 {handshake.bb = 2 : ui32, handshake.name = "xori5"} : <i64>
    %281 = xori %280, %270#0 {handshake.bb = 2 : ui32, handshake.name = "xori6"} : <i64>
    %282 = trunci %281 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %282, %0#2 : <i32>, <>
  }
}

