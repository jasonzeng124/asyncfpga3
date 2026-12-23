module {
  handshake.func @xbingcd(%arg0: !handshake.channel<i64>, %arg1: !handshake.channel<i64>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "b", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:5 = fork [5] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i64>
    %2 = constant %0#4 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i64} : <>, <i64>
    %3 = cmpi eq, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i64>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer154"} : <i1>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 0 : ui32, handshake.name = "buffer155"} : <i1>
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
    %14 = buffer %falseResult_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer148"} : <i64>
    %15 = buffer %14, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer149"} : <i64>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer150"} : <i64>
    %17 = mux %43#0 [%13#1, %16] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %18 = buffer %43#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i1>
    %19 = mux %18 [%11, %falseResult_11] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i64>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %22:2 = fork [2] %21 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i64>
    %23 = buffer %43#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i1>
    %24 = buffer %23, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i1>
    %25 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer146"} : <i64>
    %26 = buffer %25, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer147"} : <i64>
    %27 = mux %24 [%8, %26] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %28:4 = fork [4] %27 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i64>
    %29 = trunci %28#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i1>
    %30 = buffer %falseResult_17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer151"} : <i64>
    %31 = mux %43#3 [%13#0, %30] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i64>, <i64>] to <i64>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %34:5 = fork [5] %33 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i64>
    %35 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer152"} : <i64>
    %36 = buffer %35, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer153"} : <i64>
    %37 = mux %43#4 [%falseResult_7, %36] {handshake.bb = 1 : ui32, handshake.name = "mux4"} : <i1>, [<i64>, <i64>] to <i64>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i64>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i64>
    %40:9 = fork [9] %39 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i64>
    %result, %index = control_merge [%falseResult_3, %falseResult_13]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %41 = buffer %index, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i1>
    %42 = buffer %41, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i1>
    %43:5 = fork [5] %42 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i1>
    %44 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %45 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %46 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %47 = constant %46 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %48 = andi %29, %47 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %49 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %50 = constant %49 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = false} : <>, <i1>
    %51 = buffer %48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i1>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i1>
    %53 = cmpi eq, %52, %50 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %54:2 = fork [2] %53 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %55 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_19"} : <>
    %56 = constant %55 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_19", value = 1 : i64} : <>, <i64>
    %57 = shrui %28#3, %56 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i64>
    %58 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_18"} : <>
    %59 = constant %58 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_18", value = 1 : i64} : <>, <i64>
    %60 = shrui %22#1, %59 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i64>
    %61 = xori %28#2, %40#8 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i64>
    %62 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_17"} : <>
    %63 = constant %62 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_17", value = 1 : i64} : <>, <i64>
    %64 = buffer %61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i64>
    %65 = buffer %64, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i64>
    %66 = shrui %65, %63 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i64>
    %67 = andi %28#1, %40#7 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i64>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i64>
    %69 = buffer %68, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i64>
    %70 = addi %66, %69 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i64>
    %71 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_16"} : <>
    %72 = constant %71 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_16", value = 1 : i64} : <>, <i64>
    %73 = shrui %22#0, %72 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i64>
    %74 = addi %73, %34#4 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i64>
    %75 = buffer %54#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i1>
    %76 = buffer %75, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i1>
    %77 = buffer %57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i64>
    %78 = buffer %77, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i64>
    %79 = buffer %70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i64>
    %80 = buffer %79, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i64>
    %81 = select %76[%78, %80] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %82:5 = fork [5] %81 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %83 = trunci %82#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i64> to <i1>
    %84 = buffer %74, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i64>
    %85 = buffer %84, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i64>
    %86 = select %54#1[%60, %85] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %87:3 = fork [3] %86 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %88 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_15"} : <>
    %89 = constant %88 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_15", value = 1 : i64} : <>, <i64>
    %90 = shrui %17, %89 {handshake.bb = 1 : ui32, handshake.name = "shrui4"} : <i64>
    %91 = buffer %90, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i64>
    %92 = buffer %91, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i64>
    %93:4 = fork [4] %92 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %94 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_4"} : <>
    %95 = constant %94 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_4", value = 0 : i64} : <>, <i64>
    %96 = cmpi eq, %93#3, %95 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %97 = buffer %96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i1>
    %98 = buffer %97, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i1>
    %99:4 = fork [4] %98 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %100 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %101 = constant %100 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = true} : <>, <i1>
    %102 = andi %83, %101 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %103 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %104 = constant %103 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = false} : <>, <i1>
    %105 = buffer %102, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i1>
    %106 = buffer %105, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i1>
    %107 = cmpi eq, %106, %104 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %108:2 = fork [2] %107 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %109 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_14"} : <>
    %110 = constant %109 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_14", value = 1 : i64} : <>, <i64>
    %111 = shrui %82#4, %110 {handshake.bb = 1 : ui32, handshake.name = "shrui5"} : <i64>
    %112 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_13"} : <>
    %113 = constant %112 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_13", value = 1 : i64} : <>, <i64>
    %114 = buffer %87#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i64>
    %115 = buffer %114, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i64>
    %116 = shrui %115, %113 {handshake.bb = 1 : ui32, handshake.name = "shrui6"} : <i64>
    %117 = buffer %40#6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i64>
    %118 = xori %82#3, %117 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i64>
    %119 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_12"} : <>
    %120 = constant %119 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_12", value = 1 : i64} : <>, <i64>
    %121 = buffer %118, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i64>
    %122 = buffer %121, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i64>
    %123 = shrui %122, %120 {handshake.bb = 1 : ui32, handshake.name = "shrui7"} : <i64>
    %124 = buffer %40#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i64>
    %125 = andi %82#2, %124 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i64>
    %126 = buffer %125, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i64>
    %127 = buffer %126, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i64>
    %128 = addi %123, %127 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i64>
    %129 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_11"} : <>
    %130 = constant %129 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_11", value = 1 : i64} : <>, <i64>
    %131 = buffer %87#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i64>
    %132 = buffer %131, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i64>
    %133 = shrui %132, %130 {handshake.bb = 1 : ui32, handshake.name = "shrui8"} : <i64>
    %134 = buffer %34#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i64>
    %135 = addi %133, %134 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %136 = buffer %108#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i1>
    %137 = buffer %136, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i1>
    %138 = buffer %111, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i64>
    %139 = buffer %138, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i64>
    %140 = buffer %128, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i64>
    %141 = buffer %140, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i64>
    %142 = select %137[%139, %141] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %143:5 = fork [5] %142 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i64>
    %144 = trunci %143#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i1>
    %145 = buffer %135, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i64>
    %146 = buffer %145, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i64>
    %147 = select %108#1[%116, %146] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %148 = buffer %147, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <i64>
    %149 = buffer %148, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i64>
    %150:3 = fork [3] %149 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i64>
    %151 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_10"} : <>
    %152 = constant %151 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_10", value = 1 : i64} : <>, <i64>
    %153 = shrui %93#2, %152 {handshake.bb = 1 : ui32, handshake.name = "shrui9"} : <i64>
    %154 = buffer %153, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i64>
    %155 = buffer %154, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer68"} : <i64>
    %156:3 = fork [3] %155 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i64>
    %157 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_3"} : <>
    %158 = constant %157 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_3", value = 0 : i64} : <>, <i64>
    %159 = cmpi eq, %156#2, %158 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %160 = buffer %143#4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <i64>
    %161 = select %99#3[%82#1, %160] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %162 = buffer %87#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i64>
    %163 = buffer %162, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i64>
    %164 = buffer %99#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i1>
    %165 = select %164[%163, %150#2] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i64>
    %166 = buffer %156#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer69"} : <i64>
    %167 = select %99#1[%93#1, %166] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i64>
    %168 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_2"} : <>
    %169 = constant %168 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_2", value = 0 : i64} : <>, <i64>
    %170 = cmpi ne, %93#0, %169 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i64>
    %171 = buffer %159, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer70"} : <i1>
    %172 = buffer %171, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer71"} : <i1>
    %173 = buffer %170, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer74"} : <i1>
    %174 = buffer %173, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer75"} : <i1>
    %175 = andi %174, %172 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %176 = ori %99#0, %175 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %177 = buffer %176, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer76"} : <i1>
    %178 = buffer %177, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer77"} : <i1>
    %179:5 = fork [5] %178 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i1>
    %180 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %181 = constant %180 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = true} : <>, <i1>
    %182 = andi %144, %181 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %183 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %184 = constant %183 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = false} : <>, <i1>
    %185 = buffer %182, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer81"} : <i1>
    %186 = buffer %185, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer82"} : <i1>
    %187 = cmpi eq, %186, %184 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %188:2 = fork [2] %187 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i1>
    %189 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_9"} : <>
    %190 = constant %189 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_9", value = 1 : i64} : <>, <i64>
    %191 = shrui %143#3, %190 {handshake.bb = 1 : ui32, handshake.name = "shrui10"} : <i64>
    %192 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %193 = constant %192 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 1 : i64} : <>, <i64>
    %194 = shrui %150#1, %193 {handshake.bb = 1 : ui32, handshake.name = "shrui11"} : <i64>
    %195 = buffer %40#4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i64>
    %196 = xori %143#2, %195 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i64>
    %197 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %198 = constant %197 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 1 : i64} : <>, <i64>
    %199 = buffer %196, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer87"} : <i64>
    %200 = buffer %199, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer88"} : <i64>
    %201 = shrui %200, %198 {handshake.bb = 1 : ui32, handshake.name = "shrui12"} : <i64>
    %202 = buffer %40#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i64>
    %203 = andi %143#1, %202 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i64>
    %204 = buffer %203, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer89"} : <i64>
    %205 = buffer %204, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer90"} : <i64>
    %206 = addi %201, %205 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i64>
    %207 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %208 = constant %207 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 1 : i64} : <>, <i64>
    %209 = shrui %150#0, %208 {handshake.bb = 1 : ui32, handshake.name = "shrui13"} : <i64>
    %210 = buffer %34#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i64>
    %211 = addi %209, %210 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %212 = buffer %188#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer83"} : <i1>
    %213 = buffer %212, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer84"} : <i1>
    %214 = buffer %191, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer85"} : <i64>
    %215 = buffer %214, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer86"} : <i64>
    %216 = buffer %206, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer91"} : <i64>
    %217 = buffer %216, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer92"} : <i64>
    %218 = buffer %217, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer93"} : <i64>
    %219 = select %213[%215, %218] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i64>
    %220:5 = fork [5] %219 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i64>
    %221 = trunci %220#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i64> to <i1>
    %222 = constant %44 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = true} : <>, <i1>
    %223 = buffer %211, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer94"} : <i64>
    %224 = buffer %223, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer95"} : <i64>
    %225 = select %188#1[%194, %224] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i64>
    %226 = buffer %225, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer100"} : <i64>
    %227 = buffer %226, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer101"} : <i64>
    %228:3 = fork [3] %227 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i64>
    %229 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %230 = constant %229 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 1 : i64} : <>, <i64>
    %231 = shrui %156#0, %230 {handshake.bb = 1 : ui32, handshake.name = "shrui14"} : <i64>
    %232:3 = fork [3] %231 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i64>
    %233 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_1"} : <>
    %234 = constant %233 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_1", value = 0 : i64} : <>, <i64>
    %235 = cmpi eq, %232#2, %234 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i64>
    %236 = buffer %161, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer72"} : <i64>
    %237 = buffer %236, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer73"} : <i64>
    %238 = buffer %179#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer80"} : <i1>
    %239 = buffer %220#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer96"} : <i64>
    %240 = buffer %239, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer97"} : <i64>
    %241 = select %238[%237, %240] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i64>
    %242 = buffer %179#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer79"} : <i1>
    %243 = select %242[%165, %228#2] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i64>
    %244 = buffer %232#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer105"} : <i64>
    %245 = select %179#2[%167, %244] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i64>
    %246 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %247 = constant %246 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %248 = xori %179#1, %247 {handshake.bb = 1 : ui32, handshake.name = "xori7"} : <i1>
    %249 = buffer %235, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer106"} : <i1>
    %250 = buffer %249, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer107"} : <i1>
    %251 = andi %248, %250 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %252 = buffer %179#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer78"} : <i1>
    %253 = buffer %251, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer112"} : <i1>
    %254 = buffer %253, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer113"} : <i1>
    %255 = ori %252, %254 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %256:5 = fork [5] %255 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i1>
    %257 = buffer %221, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer98"} : <i1>
    %258 = buffer %257, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer99"} : <i1>
    %259 = andi %258, %222 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %260 = constant %45 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = false} : <>, <i1>
    %261 = cmpi eq, %259, %260 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %262 = buffer %261, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer118"} : <i1>
    %263 = buffer %262, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer119"} : <i1>
    %264:2 = fork [2] %263 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i1>
    %265 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %266 = constant %265 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 1 : i64} : <>, <i64>
    %267 = shrui %220#3, %266 {handshake.bb = 1 : ui32, handshake.name = "shrui15"} : <i64>
    %268 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %269 = constant %268 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 1 : i64} : <>, <i64>
    %270 = shrui %228#1, %269 {handshake.bb = 1 : ui32, handshake.name = "shrui16"} : <i64>
    %271 = buffer %40#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i64>
    %272 = xori %220#2, %271 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i64>
    %273 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %274 = constant %273 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 1 : i64} : <>, <i64>
    %275 = buffer %272, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer124"} : <i64>
    %276 = buffer %275, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer125"} : <i64>
    %277 = shrui %276, %274 {handshake.bb = 1 : ui32, handshake.name = "shrui17"} : <i64>
    %278 = buffer %40#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i64>
    %279 = buffer %278, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i64>
    %280 = andi %220#1, %279 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i64>
    %281 = buffer %280, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer126"} : <i64>
    %282 = buffer %281, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer127"} : <i64>
    %283 = addi %277, %282 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i64>
    %284 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %285 = constant %284 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 1 : i64} : <>, <i64>
    %286 = buffer %228#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer102"} : <i64>
    %287 = shrui %286, %285 {handshake.bb = 1 : ui32, handshake.name = "shrui18"} : <i64>
    %288 = buffer %34#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i64>
    %289 = addi %287, %288 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i64>
    %290 = buffer %267, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer120"} : <i64>
    %291 = buffer %290, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer121"} : <i64>
    %292 = buffer %283, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer128"} : <i64>
    %293 = buffer %292, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer129"} : <i64>
    %294 = select %264#0[%291, %293] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i64>
    %295 = buffer %270, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer122"} : <i64>
    %296 = buffer %295, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer123"} : <i64>
    %297 = buffer %289, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer130"} : <i64>
    %298 = buffer %297, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer131"} : <i64>
    %299 = select %264#1[%296, %298] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i64>
    %300 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %301 = constant %300 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 1 : i64} : <>, <i64>
    %302 = buffer %232#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer103"} : <i64>
    %303 = buffer %302, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer104"} : <i64>
    %304 = shrui %303, %301 {handshake.bb = 1 : ui32, handshake.name = "shrui19"} : <i64>
    %305:2 = fork [2] %304 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i64>
    %306 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %307 = constant %306 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = 0 : i64} : <>, <i64>
    %308 = cmpi eq, %305#1, %307 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i64>
    %309 = buffer %256#4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer117"} : <i1>
    %310 = select %309[%241, %294] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i64>
    %311 = buffer %243, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer108"} : <i64>
    %312 = buffer %311, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer109"} : <i64>
    %313 = buffer %256#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer116"} : <i1>
    %314 = select %313[%312, %299] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i64>
    %315 = buffer %245, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer110"} : <i64>
    %316 = buffer %315, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer111"} : <i64>
    %317 = select %256#2[%316, %305#0] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i64>
    %318 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %319 = constant %318 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %320 = xori %256#1, %319 {handshake.bb = 1 : ui32, handshake.name = "xori8"} : <i1>
    %321 = buffer %308, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer132"} : <i1>
    %322 = buffer %321, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer133"} : <i1>
    %323 = buffer %320, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer140"} : <i1>
    %324 = buffer %323, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer141"} : <i1>
    %325 = andi %324, %322 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %326 = buffer %256#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer114"} : <i1>
    %327 = buffer %326, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer115"} : <i1>
    %328 = ori %327, %325 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %329 = buffer %328, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer142"} : <i1>
    %330 = buffer %329, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer143"} : <i1>
    %331:6 = fork [6] %330 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i1>
    %332 = buffer %310, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer134"} : <i64>
    %333 = buffer %332, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer135"} : <i64>
    %334 = buffer %331#5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer145"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %334, %333 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    %335 = buffer %314, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer136"} : <i64>
    %336 = buffer %335, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer137"} : <i64>
    %337 = buffer %331#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer144"} : <i1>
    %trueResult_10, %falseResult_11 = cond_br %337, %336 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i64>
    %338 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <>
    %339 = buffer %338, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <>
    %trueResult_12, %falseResult_13 = cond_br %331#3, %339 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %340 = buffer %317, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer138"} : <i64>
    %341 = buffer %340, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer139"} : <i64>
    %trueResult_14, %falseResult_15 = cond_br %331#2, %341 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i64>
    sink %trueResult_14 {handshake.name = "sink2"} : <i64>
    %342 = buffer %34#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i64>
    %trueResult_16, %falseResult_17 = cond_br %331#1, %342 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i64>
    sink %trueResult_16 {handshake.name = "sink3"} : <i64>
    %343 = buffer %40#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i64>
    %trueResult_18, %falseResult_19 = cond_br %331#0, %343 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i64>
    sink %trueResult_18 {handshake.name = "sink4"} : <i64>
    %344 = buffer %9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer156"} : <i64>
    %345 = mux %356#0 [%344, %trueResult_8] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %346 = buffer %345, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer159"} : <i64>
    %347 = buffer %346, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer160"} : <i64>
    %348:2 = fork [2] %347 {handshake.bb = 2 : ui32, handshake.name = "fork32"} : <i64>
    %349 = buffer %12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer157"} : <i64>
    %350 = mux %356#1 [%349, %trueResult_10] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i64>, <i64>] to <i64>
    %351 = buffer %350, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer161"} : <i64>
    %352 = buffer %351, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer162"} : <i64>
    %353:2 = fork [2] %352 {handshake.bb = 2 : ui32, handshake.name = "fork33"} : <i64>
    %354 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer158"} : <>
    %result_20, %index_21 = control_merge [%354, %trueResult_12]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %355 = buffer %index_21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer163"} : <i1>
    %356:2 = fork [2] %355 {handshake.bb = 2 : ui32, handshake.name = "fork34"} : <i1>
    sink %result_20 {handshake.name = "sink5"} : <>
    %357 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %358 = constant %357 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = 32 : i64} : <>, <i64>
    %359 = xori %348#1, %353#1 {handshake.bb = 2 : ui32, handshake.name = "xori4"} : <i64>
    %360 = shrui %359, %358 {handshake.bb = 2 : ui32, handshake.name = "shrui20"} : <i64>
    %361 = buffer %360, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer164"} : <i64>
    %362 = buffer %361, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer165"} : <i64>
    %363 = xori %353#0, %362 {handshake.bb = 2 : ui32, handshake.name = "xori5"} : <i64>
    %364 = xori %363, %348#0 {handshake.bb = 2 : ui32, handshake.name = "xori6"} : <i64>
    %365 = trunci %364 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %365, %0#2 : <i32>, <>
  }
}

