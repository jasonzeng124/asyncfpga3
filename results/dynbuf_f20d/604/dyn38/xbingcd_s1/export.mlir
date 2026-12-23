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
    %13 = mux %30#0 [%12#1, %falseResult_15] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %14 = mux %30#1 [%10, %falseResult_11] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %17:2 = fork [2] %16 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i64>
    %18 = mux %30#2 [%7, %falseResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i64>
    %20:4 = fork [4] %19 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i64>
    %21 = buffer %20#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i64>
    %22 = trunci %21 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i1>
    %23 = mux %30#3 [%12#0, %falseResult_17] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i64>, <i64>] to <i64>
    %24 = buffer %23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i64>
    %25 = buffer %24, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i64>
    %26:5 = fork [5] %25 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i64>
    %27 = mux %30#4 [%falseResult_7, %falseResult_19] {handshake.bb = 1 : ui32, handshake.name = "mux4"} : <i1>, [<i64>, <i64>] to <i64>
    %28 = buffer %27, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i64>
    %29:9 = fork [9] %28 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i64>
    %result, %index = control_merge [%falseResult_3, %falseResult_13]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %30:5 = fork [5] %index {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i1>
    %31 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %32 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %33 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %34 = constant %33 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %35 = andi %22, %34 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %36 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %37 = constant %36 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = false} : <>, <i1>
    %38 = cmpi eq, %35, %37 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i1>
    %40:2 = fork [2] %39 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %41 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_19"} : <>
    %42 = constant %41 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_19", value = 1 : i64} : <>, <i64>
    %43 = shrui %20#3, %42 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i64>
    %44 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_18"} : <>
    %45 = constant %44 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_18", value = 1 : i64} : <>, <i64>
    %46 = shrui %17#1, %45 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i64>
    %47 = xori %20#2, %29#8 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i64>
    %48 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_17"} : <>
    %49 = constant %48 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_17", value = 1 : i64} : <>, <i64>
    %50 = buffer %47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i64>
    %51 = shrui %50, %49 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i64>
    %52 = andi %20#1, %29#7 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i64>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i64>
    %54 = addi %51, %53 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i64>
    %55 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_16"} : <>
    %56 = constant %55 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_16", value = 1 : i64} : <>, <i64>
    %57 = shrui %17#0, %56 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i64>
    %58 = addi %57, %26#4 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i64>
    %59 = buffer %43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i64>
    %60 = buffer %54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i64>
    %61 = select %40#0[%59, %60] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %62:5 = fork [5] %61 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %63 = buffer %62#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i64>
    %64 = trunci %63 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i64> to <i1>
    %65 = buffer %58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i64>
    %66 = select %40#1[%46, %65] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %67 = buffer %66, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i64>
    %68:3 = fork [3] %67 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %69 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_15"} : <>
    %70 = constant %69 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_15", value = 1 : i64} : <>, <i64>
    %71 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %72 = shrui %71, %70 {handshake.bb = 1 : ui32, handshake.name = "shrui4"} : <i64>
    %73 = buffer %72, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i64>
    %74:4 = fork [4] %73 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %75 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_4"} : <>
    %76 = constant %75 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_4", value = 0 : i64} : <>, <i64>
    %77 = cmpi eq, %74#3, %76 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %78 = buffer %77, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i1>
    %79:4 = fork [4] %78 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %80 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %81 = constant %80 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = true} : <>, <i1>
    %82 = andi %64, %81 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %83 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %84 = constant %83 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = false} : <>, <i1>
    %85 = cmpi eq, %82, %84 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %86 = buffer %85, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i1>
    %87:2 = fork [2] %86 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %88 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_14"} : <>
    %89 = constant %88 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_14", value = 1 : i64} : <>, <i64>
    %90 = buffer %62#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i64>
    %91 = shrui %90, %89 {handshake.bb = 1 : ui32, handshake.name = "shrui5"} : <i64>
    %92 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_13"} : <>
    %93 = constant %92 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_13", value = 1 : i64} : <>, <i64>
    %94 = shrui %68#2, %93 {handshake.bb = 1 : ui32, handshake.name = "shrui6"} : <i64>
    %95 = buffer %29#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i64>
    %96 = xori %62#3, %95 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i64>
    %97 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_12"} : <>
    %98 = constant %97 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_12", value = 1 : i64} : <>, <i64>
    %99 = buffer %96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i64>
    %100 = shrui %99, %98 {handshake.bb = 1 : ui32, handshake.name = "shrui7"} : <i64>
    %101 = buffer %29#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i64>
    %102 = andi %62#2, %101 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i64>
    %103 = buffer %102, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i64>
    %104 = addi %100, %103 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i64>
    %105 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_11"} : <>
    %106 = constant %105 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_11", value = 1 : i64} : <>, <i64>
    %107 = shrui %68#1, %106 {handshake.bb = 1 : ui32, handshake.name = "shrui8"} : <i64>
    %108 = buffer %26#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i64>
    %109 = addi %107, %108 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %110 = buffer %104, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i64>
    %111 = select %87#0[%91, %110] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %112:5 = fork [5] %111 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i64>
    %113 = trunci %112#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i1>
    %114 = buffer %109, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i64>
    %115 = select %87#1[%94, %114] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %116:3 = fork [3] %115 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i64>
    %117 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_10"} : <>
    %118 = constant %117 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_10", value = 1 : i64} : <>, <i64>
    %119 = buffer %74#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i64>
    %120 = shrui %119, %118 {handshake.bb = 1 : ui32, handshake.name = "shrui9"} : <i64>
    %121:3 = fork [3] %120 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i64>
    %122 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_3"} : <>
    %123 = constant %122 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_3", value = 0 : i64} : <>, <i64>
    %124 = cmpi eq, %121#2, %123 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %125 = select %79#3[%62#1, %112#4] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %126 = select %79#2[%68#0, %116#2] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i64>
    %127 = select %79#1[%74#1, %121#1] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i64>
    %128 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_2"} : <>
    %129 = constant %128 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_2", value = 0 : i64} : <>, <i64>
    %130 = buffer %74#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i64>
    %131 = cmpi ne, %130, %129 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i64>
    %132 = andi %131, %124 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %133 = buffer %79#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i1>
    %134 = buffer %132, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i1>
    %135 = ori %133, %134 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %136 = buffer %135, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i1>
    %137:5 = fork [5] %136 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i1>
    %138 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %139 = constant %138 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = true} : <>, <i1>
    %140 = andi %113, %139 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %141 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %142 = constant %141 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = false} : <>, <i1>
    %143 = buffer %140, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i1>
    %144 = cmpi eq, %143, %142 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %145 = buffer %144, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i1>
    %146:2 = fork [2] %145 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i1>
    %147 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_9"} : <>
    %148 = constant %147 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_9", value = 1 : i64} : <>, <i64>
    %149 = shrui %112#3, %148 {handshake.bb = 1 : ui32, handshake.name = "shrui10"} : <i64>
    %150 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %151 = constant %150 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 1 : i64} : <>, <i64>
    %152 = shrui %116#1, %151 {handshake.bb = 1 : ui32, handshake.name = "shrui11"} : <i64>
    %153 = buffer %29#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i64>
    %154 = xori %112#2, %153 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i64>
    %155 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %156 = constant %155 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 1 : i64} : <>, <i64>
    %157 = buffer %154, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i64>
    %158 = shrui %157, %156 {handshake.bb = 1 : ui32, handshake.name = "shrui12"} : <i64>
    %159 = buffer %29#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i64>
    %160 = andi %112#1, %159 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i64>
    %161 = buffer %160, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i64>
    %162 = addi %158, %161 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i64>
    %163 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %164 = constant %163 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 1 : i64} : <>, <i64>
    %165 = buffer %116#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i64>
    %166 = shrui %165, %164 {handshake.bb = 1 : ui32, handshake.name = "shrui13"} : <i64>
    %167 = buffer %26#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i64>
    %168 = addi %166, %167 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %169 = buffer %149, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i64>
    %170 = buffer %162, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i64>
    %171 = select %146#0[%169, %170] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i64>
    %172:5 = fork [5] %171 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i64>
    %173 = buffer %172#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i64>
    %174 = trunci %173 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i64> to <i1>
    %175 = constant %31 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = true} : <>, <i1>
    %176 = buffer %168, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i64>
    %177 = select %146#1[%152, %176] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i64>
    %178 = buffer %177, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i64>
    %179:3 = fork [3] %178 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i64>
    %180 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %181 = constant %180 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 1 : i64} : <>, <i64>
    %182 = shrui %121#0, %181 {handshake.bb = 1 : ui32, handshake.name = "shrui14"} : <i64>
    %183:3 = fork [3] %182 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i64>
    %184 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_1"} : <>
    %185 = constant %184 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_1", value = 0 : i64} : <>, <i64>
    %186 = cmpi eq, %183#2, %185 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i64>
    %187 = buffer %125, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i64>
    %188 = select %137#4[%187, %172#4] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i64>
    %189 = buffer %126, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i64>
    %190 = buffer %137#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i1>
    %191 = select %190[%189, %179#2] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i64>
    %192 = buffer %183#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i64>
    %193 = select %137#2[%127, %192] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i64>
    %194 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %195 = constant %194 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %196 = xori %137#1, %195 {handshake.bb = 1 : ui32, handshake.name = "xori7"} : <i1>
    %197 = buffer %186, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i1>
    %198 = andi %196, %197 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %199 = buffer %137#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i1>
    %200 = buffer %198, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i1>
    %201 = ori %199, %200 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %202:5 = fork [5] %201 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i1>
    %203 = andi %174, %175 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %204 = constant %32 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = false} : <>, <i1>
    %205 = cmpi eq, %203, %204 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %206 = buffer %205, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <i1>
    %207:2 = fork [2] %206 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i1>
    %208 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %209 = constant %208 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 1 : i64} : <>, <i64>
    %210 = shrui %172#3, %209 {handshake.bb = 1 : ui32, handshake.name = "shrui15"} : <i64>
    %211 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %212 = constant %211 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 1 : i64} : <>, <i64>
    %213 = shrui %179#1, %212 {handshake.bb = 1 : ui32, handshake.name = "shrui16"} : <i64>
    %214 = buffer %29#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i64>
    %215 = xori %172#2, %214 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i64>
    %216 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %217 = constant %216 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 1 : i64} : <>, <i64>
    %218 = buffer %215, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i64>
    %219 = shrui %218, %217 {handshake.bb = 1 : ui32, handshake.name = "shrui17"} : <i64>
    %220 = buffer %29#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i64>
    %221 = andi %172#1, %220 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i64>
    %222 = buffer %221, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i64>
    %223 = addi %219, %222 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i64>
    %224 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %225 = constant %224 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 1 : i64} : <>, <i64>
    %226 = shrui %179#0, %225 {handshake.bb = 1 : ui32, handshake.name = "shrui18"} : <i64>
    %227 = buffer %26#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i64>
    %228 = addi %226, %227 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i64>
    %229 = buffer %210, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <i64>
    %230 = buffer %223, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer68"} : <i64>
    %231 = select %207#0[%229, %230] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i64>
    %232 = buffer %228, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer69"} : <i64>
    %233 = select %207#1[%213, %232] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i64>
    %234 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %235 = constant %234 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 1 : i64} : <>, <i64>
    %236 = shrui %183#0, %235 {handshake.bb = 1 : ui32, handshake.name = "shrui19"} : <i64>
    %237:2 = fork [2] %236 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i64>
    %238 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %239 = constant %238 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = 0 : i64} : <>, <i64>
    %240 = cmpi eq, %237#1, %239 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i64>
    %241 = buffer %188, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i64>
    %242 = buffer %202#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i1>
    %243 = select %242[%241, %231] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i64>
    %244 = buffer %202#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i1>
    %245 = select %244[%191, %233] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i64>
    %246 = buffer %193, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i64>
    %247 = buffer %237#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer70"} : <i64>
    %248 = select %202#2[%246, %247] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i64>
    %249 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %250 = constant %249 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %251 = xori %202#1, %250 {handshake.bb = 1 : ui32, handshake.name = "xori8"} : <i1>
    %252 = buffer %240, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer71"} : <i1>
    %253 = buffer %251, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer75"} : <i1>
    %254 = andi %253, %252 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %255 = buffer %202#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i1>
    %256 = ori %255, %254 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %257 = buffer %256, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer76"} : <i1>
    %258:6 = fork [6] %257 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i1>
    %259 = buffer %243, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer72"} : <i64>
    %trueResult_8, %falseResult_9 = cond_br %258#5, %259 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    %260 = buffer %245, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer73"} : <i64>
    %trueResult_10, %falseResult_11 = cond_br %258#4, %260 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i64>
    %261 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <>
    %trueResult_12, %falseResult_13 = cond_br %258#3, %261 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %262 = buffer %248, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer74"} : <i64>
    %trueResult_14, %falseResult_15 = cond_br %258#2, %262 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i64>
    sink %trueResult_14 {handshake.name = "sink2"} : <i64>
    %263 = buffer %26#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i64>
    %trueResult_16, %falseResult_17 = cond_br %258#1, %263 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i64>
    sink %trueResult_16 {handshake.name = "sink3"} : <i64>
    %264 = buffer %29#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i64>
    %trueResult_18, %falseResult_19 = cond_br %258#0, %264 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i64>
    sink %trueResult_18 {handshake.name = "sink4"} : <i64>
    %265 = mux %270#0 [%8, %trueResult_8] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %266:2 = fork [2] %265 {handshake.bb = 2 : ui32, handshake.name = "fork32"} : <i64>
    %267 = mux %270#1 [%11, %trueResult_10] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i64>, <i64>] to <i64>
    %268 = buffer %267, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer77"} : <i64>
    %269:2 = fork [2] %268 {handshake.bb = 2 : ui32, handshake.name = "fork33"} : <i64>
    %result_20, %index_21 = control_merge [%trueResult_2, %trueResult_12]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %270:2 = fork [2] %index_21 {handshake.bb = 2 : ui32, handshake.name = "fork34"} : <i1>
    sink %result_20 {handshake.name = "sink5"} : <>
    %271 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %272 = constant %271 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = 32 : i64} : <>, <i64>
    %273 = xori %266#1, %269#1 {handshake.bb = 2 : ui32, handshake.name = "xori4"} : <i64>
    %274 = shrui %273, %272 {handshake.bb = 2 : ui32, handshake.name = "shrui20"} : <i64>
    %275 = buffer %274, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer78"} : <i64>
    %276 = xori %269#0, %275 {handshake.bb = 2 : ui32, handshake.name = "xori5"} : <i64>
    %277 = xori %276, %266#0 {handshake.bb = 2 : ui32, handshake.name = "xori6"} : <i64>
    %278 = trunci %277 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %278, %0#2 : <i32>, <>
  }
}

