module {
  handshake.func @xbingcd(%arg0: !handshake.channel<i64>, %arg1: !handshake.channel<i64>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "b", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:5 = fork [5] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i64>
    %2 = constant %0#4 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i64} : <>, <i64>
    %3 = cmpi eq, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i64>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer69"} : <i1>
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
    %13 = mux %32#0 [%12#1, %falseResult_15] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %14 = mux %32#1 [%10, %falseResult_11] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i64>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %17:2 = fork [2] %16 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i64>
    %18 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer68"} : <i64>
    %19 = mux %32#2 [%7, %18] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %22:4 = fork [4] %21 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i64>
    %23 = trunci %22#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i1>
    %24 = mux %32#3 [%12#0, %falseResult_17] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i64>, <i64>] to <i64>
    %25 = buffer %24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i64>
    %26 = buffer %25, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i64>
    %27:5 = fork [5] %26 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i64>
    %28 = mux %32#4 [%falseResult_7, %falseResult_19] {handshake.bb = 1 : ui32, handshake.name = "mux4"} : <i1>, [<i64>, <i64>] to <i64>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i64>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i64>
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
    %40 = cmpi eq, %37, %39 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %41:2 = fork [2] %40 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %42 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_19"} : <>
    %43 = constant %42 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_19", value = 1 : i64} : <>, <i64>
    %44 = shrui %22#3, %43 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i64>
    %45 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_18"} : <>
    %46 = constant %45 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_18", value = 1 : i64} : <>, <i64>
    %47 = shrui %17#1, %46 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i64>
    %48 = xori %22#2, %31#8 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i64>
    %49 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_17"} : <>
    %50 = constant %49 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_17", value = 1 : i64} : <>, <i64>
    %51 = shrui %48, %50 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i64>
    %52 = andi %22#1, %31#7 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i64>
    %53 = addi %51, %52 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i64>
    %54 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_16"} : <>
    %55 = constant %54 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_16", value = 1 : i64} : <>, <i64>
    %56 = shrui %17#0, %55 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i64>
    %57 = addi %56, %27#4 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i64>
    %58 = select %41#0[%44, %53] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i64>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i64>
    %61:5 = fork [5] %60 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %62 = trunci %61#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i64> to <i1>
    %63 = select %41#1[%47, %57] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %64 = buffer %63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i64>
    %65 = buffer %64, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i64>
    %66:3 = fork [3] %65 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %67 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_15"} : <>
    %68 = constant %67 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_15", value = 1 : i64} : <>, <i64>
    %69 = shrui %13, %68 {handshake.bb = 1 : ui32, handshake.name = "shrui4"} : <i64>
    %70 = buffer %69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i64>
    %71 = buffer %70, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i64>
    %72:4 = fork [4] %71 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %73 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_4"} : <>
    %74 = constant %73 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_4", value = 0 : i64} : <>, <i64>
    %75 = buffer %72#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i64>
    %76 = cmpi eq, %75, %74 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %77:4 = fork [4] %76 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %78 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %79 = constant %78 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = true} : <>, <i1>
    %80 = andi %62, %79 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %81 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %82 = constant %81 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = false} : <>, <i1>
    %83 = buffer %80, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i1>
    %84 = cmpi eq, %83, %82 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %85:2 = fork [2] %84 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %86 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_14"} : <>
    %87 = constant %86 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_14", value = 1 : i64} : <>, <i64>
    %88 = shrui %61#4, %87 {handshake.bb = 1 : ui32, handshake.name = "shrui5"} : <i64>
    %89 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_13"} : <>
    %90 = constant %89 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_13", value = 1 : i64} : <>, <i64>
    %91 = shrui %66#2, %90 {handshake.bb = 1 : ui32, handshake.name = "shrui6"} : <i64>
    %92 = buffer %31#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i64>
    %93 = xori %61#3, %92 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i64>
    %94 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_12"} : <>
    %95 = constant %94 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_12", value = 1 : i64} : <>, <i64>
    %96 = shrui %93, %95 {handshake.bb = 1 : ui32, handshake.name = "shrui7"} : <i64>
    %97 = buffer %31#5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i64>
    %98 = buffer %61#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i64>
    %99 = andi %98, %97 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i64>
    %100 = buffer %96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i64>
    %101 = addi %100, %99 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i64>
    %102 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_11"} : <>
    %103 = constant %102 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_11", value = 1 : i64} : <>, <i64>
    %104 = shrui %66#1, %103 {handshake.bb = 1 : ui32, handshake.name = "shrui8"} : <i64>
    %105 = buffer %27#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i64>
    %106 = addi %104, %105 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %107 = select %85#0[%88, %101] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %108 = buffer %107, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i64>
    %109 = buffer %108, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i64>
    %110:5 = fork [5] %109 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i64>
    %111 = trunci %110#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i1>
    %112 = select %85#1[%91, %106] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %113 = buffer %112, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i64>
    %114 = buffer %113, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i64>
    %115:3 = fork [3] %114 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i64>
    %116 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_10"} : <>
    %117 = constant %116 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_10", value = 1 : i64} : <>, <i64>
    %118 = shrui %72#2, %117 {handshake.bb = 1 : ui32, handshake.name = "shrui9"} : <i64>
    %119 = buffer %118, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i64>
    %120 = buffer %119, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i64>
    %121:3 = fork [3] %120 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i64>
    %122 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_3"} : <>
    %123 = constant %122 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_3", value = 0 : i64} : <>, <i64>
    %124 = cmpi eq, %121#2, %123 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %125 = buffer %77#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i1>
    %126 = select %125[%61#1, %110#4] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %127 = buffer %77#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i1>
    %128 = select %127[%66#0, %115#2] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i64>
    %129 = select %77#1[%72#1, %121#1] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i64>
    %130 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_2"} : <>
    %131 = constant %130 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_2", value = 0 : i64} : <>, <i64>
    %132 = buffer %72#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i64>
    %133 = cmpi ne, %132, %131 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i64>
    %134 = andi %133, %124 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %135 = ori %77#0, %134 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %136 = buffer %135, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i1>
    %137 = buffer %136, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i1>
    %138:5 = fork [5] %137 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i1>
    %139 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %140 = constant %139 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = true} : <>, <i1>
    %141 = andi %111, %140 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %142 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %143 = constant %142 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = false} : <>, <i1>
    %144 = cmpi eq, %141, %143 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %145:2 = fork [2] %144 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i1>
    %146 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_9"} : <>
    %147 = constant %146 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_9", value = 1 : i64} : <>, <i64>
    %148 = shrui %110#3, %147 {handshake.bb = 1 : ui32, handshake.name = "shrui10"} : <i64>
    %149 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %150 = constant %149 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 1 : i64} : <>, <i64>
    %151 = shrui %115#1, %150 {handshake.bb = 1 : ui32, handshake.name = "shrui11"} : <i64>
    %152 = buffer %31#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i64>
    %153 = xori %110#2, %152 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i64>
    %154 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %155 = constant %154 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 1 : i64} : <>, <i64>
    %156 = shrui %153, %155 {handshake.bb = 1 : ui32, handshake.name = "shrui12"} : <i64>
    %157 = buffer %31#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i64>
    %158 = andi %110#1, %157 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i64>
    %159 = addi %156, %158 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i64>
    %160 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %161 = constant %160 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 1 : i64} : <>, <i64>
    %162 = shrui %115#0, %161 {handshake.bb = 1 : ui32, handshake.name = "shrui13"} : <i64>
    %163 = buffer %27#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i64>
    %164 = addi %162, %163 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %165 = select %145#0[%148, %159] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i64>
    %166 = buffer %165, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i64>
    %167 = buffer %166, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i64>
    %168:5 = fork [5] %167 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i64>
    %169 = trunci %168#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i64> to <i1>
    %170 = constant %33 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = true} : <>, <i1>
    %171 = select %145#1[%151, %164] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i64>
    %172 = buffer %171, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i64>
    %173 = buffer %172, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i64>
    %174:3 = fork [3] %173 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i64>
    %175 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %176 = constant %175 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 1 : i64} : <>, <i64>
    %177 = shrui %121#0, %176 {handshake.bb = 1 : ui32, handshake.name = "shrui14"} : <i64>
    %178 = buffer %177, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i64>
    %179:3 = fork [3] %178 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i64>
    %180 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_1"} : <>
    %181 = constant %180 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_1", value = 0 : i64} : <>, <i64>
    %182 = cmpi eq, %179#2, %181 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i64>
    %183 = buffer %138#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i1>
    %184 = select %183[%126, %168#4] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i64>
    %185 = buffer %138#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i1>
    %186 = select %185[%128, %174#2] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i64>
    %187 = select %138#2[%129, %179#1] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i64>
    %188 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %189 = constant %188 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %190 = xori %138#1, %189 {handshake.bb = 1 : ui32, handshake.name = "xori7"} : <i1>
    %191 = andi %190, %182 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %192 = ori %138#0, %191 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %193 = buffer %192, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i1>
    %194 = buffer %193, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i1>
    %195:5 = fork [5] %194 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i1>
    %196 = andi %169, %170 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %197 = constant %34 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = false} : <>, <i1>
    %198 = cmpi eq, %196, %197 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %199:2 = fork [2] %198 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i1>
    %200 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %201 = constant %200 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 1 : i64} : <>, <i64>
    %202 = shrui %168#3, %201 {handshake.bb = 1 : ui32, handshake.name = "shrui15"} : <i64>
    %203 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %204 = constant %203 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 1 : i64} : <>, <i64>
    %205 = shrui %174#1, %204 {handshake.bb = 1 : ui32, handshake.name = "shrui16"} : <i64>
    %206 = buffer %31#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i64>
    %207 = xori %168#2, %206 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i64>
    %208 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %209 = constant %208 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 1 : i64} : <>, <i64>
    %210 = shrui %207, %209 {handshake.bb = 1 : ui32, handshake.name = "shrui17"} : <i64>
    %211 = buffer %31#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i64>
    %212 = andi %168#1, %211 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i64>
    %213 = addi %210, %212 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i64>
    %214 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %215 = constant %214 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 1 : i64} : <>, <i64>
    %216 = shrui %174#0, %215 {handshake.bb = 1 : ui32, handshake.name = "shrui18"} : <i64>
    %217 = buffer %27#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i64>
    %218 = addi %216, %217 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i64>
    %219 = select %199#0[%202, %213] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i64>
    %220 = select %199#1[%205, %218] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i64>
    %221 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %222 = constant %221 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 1 : i64} : <>, <i64>
    %223 = buffer %179#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i64>
    %224 = buffer %223, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i64>
    %225 = shrui %224, %222 {handshake.bb = 1 : ui32, handshake.name = "shrui19"} : <i64>
    %226:2 = fork [2] %225 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i64>
    %227 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %228 = constant %227 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = 0 : i64} : <>, <i64>
    %229 = cmpi eq, %226#1, %228 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i64>
    %230 = buffer %184, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i64>
    %231 = buffer %230, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i64>
    %232 = buffer %195#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i1>
    %233 = buffer %219, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i64>
    %234 = buffer %233, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i64>
    %235 = select %232[%231, %234] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i64>
    %236 = select %195#3[%186, %220] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i64>
    %237 = buffer %187, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i64>
    %238 = buffer %237, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i64>
    %239 = buffer %195#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i1>
    %240 = buffer %226#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i64>
    %241 = buffer %240, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i64>
    %242 = select %239[%238, %241] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i64>
    %243 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %244 = constant %243 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %245 = xori %195#1, %244 {handshake.bb = 1 : ui32, handshake.name = "xori8"} : <i1>
    %246 = andi %245, %229 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %247 = buffer %195#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i1>
    %248 = ori %247, %246 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %249 = buffer %248, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i1>
    %250 = buffer %249, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i1>
    %251:6 = fork [6] %250 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %251#5, %235 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    %252 = buffer %236, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <i64>
    %253 = buffer %252, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <i64>
    %trueResult_10, %falseResult_11 = cond_br %251#4, %253 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i64>
    %254 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <>
    %255 = buffer %254, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <>
    %trueResult_12, %falseResult_13 = cond_br %251#3, %255 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %trueResult_14, %falseResult_15 = cond_br %251#2, %242 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i64>
    sink %trueResult_14 {handshake.name = "sink2"} : <i64>
    %256 = buffer %27#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i64>
    %trueResult_16, %falseResult_17 = cond_br %251#1, %256 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i64>
    sink %trueResult_16 {handshake.name = "sink3"} : <i64>
    %257 = buffer %31#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i64>
    %trueResult_18, %falseResult_19 = cond_br %251#0, %257 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i64>
    sink %trueResult_18 {handshake.name = "sink4"} : <i64>
    %258 = mux %265#0 [%8, %trueResult_8] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %259 = buffer %258, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer70"} : <i64>
    %260:2 = fork [2] %259 {handshake.bb = 2 : ui32, handshake.name = "fork32"} : <i64>
    %261 = mux %265#1 [%11, %trueResult_10] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i64>, <i64>] to <i64>
    %262 = buffer %261, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer71"} : <i64>
    %263:2 = fork [2] %262 {handshake.bb = 2 : ui32, handshake.name = "fork33"} : <i64>
    %result_20, %index_21 = control_merge [%trueResult_2, %trueResult_12]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %264 = buffer %index_21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer72"} : <i1>
    %265:2 = fork [2] %264 {handshake.bb = 2 : ui32, handshake.name = "fork34"} : <i1>
    sink %result_20 {handshake.name = "sink5"} : <>
    %266 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %267 = constant %266 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = 32 : i64} : <>, <i64>
    %268 = xori %260#1, %263#1 {handshake.bb = 2 : ui32, handshake.name = "xori4"} : <i64>
    %269 = shrui %268, %267 {handshake.bb = 2 : ui32, handshake.name = "shrui20"} : <i64>
    %270 = buffer %269, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer73"} : <i64>
    %271 = buffer %270, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer74"} : <i64>
    %272 = xori %263#0, %271 {handshake.bb = 2 : ui32, handshake.name = "xori5"} : <i64>
    %273 = xori %272, %260#0 {handshake.bb = 2 : ui32, handshake.name = "xori6"} : <i64>
    %274 = trunci %273 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %274, %0#2 : <i32>, <>
  }
}

