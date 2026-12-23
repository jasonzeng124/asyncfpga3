module {
  handshake.func @xbingcd(%arg0: !handshake.channel<i64>, %arg1: !handshake.channel<i64>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "b", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %13 = buffer %32#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i1>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i1>
    %15 = mux %14 [%9, %falseResult_11] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %16:2 = fork [2] %15 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i64>
    %17 = buffer %32#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i1>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i1>
    %19 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer75"} : <i64>
    %20 = mux %18 [%6, %19] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %21 = buffer %20, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i64>
    %22:4 = fork [4] %21 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i64>
    %23 = trunci %22#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i1>
    %24 = mux %32#3 [%11#0, %falseResult_17] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i64>, <i64>] to <i64>
    %25 = buffer %24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %26 = buffer %25, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
    %27:5 = fork [5] %26 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i64>
    %28 = mux %32#4 [%falseResult_7, %falseResult_19] {handshake.bb = 1 : ui32, handshake.name = "mux4"} : <i1>, [<i64>, <i64>] to <i64>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i64>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i64>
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
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i1>
    %42:2 = fork [2] %41 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %43 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_19"} : <>
    %44 = constant %43 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_19", value = 1 : i64} : <>, <i64>
    %45 = shrui %22#3, %44 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i64>
    %46 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_18"} : <>
    %47 = constant %46 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_18", value = 1 : i64} : <>, <i64>
    %48 = shrui %16#1, %47 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i64>
    %49 = xori %22#2, %31#8 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i64>
    %50 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_17"} : <>
    %51 = constant %50 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_17", value = 1 : i64} : <>, <i64>
    %52 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i64>
    %53 = shrui %52, %51 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i64>
    %54 = andi %22#1, %31#7 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i64>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i64>
    %56 = addi %53, %55 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i64>
    %57 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_16"} : <>
    %58 = constant %57 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_16", value = 1 : i64} : <>, <i64>
    %59 = shrui %16#0, %58 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i64>
    %60 = addi %59, %27#4 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i64>
    %61 = buffer %45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i64>
    %62 = buffer %56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i64>
    %63 = select %42#0[%61, %62] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %64 = buffer %63, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i64>
    %65:5 = fork [5] %64 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %66 = trunci %65#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i64> to <i1>
    %67 = select %42#1[%48, %60] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i64>
    %69 = buffer %68, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i64>
    %70:3 = fork [3] %69 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %71 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_15"} : <>
    %72 = constant %71 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_15", value = 1 : i64} : <>, <i64>
    %73 = shrui %12, %72 {handshake.bb = 1 : ui32, handshake.name = "shrui4"} : <i64>
    %74 = buffer %73, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i64>
    %75 = buffer %74, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i64>
    %76:4 = fork [4] %75 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %77 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_4"} : <>
    %78 = constant %77 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_4", value = 0 : i64} : <>, <i64>
    %79 = cmpi eq, %76#3, %78 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %80 = buffer %79, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i1>
    %81:4 = fork [4] %80 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %82 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %83 = constant %82 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = true} : <>, <i1>
    %84 = andi %66, %83 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %85 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %86 = constant %85 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = false} : <>, <i1>
    %87 = cmpi eq, %84, %86 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %88:2 = fork [2] %87 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %89 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_14"} : <>
    %90 = constant %89 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_14", value = 1 : i64} : <>, <i64>
    %91 = shrui %65#4, %90 {handshake.bb = 1 : ui32, handshake.name = "shrui5"} : <i64>
    %92 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_13"} : <>
    %93 = constant %92 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_13", value = 1 : i64} : <>, <i64>
    %94 = shrui %70#2, %93 {handshake.bb = 1 : ui32, handshake.name = "shrui6"} : <i64>
    %95 = buffer %31#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i64>
    %96 = xori %65#3, %95 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i64>
    %97 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_12"} : <>
    %98 = constant %97 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_12", value = 1 : i64} : <>, <i64>
    %99 = shrui %96, %98 {handshake.bb = 1 : ui32, handshake.name = "shrui7"} : <i64>
    %100 = buffer %31#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i64>
    %101 = andi %65#2, %100 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i64>
    %102 = buffer %99, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i64>
    %103 = addi %102, %101 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i64>
    %104 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_11"} : <>
    %105 = constant %104 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_11", value = 1 : i64} : <>, <i64>
    %106 = shrui %70#1, %105 {handshake.bb = 1 : ui32, handshake.name = "shrui8"} : <i64>
    %107 = buffer %27#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i64>
    %108 = addi %106, %107 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %109 = select %88#0[%91, %103] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %110 = buffer %109, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i64>
    %111 = buffer %110, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i64>
    %112:5 = fork [5] %111 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i64>
    %113 = trunci %112#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i1>
    %114 = buffer %88#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i1>
    %115 = select %114[%94, %108] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %116 = buffer %115, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i64>
    %117 = buffer %116, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i64>
    %118:3 = fork [3] %117 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i64>
    %119 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_10"} : <>
    %120 = constant %119 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_10", value = 1 : i64} : <>, <i64>
    %121 = buffer %76#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i64>
    %122 = shrui %121, %120 {handshake.bb = 1 : ui32, handshake.name = "shrui9"} : <i64>
    %123:3 = fork [3] %122 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i64>
    %124 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_3"} : <>
    %125 = constant %124 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_3", value = 0 : i64} : <>, <i64>
    %126 = cmpi eq, %123#2, %125 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %127 = buffer %81#3, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i1>
    %128 = select %127[%65#1, %112#4] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %129 = buffer %81#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i1>
    %130 = buffer %129, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i1>
    %131 = select %130[%70#0, %118#2] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i64>
    %132 = select %81#1[%76#1, %123#1] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i64>
    %133 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_2"} : <>
    %134 = constant %133 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_2", value = 0 : i64} : <>, <i64>
    %135 = cmpi ne, %76#0, %134 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i64>
    %136 = andi %135, %126 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %137 = ori %81#0, %136 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %138 = buffer %137, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i1>
    %139 = buffer %138, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i1>
    %140:5 = fork [5] %139 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i1>
    %141 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %142 = constant %141 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = true} : <>, <i1>
    %143 = andi %113, %142 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %144 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %145 = constant %144 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = false} : <>, <i1>
    %146 = cmpi eq, %143, %145 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %147:2 = fork [2] %146 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i1>
    %148 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_9"} : <>
    %149 = constant %148 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_9", value = 1 : i64} : <>, <i64>
    %150 = shrui %112#3, %149 {handshake.bb = 1 : ui32, handshake.name = "shrui10"} : <i64>
    %151 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %152 = constant %151 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 1 : i64} : <>, <i64>
    %153 = shrui %118#1, %152 {handshake.bb = 1 : ui32, handshake.name = "shrui11"} : <i64>
    %154 = buffer %31#4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i64>
    %155 = xori %112#2, %154 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i64>
    %156 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %157 = constant %156 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 1 : i64} : <>, <i64>
    %158 = shrui %155, %157 {handshake.bb = 1 : ui32, handshake.name = "shrui12"} : <i64>
    %159 = buffer %31#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i64>
    %160 = andi %112#1, %159 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i64>
    %161 = addi %158, %160 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i64>
    %162 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %163 = constant %162 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 1 : i64} : <>, <i64>
    %164 = shrui %118#0, %163 {handshake.bb = 1 : ui32, handshake.name = "shrui13"} : <i64>
    %165 = buffer %27#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i64>
    %166 = addi %164, %165 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %167 = select %147#0[%150, %161] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i64>
    %168 = buffer %167, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i64>
    %169 = buffer %168, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i64>
    %170:5 = fork [5] %169 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i64>
    %171 = trunci %170#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i64> to <i1>
    %172 = constant %33 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = true} : <>, <i1>
    %173 = buffer %147#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i1>
    %174 = select %173[%153, %166] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i64>
    %175 = buffer %174, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i64>
    %176 = buffer %175, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i64>
    %177:3 = fork [3] %176 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i64>
    %178 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %179 = constant %178 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 1 : i64} : <>, <i64>
    %180 = shrui %123#0, %179 {handshake.bb = 1 : ui32, handshake.name = "shrui14"} : <i64>
    %181:3 = fork [3] %180 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i64>
    %182 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_1"} : <>
    %183 = constant %182 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_1", value = 0 : i64} : <>, <i64>
    %184 = buffer %181#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i64>
    %185 = cmpi eq, %184, %183 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i64>
    %186 = buffer %128, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i64>
    %187 = buffer %140#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i1>
    %188 = select %187[%186, %170#4] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i64>
    %189 = buffer %140#3, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i1>
    %190 = select %189[%131, %177#2] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i64>
    %191 = buffer %181#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i64>
    %192 = select %140#2[%132, %191] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i64>
    %193 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %194 = constant %193 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %195 = xori %140#1, %194 {handshake.bb = 1 : ui32, handshake.name = "xori7"} : <i1>
    %196 = andi %195, %185 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %197 = ori %140#0, %196 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %198 = buffer %197, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i1>
    %199 = buffer %198, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i1>
    %200:5 = fork [5] %199 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i1>
    %201 = andi %171, %172 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %202 = constant %34 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = false} : <>, <i1>
    %203 = cmpi eq, %201, %202 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %204:2 = fork [2] %203 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i1>
    %205 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %206 = constant %205 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 1 : i64} : <>, <i64>
    %207 = shrui %170#3, %206 {handshake.bb = 1 : ui32, handshake.name = "shrui15"} : <i64>
    %208 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %209 = constant %208 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 1 : i64} : <>, <i64>
    %210 = shrui %177#1, %209 {handshake.bb = 1 : ui32, handshake.name = "shrui16"} : <i64>
    %211 = buffer %31#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i64>
    %212 = xori %170#2, %211 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i64>
    %213 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %214 = constant %213 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 1 : i64} : <>, <i64>
    %215 = shrui %212, %214 {handshake.bb = 1 : ui32, handshake.name = "shrui17"} : <i64>
    %216 = buffer %31#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i64>
    %217 = andi %170#1, %216 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i64>
    %218 = buffer %217, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i64>
    %219 = addi %215, %218 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i64>
    %220 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %221 = constant %220 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 1 : i64} : <>, <i64>
    %222 = shrui %177#0, %221 {handshake.bb = 1 : ui32, handshake.name = "shrui18"} : <i64>
    %223 = buffer %27#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %224 = addi %222, %223 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i64>
    %225 = buffer %219, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i64>
    %226 = select %204#0[%207, %225] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i64>
    %227 = buffer %204#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i1>
    %228 = select %227[%210, %224] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i64>
    %229 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %230 = constant %229 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 1 : i64} : <>, <i64>
    %231 = buffer %181#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i64>
    %232 = buffer %231, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i64>
    %233 = shrui %232, %230 {handshake.bb = 1 : ui32, handshake.name = "shrui19"} : <i64>
    %234:2 = fork [2] %233 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i64>
    %235 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %236 = constant %235 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = 0 : i64} : <>, <i64>
    %237 = cmpi eq, %234#1, %236 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i64>
    %238 = buffer %200#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i1>
    %239 = select %238[%188, %226] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i64>
    %240 = buffer %200#3, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i1>
    %241 = select %240[%190, %228] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i64>
    %242 = select %200#2[%192, %234#0] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i64>
    %243 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %244 = constant %243 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %245 = xori %200#1, %244 {handshake.bb = 1 : ui32, handshake.name = "xori8"} : <i1>
    %246 = andi %245, %237 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %247 = buffer %200#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i1>
    %248 = buffer %246, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer70"} : <i1>
    %249 = buffer %248, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer71"} : <i1>
    %250 = ori %247, %249 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %251:6 = fork [6] %250 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i1>
    %252 = buffer %239, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <i64>
    %253 = buffer %252, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <i64>
    %254 = buffer %251#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer74"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %254, %253 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    %255 = buffer %241, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i64>
    %256 = buffer %255, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i64>
    %257 = buffer %251#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer72"} : <i1>
    %258 = buffer %257, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer73"} : <i1>
    %trueResult_10, %falseResult_11 = cond_br %258, %256 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i64>
    %259 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <>
    %260 = buffer %259, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <>
    %trueResult_12, %falseResult_13 = cond_br %251#3, %260 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %261 = buffer %242, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer68"} : <i64>
    %262 = buffer %261, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer69"} : <i64>
    %trueResult_14, %falseResult_15 = cond_br %251#2, %262 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i64>
    sink %trueResult_14 {handshake.name = "sink2"} : <i64>
    %trueResult_16, %falseResult_17 = cond_br %251#1, %27#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i64>
    sink %trueResult_16 {handshake.name = "sink3"} : <i64>
    %263 = buffer %31#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i64>
    %trueResult_18, %falseResult_19 = cond_br %251#0, %263 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i64>
    sink %trueResult_18 {handshake.name = "sink4"} : <i64>
    %264 = buffer %7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer76"} : <i64>
    %265 = mux %273#0 [%264, %trueResult_8] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %266 = buffer %265, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer78"} : <i64>
    %267:2 = fork [2] %266 {handshake.bb = 2 : ui32, handshake.name = "fork32"} : <i64>
    %268 = buffer %10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer77"} : <i64>
    %269 = mux %273#1 [%268, %trueResult_10] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i64>, <i64>] to <i64>
    %270 = buffer %269, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer79"} : <i64>
    %271:2 = fork [2] %270 {handshake.bb = 2 : ui32, handshake.name = "fork33"} : <i64>
    %result_20, %index_21 = control_merge [%trueResult_2, %trueResult_12]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %272 = buffer %index_21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer80"} : <i1>
    %273:2 = fork [2] %272 {handshake.bb = 2 : ui32, handshake.name = "fork34"} : <i1>
    sink %result_20 {handshake.name = "sink5"} : <>
    %274 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %275 = constant %274 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = 32 : i64} : <>, <i64>
    %276 = xori %267#1, %271#1 {handshake.bb = 2 : ui32, handshake.name = "xori4"} : <i64>
    %277 = shrui %276, %275 {handshake.bb = 2 : ui32, handshake.name = "shrui20"} : <i64>
    %278 = xori %271#0, %277 {handshake.bb = 2 : ui32, handshake.name = "xori5"} : <i64>
    %279 = xori %278, %267#0 {handshake.bb = 2 : ui32, handshake.name = "xori6"} : <i64>
    %280 = trunci %279 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %280, %0#2 : <i32>, <>
  }
}

