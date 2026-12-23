module {
  handshake.func @xbingcd(%arg0: !handshake.channel<i64>, %arg1: !handshake.channel<i64>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "b", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.14285713999999999 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:5 = fork [5] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i64>
    %2 = constant %0#4 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i64} : <>, <i64>
    %3 = cmpi eq, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i64>
    %4:5 = fork [5] %3 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %5 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = true} : <>, <i1>
    %trueResult, %falseResult = cond_br %4#0, %5 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    %6 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i64>
    %7 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i64>
    %8 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_0, %falseResult_1 = cond_br %4#1, %8 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <i1>
    %9 = extui %falseResult_1 {handshake.bb = 0 : ui32, handshake.name = "extui2"} : <i1> to <i64>
    %10 = extui %trueResult_0 {handshake.bb = 0 : ui32, handshake.name = "extui3"} : <i1> to <i64>
    %trueResult_2, %falseResult_3 = cond_br %4#4, %0#3 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    %trueResult_4, %falseResult_5 = cond_br %4#3, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i64>
    %11:2 = fork [2] %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "fork3"} : <i64>
    sink %trueResult_4 {handshake.name = "sink0"} : <i64>
    %trueResult_6, %falseResult_7 = cond_br %4#2, %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br6"} : <i1>, <i64>
    sink %trueResult_6 {handshake.name = "sink1"} : <i64>
    %12 = mux %32#0 [%11#1, %falseResult_15] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %13 = buffer %32#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i1>
    %14 = mux %13 [%9, %falseResult_11] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %17:2 = fork [2] %16 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i64>
    %18 = buffer %32#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i1>
    %19 = mux %18 [%6, %falseResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i64>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i64>
    %22:4 = fork [4] %21 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i64>
    %23 = trunci %22#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i1>
    %24 = mux %32#3 [%11#0, %falseResult_17] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i64>, <i64>] to <i64>
    %25 = buffer %24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i64>
    %26 = buffer %25, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i64>
    %27:5 = fork [5] %26 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i64>
    %28 = mux %32#4 [%falseResult_7, %falseResult_19] {handshake.bb = 1 : ui32, handshake.name = "mux4"} : <i1>, [<i64>, <i64>] to <i64>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i64>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i64>
    %31:9 = fork [9] %30 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i64>
    %result, %index = control_merge [%falseResult_3, %falseResult_13]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %32:5 = fork [5] %index {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i1>
    %33 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %34 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %35 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %36 = constant %35 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %37 = andi %23, %36 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %38 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %39 = constant %38 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = false} : <>, <i1>
    %40 = buffer %37, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i1>
    %41 = cmpi eq, %40, %39 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %42:2 = fork [2] %41 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %43 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_19"} : <>
    %44 = constant %43 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_19", value = 1 : i64} : <>, <i64>
    %45 = shrui %22#3, %44 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i64>
    %46 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_18"} : <>
    %47 = constant %46 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_18", value = 1 : i64} : <>, <i64>
    %48 = shrui %17#1, %47 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i64>
    %49 = xori %22#2, %31#8 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i64>
    %50 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_17"} : <>
    %51 = constant %50 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_17", value = 1 : i64} : <>, <i64>
    %52 = buffer %49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i64>
    %53 = shrui %52, %51 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i64>
    %54 = andi %22#1, %31#7 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i64>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i64>
    %56 = addi %53, %55 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i64>
    %57 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_16"} : <>
    %58 = constant %57 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_16", value = 1 : i64} : <>, <i64>
    %59 = shrui %17#0, %58 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i64>
    %60 = addi %59, %27#4 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i64>
    %61 = select %42#0[%45, %56] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i64>
    %63:5 = fork [5] %62 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %64 = trunci %63#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i64> to <i1>
    %65 = select %42#1[%48, %60] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %66 = buffer %65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i64>
    %67:3 = fork [3] %66 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %68 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_15"} : <>
    %69 = constant %68 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_15", value = 1 : i64} : <>, <i64>
    %70 = buffer %12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i64>
    %71 = buffer %70, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %72 = shrui %71, %69 {handshake.bb = 1 : ui32, handshake.name = "shrui4"} : <i64>
    %73:4 = fork [4] %72 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %74 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_4"} : <>
    %75 = constant %74 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_4", value = 0 : i64} : <>, <i64>
    %76 = cmpi eq, %73#3, %75 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %77:4 = fork [4] %76 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %78 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %79 = constant %78 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = true} : <>, <i1>
    %80 = andi %64, %79 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %81 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %82 = constant %81 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = false} : <>, <i1>
    %83 = cmpi eq, %80, %82 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %84:2 = fork [2] %83 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %85 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_14"} : <>
    %86 = constant %85 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_14", value = 1 : i64} : <>, <i64>
    %87 = shrui %63#4, %86 {handshake.bb = 1 : ui32, handshake.name = "shrui5"} : <i64>
    %88 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_13"} : <>
    %89 = constant %88 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_13", value = 1 : i64} : <>, <i64>
    %90 = shrui %67#2, %89 {handshake.bb = 1 : ui32, handshake.name = "shrui6"} : <i64>
    %91 = buffer %31#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i64>
    %92 = xori %63#3, %91 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i64>
    %93 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_12"} : <>
    %94 = constant %93 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_12", value = 1 : i64} : <>, <i64>
    %95 = shrui %92, %94 {handshake.bb = 1 : ui32, handshake.name = "shrui7"} : <i64>
    %96 = buffer %31#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i64>
    %97 = andi %63#2, %96 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i64>
    %98 = addi %95, %97 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i64>
    %99 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_11"} : <>
    %100 = constant %99 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_11", value = 1 : i64} : <>, <i64>
    %101 = shrui %67#1, %100 {handshake.bb = 1 : ui32, handshake.name = "shrui8"} : <i64>
    %102 = buffer %27#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i64>
    %103 = addi %101, %102 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %104 = buffer %84#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i1>
    %105 = buffer %98, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i64>
    %106 = select %104[%87, %105] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %107:5 = fork [5] %106 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i64>
    %108 = trunci %107#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i1>
    %109 = select %84#1[%90, %103] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %110 = buffer %109, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i64>
    %111:3 = fork [3] %110 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i64>
    %112 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_10"} : <>
    %113 = constant %112 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_10", value = 1 : i64} : <>, <i64>
    %114 = shrui %73#2, %113 {handshake.bb = 1 : ui32, handshake.name = "shrui9"} : <i64>
    %115:3 = fork [3] %114 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i64>
    %116 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_3"} : <>
    %117 = constant %116 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_3", value = 0 : i64} : <>, <i64>
    %118 = cmpi eq, %115#2, %117 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %119 = buffer %77#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i1>
    %120 = select %119[%63#1, %107#4] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %121 = buffer %77#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i1>
    %122 = select %121[%67#0, %111#2] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i64>
    %123 = select %77#1[%73#1, %115#1] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i64>
    %124 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_2"} : <>
    %125 = constant %124 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_2", value = 0 : i64} : <>, <i64>
    %126 = cmpi ne, %73#0, %125 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i64>
    %127 = andi %126, %118 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %128 = ori %77#0, %127 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %129 = buffer %128, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i1>
    %130:5 = fork [5] %129 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i1>
    %131 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %132 = constant %131 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = true} : <>, <i1>
    %133 = buffer %108, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i1>
    %134 = andi %133, %132 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %135 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %136 = constant %135 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = false} : <>, <i1>
    %137 = cmpi eq, %134, %136 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %138:2 = fork [2] %137 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i1>
    %139 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_9"} : <>
    %140 = constant %139 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_9", value = 1 : i64} : <>, <i64>
    %141 = shrui %107#3, %140 {handshake.bb = 1 : ui32, handshake.name = "shrui10"} : <i64>
    %142 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %143 = constant %142 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 1 : i64} : <>, <i64>
    %144 = shrui %111#1, %143 {handshake.bb = 1 : ui32, handshake.name = "shrui11"} : <i64>
    %145 = buffer %31#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i64>
    %146 = xori %107#2, %145 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i64>
    %147 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %148 = constant %147 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 1 : i64} : <>, <i64>
    %149 = shrui %146, %148 {handshake.bb = 1 : ui32, handshake.name = "shrui12"} : <i64>
    %150 = buffer %31#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i64>
    %151 = andi %107#1, %150 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i64>
    %152 = buffer %149, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i64>
    %153 = buffer %151, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i64>
    %154 = addi %152, %153 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i64>
    %155 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %156 = constant %155 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 1 : i64} : <>, <i64>
    %157 = shrui %111#0, %156 {handshake.bb = 1 : ui32, handshake.name = "shrui13"} : <i64>
    %158 = buffer %27#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i64>
    %159 = addi %157, %158 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %160 = select %138#0[%141, %154] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i64>
    %161 = buffer %160, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i64>
    %162:5 = fork [5] %161 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i64>
    %163 = trunci %162#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i64> to <i1>
    %164 = constant %33 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = true} : <>, <i1>
    %165 = select %138#1[%144, %159] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i64>
    %166 = buffer %165, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i64>
    %167:3 = fork [3] %166 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i64>
    %168 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %169 = constant %168 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 1 : i64} : <>, <i64>
    %170 = shrui %115#0, %169 {handshake.bb = 1 : ui32, handshake.name = "shrui14"} : <i64>
    %171 = buffer %170, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i64>
    %172:3 = fork [3] %171 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i64>
    %173 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_1"} : <>
    %174 = constant %173 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_1", value = 0 : i64} : <>, <i64>
    %175 = cmpi eq, %172#2, %174 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i64>
    %176 = buffer %130#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i1>
    %177 = select %176[%120, %162#4] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i64>
    %178 = buffer %130#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i1>
    %179 = select %178[%122, %167#2] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i64>
    %180 = select %130#2[%123, %172#1] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i64>
    %181 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %182 = constant %181 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %183 = xori %130#1, %182 {handshake.bb = 1 : ui32, handshake.name = "xori7"} : <i1>
    %184 = andi %183, %175 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %185 = ori %130#0, %184 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %186 = buffer %185, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i1>
    %187:5 = fork [5] %186 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i1>
    %188 = andi %163, %164 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %189 = constant %34 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = false} : <>, <i1>
    %190 = cmpi eq, %188, %189 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %191 = buffer %190, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i1>
    %192:2 = fork [2] %191 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i1>
    %193 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %194 = constant %193 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 1 : i64} : <>, <i64>
    %195 = shrui %162#3, %194 {handshake.bb = 1 : ui32, handshake.name = "shrui15"} : <i64>
    %196 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %197 = constant %196 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 1 : i64} : <>, <i64>
    %198 = shrui %167#1, %197 {handshake.bb = 1 : ui32, handshake.name = "shrui16"} : <i64>
    %199 = buffer %31#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i64>
    %200 = xori %162#2, %199 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i64>
    %201 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %202 = constant %201 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 1 : i64} : <>, <i64>
    %203 = shrui %200, %202 {handshake.bb = 1 : ui32, handshake.name = "shrui17"} : <i64>
    %204 = buffer %31#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i64>
    %205 = andi %162#1, %204 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i64>
    %206 = addi %203, %205 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i64>
    %207 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %208 = constant %207 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 1 : i64} : <>, <i64>
    %209 = shrui %167#0, %208 {handshake.bb = 1 : ui32, handshake.name = "shrui18"} : <i64>
    %210 = buffer %27#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i64>
    %211 = addi %209, %210 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i64>
    %212 = buffer %206, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i64>
    %213 = select %192#0[%195, %212] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i64>
    %214 = buffer %211, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i64>
    %215 = select %192#1[%198, %214] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i64>
    %216 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %217 = constant %216 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 1 : i64} : <>, <i64>
    %218 = buffer %172#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i64>
    %219 = shrui %218, %217 {handshake.bb = 1 : ui32, handshake.name = "shrui19"} : <i64>
    %220:2 = fork [2] %219 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i64>
    %221 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %222 = constant %221 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = 0 : i64} : <>, <i64>
    %223 = cmpi eq, %220#1, %222 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i64>
    %224 = buffer %177, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i64>
    %225 = buffer %187#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i1>
    %226 = select %225[%224, %213] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i64>
    %227 = buffer %187#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i1>
    %228 = select %227[%179, %215] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i64>
    %229 = buffer %180, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i64>
    %230 = select %187#2[%229, %220#0] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i64>
    %231 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %232 = constant %231 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %233 = xori %187#1, %232 {handshake.bb = 1 : ui32, handshake.name = "xori8"} : <i1>
    %234 = andi %233, %223 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %235 = ori %187#0, %234 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %236 = buffer %235, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i1>
    %237:6 = fork [6] %236 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i1>
    %238 = buffer %237#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %238, %226 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    %239 = buffer %228, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i64>
    %240 = buffer %237#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i1>
    %trueResult_10, %falseResult_11 = cond_br %240, %239 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i64>
    %241 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <>
    %trueResult_12, %falseResult_13 = cond_br %237#3, %241 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %242 = buffer %230, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i64>
    %trueResult_14, %falseResult_15 = cond_br %237#2, %242 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i64>
    sink %trueResult_14 {handshake.name = "sink2"} : <i64>
    %trueResult_16, %falseResult_17 = cond_br %237#1, %27#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i64>
    sink %trueResult_16 {handshake.name = "sink3"} : <i64>
    %243 = buffer %31#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i64>
    %trueResult_18, %falseResult_19 = cond_br %237#0, %243 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i64>
    sink %trueResult_18 {handshake.name = "sink4"} : <i64>
    %244 = mux %250#0 [%7, %trueResult_8] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %245 = buffer %244, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer56"} : <i64>
    %246:2 = fork [2] %245 {handshake.bb = 2 : ui32, handshake.name = "fork32"} : <i64>
    %247 = mux %250#1 [%10, %trueResult_10] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i64>, <i64>] to <i64>
    %248 = buffer %247, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer57"} : <i64>
    %249:2 = fork [2] %248 {handshake.bb = 2 : ui32, handshake.name = "fork33"} : <i64>
    %result_20, %index_21 = control_merge [%trueResult_2, %trueResult_12]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %250:2 = fork [2] %index_21 {handshake.bb = 2 : ui32, handshake.name = "fork34"} : <i1>
    sink %result_20 {handshake.name = "sink5"} : <>
    %251 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %252 = constant %251 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = 32 : i64} : <>, <i64>
    %253 = xori %246#1, %249#1 {handshake.bb = 2 : ui32, handshake.name = "xori4"} : <i64>
    %254 = shrui %253, %252 {handshake.bb = 2 : ui32, handshake.name = "shrui20"} : <i64>
    %255 = xori %249#0, %254 {handshake.bb = 2 : ui32, handshake.name = "xori5"} : <i64>
    %256 = xori %255, %246#0 {handshake.bb = 2 : ui32, handshake.name = "xori6"} : <i64>
    %257 = trunci %256 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %257, %0#2 : <i32>, <>
  }
}

