module {
  handshake.func @xbingcd(%arg0: !handshake.channel<i64>, %arg1: !handshake.channel<i64>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "b", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:5 = fork [5] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i64>
    %2 = constant %0#4 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i64} : <>, <i64>
    %3 = cmpi eq, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i64>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 0 : ui32, handshake.name = "buffer55"} : <i1>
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
    %15:2 = fork [2] %14 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i64>
    %16 = mux %30#2 [%7, %falseResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
    %19:4 = fork [4] %18 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i64>
    %20 = trunci %19#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i1>
    %21 = mux %30#3 [%12#0, %falseResult_17] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i64>, <i64>] to <i64>
    %22 = buffer %21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %23 = buffer %22, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i64>
    %24:5 = fork [5] %23 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i64>
    %25 = mux %30#4 [%falseResult_7, %falseResult_19] {handshake.bb = 1 : ui32, handshake.name = "mux4"} : <i1>, [<i64>, <i64>] to <i64>
    %26 = buffer %25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i64>
    %27 = buffer %26, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i64>
    %28:9 = fork [9] %27 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i64>
    %29 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <>
    %result, %index = control_merge [%falseResult_3, %29]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %30:5 = fork [5] %index {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i1>
    %31 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %32 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %33 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %34 = constant %33 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %35 = andi %20, %34 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %36 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %37 = constant %36 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = false} : <>, <i1>
    %38 = cmpi eq, %35, %37 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %39:2 = fork [2] %38 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %40 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_19"} : <>
    %41 = constant %40 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_19", value = 1 : i64} : <>, <i64>
    %42 = shrui %19#3, %41 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i64>
    %43 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_18"} : <>
    %44 = constant %43 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_18", value = 1 : i64} : <>, <i64>
    %45 = shrui %15#1, %44 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i64>
    %46 = xori %19#2, %28#8 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i64>
    %47 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_17"} : <>
    %48 = constant %47 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_17", value = 1 : i64} : <>, <i64>
    %49 = shrui %46, %48 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i64>
    %50 = andi %19#1, %28#7 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i64>
    %51 = addi %49, %50 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i64>
    %52 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_16"} : <>
    %53 = constant %52 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_16", value = 1 : i64} : <>, <i64>
    %54 = buffer %15#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i64>
    %55 = shrui %54, %53 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i64>
    %56 = addi %55, %24#4 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i64>
    %57 = select %39#0[%42, %51] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i64>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i64>
    %60:5 = fork [5] %59 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %61 = trunci %60#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i64> to <i1>
    %62 = select %39#1[%45, %56] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i64>
    %64 = buffer %63, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i64>
    %65:3 = fork [3] %64 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %66 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_15"} : <>
    %67 = constant %66 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_15", value = 1 : i64} : <>, <i64>
    %68 = shrui %13, %67 {handshake.bb = 1 : ui32, handshake.name = "shrui4"} : <i64>
    %69 = buffer %68, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i64>
    %70 = buffer %69, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i64>
    %71:4 = fork [4] %70 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %72 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_4"} : <>
    %73 = constant %72 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_4", value = 0 : i64} : <>, <i64>
    %74 = cmpi eq, %71#3, %73 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %75 = buffer %74, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i1>
    %76:4 = fork [4] %75 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %77 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %78 = constant %77 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = true} : <>, <i1>
    %79 = andi %61, %78 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %80 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %81 = constant %80 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = false} : <>, <i1>
    %82 = cmpi eq, %79, %81 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %83:2 = fork [2] %82 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %84 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_14"} : <>
    %85 = constant %84 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_14", value = 1 : i64} : <>, <i64>
    %86 = shrui %60#4, %85 {handshake.bb = 1 : ui32, handshake.name = "shrui5"} : <i64>
    %87 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_13"} : <>
    %88 = constant %87 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_13", value = 1 : i64} : <>, <i64>
    %89 = shrui %65#2, %88 {handshake.bb = 1 : ui32, handshake.name = "shrui6"} : <i64>
    %90 = buffer %28#6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i64>
    %91 = xori %60#3, %90 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i64>
    %92 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_12"} : <>
    %93 = constant %92 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_12", value = 1 : i64} : <>, <i64>
    %94 = shrui %91, %93 {handshake.bb = 1 : ui32, handshake.name = "shrui7"} : <i64>
    %95 = buffer %28#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i64>
    %96 = andi %60#2, %95 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i64>
    %97 = addi %94, %96 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i64>
    %98 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_11"} : <>
    %99 = constant %98 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_11", value = 1 : i64} : <>, <i64>
    %100 = shrui %65#1, %99 {handshake.bb = 1 : ui32, handshake.name = "shrui8"} : <i64>
    %101 = buffer %24#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i64>
    %102 = addi %100, %101 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %103 = select %83#0[%86, %97] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %104 = buffer %103, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i64>
    %105 = buffer %104, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i64>
    %106:5 = fork [5] %105 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i64>
    %107 = trunci %106#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i1>
    %108 = select %83#1[%89, %102] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %109 = buffer %108, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i64>
    %110 = buffer %109, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i64>
    %111:3 = fork [3] %110 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i64>
    %112 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_10"} : <>
    %113 = constant %112 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_10", value = 1 : i64} : <>, <i64>
    %114 = shrui %71#2, %113 {handshake.bb = 1 : ui32, handshake.name = "shrui9"} : <i64>
    %115 = buffer %114, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i64>
    %116 = buffer %115, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i64>
    %117:3 = fork [3] %116 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i64>
    %118 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_3"} : <>
    %119 = constant %118 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_3", value = 0 : i64} : <>, <i64>
    %120 = cmpi eq, %117#2, %119 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %121 = buffer %76#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i1>
    %122 = select %121[%60#1, %106#4] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %123 = buffer %76#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i1>
    %124 = select %123[%65#0, %111#2] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i64>
    %125 = select %76#1[%71#1, %117#1] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i64>
    %126 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_2"} : <>
    %127 = constant %126 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_2", value = 0 : i64} : <>, <i64>
    %128 = cmpi ne, %71#0, %127 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i64>
    %129 = buffer %128, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i1>
    %130 = andi %129, %120 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %131 = ori %76#0, %130 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %132 = buffer %131, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i1>
    %133 = buffer %132, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i1>
    %134:5 = fork [5] %133 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i1>
    %135 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %136 = constant %135 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = true} : <>, <i1>
    %137 = andi %107, %136 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %138 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %139 = constant %138 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = false} : <>, <i1>
    %140 = cmpi eq, %137, %139 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %141:2 = fork [2] %140 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i1>
    %142 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_9"} : <>
    %143 = constant %142 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_9", value = 1 : i64} : <>, <i64>
    %144 = shrui %106#3, %143 {handshake.bb = 1 : ui32, handshake.name = "shrui10"} : <i64>
    %145 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %146 = constant %145 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 1 : i64} : <>, <i64>
    %147 = shrui %111#1, %146 {handshake.bb = 1 : ui32, handshake.name = "shrui11"} : <i64>
    %148 = buffer %28#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i64>
    %149 = xori %106#2, %148 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i64>
    %150 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %151 = constant %150 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 1 : i64} : <>, <i64>
    %152 = shrui %149, %151 {handshake.bb = 1 : ui32, handshake.name = "shrui12"} : <i64>
    %153 = buffer %28#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i64>
    %154 = andi %106#1, %153 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i64>
    %155 = addi %152, %154 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i64>
    %156 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %157 = constant %156 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 1 : i64} : <>, <i64>
    %158 = shrui %111#0, %157 {handshake.bb = 1 : ui32, handshake.name = "shrui13"} : <i64>
    %159 = buffer %24#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i64>
    %160 = addi %158, %159 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %161 = select %141#0[%144, %155] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i64>
    %162 = buffer %161, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i64>
    %163 = buffer %162, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i64>
    %164:5 = fork [5] %163 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i64>
    %165 = trunci %164#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i64> to <i1>
    %166 = constant %31 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = true} : <>, <i1>
    %167 = select %141#1[%147, %160] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i64>
    %168:3 = fork [3] %167 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i64>
    %169 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %170 = constant %169 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 1 : i64} : <>, <i64>
    %171 = shrui %117#0, %170 {handshake.bb = 1 : ui32, handshake.name = "shrui14"} : <i64>
    %172 = buffer %171, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i64>
    %173 = buffer %172, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i64>
    %174:3 = fork [3] %173 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i64>
    %175 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_1"} : <>
    %176 = constant %175 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_1", value = 0 : i64} : <>, <i64>
    %177 = cmpi eq, %174#2, %176 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i64>
    %178 = buffer %134#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i1>
    %179 = select %178[%122, %164#4] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i64>
    %180 = select %134#3[%124, %168#2] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i64>
    %181 = select %134#2[%125, %174#1] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i64>
    %182 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %183 = constant %182 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %184 = xori %134#1, %183 {handshake.bb = 1 : ui32, handshake.name = "xori7"} : <i1>
    %185 = andi %184, %177 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %186 = ori %134#0, %185 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %187 = buffer %186, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i1>
    %188 = buffer %187, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i1>
    %189:5 = fork [5] %188 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i1>
    %190 = andi %165, %166 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %191 = constant %32 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = false} : <>, <i1>
    %192 = cmpi eq, %190, %191 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %193:2 = fork [2] %192 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i1>
    %194 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %195 = constant %194 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 1 : i64} : <>, <i64>
    %196 = shrui %164#3, %195 {handshake.bb = 1 : ui32, handshake.name = "shrui15"} : <i64>
    %197 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %198 = constant %197 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 1 : i64} : <>, <i64>
    %199 = shrui %168#1, %198 {handshake.bb = 1 : ui32, handshake.name = "shrui16"} : <i64>
    %200 = buffer %28#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i64>
    %201 = xori %164#2, %200 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i64>
    %202 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %203 = constant %202 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 1 : i64} : <>, <i64>
    %204 = shrui %201, %203 {handshake.bb = 1 : ui32, handshake.name = "shrui17"} : <i64>
    %205 = buffer %28#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i64>
    %206 = andi %164#1, %205 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i64>
    %207 = addi %204, %206 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i64>
    %208 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %209 = constant %208 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 1 : i64} : <>, <i64>
    %210 = shrui %168#0, %209 {handshake.bb = 1 : ui32, handshake.name = "shrui18"} : <i64>
    %211 = buffer %24#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i64>
    %212 = buffer %210, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i64>
    %213 = buffer %212, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i64>
    %214 = addi %213, %211 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i64>
    %215 = select %193#0[%196, %207] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i64>
    %216 = select %193#1[%199, %214] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i64>
    %217 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %218 = constant %217 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 1 : i64} : <>, <i64>
    %219 = buffer %174#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i64>
    %220 = shrui %219, %218 {handshake.bb = 1 : ui32, handshake.name = "shrui19"} : <i64>
    %221:2 = fork [2] %220 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i64>
    %222 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %223 = constant %222 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = 0 : i64} : <>, <i64>
    %224 = cmpi eq, %221#1, %223 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i64>
    %225 = select %189#4[%179, %215] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i64>
    %226 = select %189#3[%180, %216] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i64>
    %227 = select %189#2[%181, %221#0] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i64>
    %228 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %229 = constant %228 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %230 = xori %189#1, %229 {handshake.bb = 1 : ui32, handshake.name = "xori8"} : <i1>
    %231 = andi %230, %224 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %232 = ori %189#0, %231 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %233 = buffer %232, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i1>
    %234 = buffer %233, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i1>
    %235:6 = fork [6] %234 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i1>
    %236 = buffer %225, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i64>
    %237 = buffer %236, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i64>
    %trueResult_8, %falseResult_9 = cond_br %235#5, %237 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    %238 = buffer %226, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i64>
    %239 = buffer %238, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i64>
    %trueResult_10, %falseResult_11 = cond_br %235#4, %239 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i64>
    %240 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <>
    %trueResult_12, %falseResult_13 = cond_br %235#3, %240 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %241 = buffer %227, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i64>
    %trueResult_14, %falseResult_15 = cond_br %235#2, %241 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i64>
    sink %trueResult_14 {handshake.name = "sink2"} : <i64>
    %242 = buffer %24#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i64>
    %trueResult_16, %falseResult_17 = cond_br %235#1, %242 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i64>
    sink %trueResult_16 {handshake.name = "sink3"} : <i64>
    %243 = buffer %28#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i64>
    %trueResult_18, %falseResult_19 = cond_br %235#0, %243 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i64>
    sink %trueResult_18 {handshake.name = "sink4"} : <i64>
    %244 = mux %250#0 [%8, %trueResult_8] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %245 = buffer %244, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer56"} : <i64>
    %246:2 = fork [2] %245 {handshake.bb = 2 : ui32, handshake.name = "fork32"} : <i64>
    %247 = mux %250#1 [%11, %trueResult_10] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i64>, <i64>] to <i64>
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

