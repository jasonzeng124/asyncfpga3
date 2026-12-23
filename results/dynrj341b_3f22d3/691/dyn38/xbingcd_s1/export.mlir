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
    %12 = buffer %falseResult_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i64>
    %13 = mux %33#0 [%11#1, %12] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %14 = buffer %33#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i1>
    %15 = mux %14 [%9, %falseResult_11] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %16:2 = fork [2] %15 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i64>
    %17 = mux %33#2 [%6, %falseResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %18:4 = fork [4] %17 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i64>
    %19 = buffer %18#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i64>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %21 = trunci %20 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i1>
    %22 = mux %33#3 [%11#0, %falseResult_17] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i64>, <i64>] to <i64>
    %23 = buffer %22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i64>
    %24 = buffer %23, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i64>
    %25:5 = fork [5] %24 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i64>
    %26 = buffer %falseResult_19, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i64>
    %27 = mux %33#4 [%falseResult_7, %26] {handshake.bb = 1 : ui32, handshake.name = "mux4"} : <i1>, [<i64>, <i64>] to <i64>
    %28 = buffer %27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i64>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i64>
    %30:9 = fork [9] %29 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i64>
    %31 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <>
    %result, %index = control_merge [%falseResult_3, %32]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %33:5 = fork [5] %index {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i1>
    %34 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %35 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %36 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %37 = constant %36 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %38 = andi %21, %37 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %39 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %40 = constant %39 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = false} : <>, <i1>
    %41 = cmpi eq, %38, %40 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %42:2 = fork [2] %41 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %43 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_19"} : <>
    %44 = constant %43 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_19", value = 1 : i64} : <>, <i64>
    %45 = buffer %18#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i64>
    %46 = buffer %45, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i64>
    %47 = shrui %46, %44 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i64>
    %48 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_18"} : <>
    %49 = constant %48 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_18", value = 1 : i64} : <>, <i64>
    %50 = shrui %16#1, %49 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i64>
    %51 = buffer %18#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i64>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i64>
    %53 = xori %52, %30#8 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i64>
    %54 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_17"} : <>
    %55 = constant %54 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_17", value = 1 : i64} : <>, <i64>
    %56 = shrui %53, %55 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i64>
    %57 = buffer %18#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %59 = andi %58, %30#7 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i64>
    %60 = addi %56, %59 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i64>
    %61 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_16"} : <>
    %62 = constant %61 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_16", value = 1 : i64} : <>, <i64>
    %63 = shrui %16#0, %62 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i64>
    %64 = addi %63, %25#4 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i64>
    %65 = select %42#0[%47, %60] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %66:5 = fork [5] %65 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %67 = trunci %66#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i64> to <i1>
    %68 = select %42#1[%50, %64] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %69:3 = fork [3] %68 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %70 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_15"} : <>
    %71 = constant %70 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_15", value = 1 : i64} : <>, <i64>
    %72 = shrui %13, %71 {handshake.bb = 1 : ui32, handshake.name = "shrui4"} : <i64>
    %73 = buffer %72, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i64>
    %74:4 = fork [4] %73 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %75 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_4"} : <>
    %76 = constant %75 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_4", value = 0 : i64} : <>, <i64>
    %77 = cmpi eq, %74#3, %76 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %78:4 = fork [4] %77 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %79 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %80 = constant %79 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = true} : <>, <i1>
    %81 = andi %67, %80 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %82 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %83 = constant %82 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = false} : <>, <i1>
    %84 = cmpi eq, %81, %83 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %85:2 = fork [2] %84 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %86 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_14"} : <>
    %87 = constant %86 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_14", value = 1 : i64} : <>, <i64>
    %88 = shrui %66#4, %87 {handshake.bb = 1 : ui32, handshake.name = "shrui5"} : <i64>
    %89 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_13"} : <>
    %90 = constant %89 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_13", value = 1 : i64} : <>, <i64>
    %91 = shrui %69#2, %90 {handshake.bb = 1 : ui32, handshake.name = "shrui6"} : <i64>
    %92 = xori %66#3, %30#6 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i64>
    %93 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_12"} : <>
    %94 = constant %93 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_12", value = 1 : i64} : <>, <i64>
    %95 = shrui %92, %94 {handshake.bb = 1 : ui32, handshake.name = "shrui7"} : <i64>
    %96 = andi %66#2, %30#5 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i64>
    %97 = addi %95, %96 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i64>
    %98 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_11"} : <>
    %99 = constant %98 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_11", value = 1 : i64} : <>, <i64>
    %100 = shrui %69#1, %99 {handshake.bb = 1 : ui32, handshake.name = "shrui8"} : <i64>
    %101 = addi %100, %25#3 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %102 = select %85#0[%88, %97] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %103 = buffer %102, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i64>
    %104:5 = fork [5] %103 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i64>
    %105 = trunci %104#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i1>
    %106 = select %85#1[%91, %101] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %107:3 = fork [3] %106 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i64>
    %108 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_10"} : <>
    %109 = constant %108 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_10", value = 1 : i64} : <>, <i64>
    %110 = shrui %74#2, %109 {handshake.bb = 1 : ui32, handshake.name = "shrui9"} : <i64>
    %111:3 = fork [3] %110 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i64>
    %112 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_3"} : <>
    %113 = constant %112 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_3", value = 0 : i64} : <>, <i64>
    %114 = cmpi eq, %111#2, %113 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %115 = buffer %78#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i1>
    %116 = select %115[%66#1, %104#4] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %117 = buffer %78#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i1>
    %118 = select %117[%69#0, %107#2] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i64>
    %119 = select %78#1[%74#1, %111#1] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i64>
    %120 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_2"} : <>
    %121 = constant %120 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_2", value = 0 : i64} : <>, <i64>
    %122 = cmpi ne, %74#0, %121 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i64>
    %123 = andi %122, %114 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %124 = ori %78#0, %123 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %125 = buffer %124, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i1>
    %126:5 = fork [5] %125 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i1>
    %127 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %128 = constant %127 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = true} : <>, <i1>
    %129 = andi %105, %128 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %130 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %131 = constant %130 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = false} : <>, <i1>
    %132 = cmpi eq, %129, %131 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %133:2 = fork [2] %132 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i1>
    %134 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_9"} : <>
    %135 = constant %134 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_9", value = 1 : i64} : <>, <i64>
    %136 = shrui %104#3, %135 {handshake.bb = 1 : ui32, handshake.name = "shrui10"} : <i64>
    %137 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %138 = constant %137 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 1 : i64} : <>, <i64>
    %139 = shrui %107#1, %138 {handshake.bb = 1 : ui32, handshake.name = "shrui11"} : <i64>
    %140 = xori %104#2, %30#4 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i64>
    %141 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %142 = constant %141 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 1 : i64} : <>, <i64>
    %143 = shrui %140, %142 {handshake.bb = 1 : ui32, handshake.name = "shrui12"} : <i64>
    %144 = andi %104#1, %30#3 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i64>
    %145 = addi %143, %144 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i64>
    %146 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %147 = constant %146 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 1 : i64} : <>, <i64>
    %148 = shrui %107#0, %147 {handshake.bb = 1 : ui32, handshake.name = "shrui13"} : <i64>
    %149 = addi %148, %25#2 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %150 = select %133#0[%136, %145] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i64>
    %151 = buffer %150, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i64>
    %152:5 = fork [5] %151 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i64>
    %153 = trunci %152#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i64> to <i1>
    %154 = constant %34 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = true} : <>, <i1>
    %155 = select %133#1[%139, %149] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i64>
    %156 = buffer %155, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i64>
    %157 = buffer %156, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i64>
    %158:3 = fork [3] %157 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i64>
    %159 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %160 = constant %159 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 1 : i64} : <>, <i64>
    %161 = shrui %111#0, %160 {handshake.bb = 1 : ui32, handshake.name = "shrui14"} : <i64>
    %162 = buffer %161, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i64>
    %163 = buffer %162, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i64>
    %164:3 = fork [3] %163 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i64>
    %165 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_1"} : <>
    %166 = constant %165 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_1", value = 0 : i64} : <>, <i64>
    %167 = cmpi eq, %164#2, %166 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i64>
    %168 = buffer %126#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i1>
    %169 = select %168[%116, %152#4] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i64>
    %170 = buffer %126#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i1>
    %171 = select %170[%118, %158#2] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i64>
    %172 = select %126#2[%119, %164#1] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i64>
    %173 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %174 = constant %173 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %175 = xori %126#1, %174 {handshake.bb = 1 : ui32, handshake.name = "xori7"} : <i1>
    %176 = andi %175, %167 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %177 = ori %126#0, %176 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %178:5 = fork [5] %177 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i1>
    %179 = andi %153, %154 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %180 = constant %35 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = false} : <>, <i1>
    %181 = cmpi eq, %179, %180 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %182:2 = fork [2] %181 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i1>
    %183 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %184 = constant %183 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 1 : i64} : <>, <i64>
    %185 = shrui %152#3, %184 {handshake.bb = 1 : ui32, handshake.name = "shrui15"} : <i64>
    %186 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %187 = constant %186 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 1 : i64} : <>, <i64>
    %188 = shrui %158#1, %187 {handshake.bb = 1 : ui32, handshake.name = "shrui16"} : <i64>
    %189 = buffer %30#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i64>
    %190 = xori %152#2, %189 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i64>
    %191 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %192 = constant %191 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 1 : i64} : <>, <i64>
    %193 = shrui %190, %192 {handshake.bb = 1 : ui32, handshake.name = "shrui17"} : <i64>
    %194 = buffer %30#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i64>
    %195 = andi %152#1, %194 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i64>
    %196 = addi %193, %195 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i64>
    %197 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %198 = constant %197 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 1 : i64} : <>, <i64>
    %199 = shrui %158#0, %198 {handshake.bb = 1 : ui32, handshake.name = "shrui18"} : <i64>
    %200 = buffer %25#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i64>
    %201 = addi %199, %200 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i64>
    %202 = select %182#0[%185, %196] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i64>
    %203 = select %182#1[%188, %201] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i64>
    %204 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %205 = constant %204 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 1 : i64} : <>, <i64>
    %206 = shrui %164#0, %205 {handshake.bb = 1 : ui32, handshake.name = "shrui19"} : <i64>
    %207:2 = fork [2] %206 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i64>
    %208 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %209 = constant %208 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = 0 : i64} : <>, <i64>
    %210 = cmpi eq, %207#1, %209 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i64>
    %211 = buffer %178#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i1>
    %212 = select %211[%169, %202] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i64>
    %213 = buffer %178#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i1>
    %214 = select %213[%171, %203] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i64>
    %215 = select %178#2[%172, %207#0] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i64>
    %216 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %217 = constant %216 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %218 = xori %178#1, %217 {handshake.bb = 1 : ui32, handshake.name = "xori8"} : <i1>
    %219 = andi %218, %210 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %220 = ori %178#0, %219 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %221:6 = fork [6] %220 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i1>
    %222 = buffer %221#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %222, %212 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    %223 = buffer %214, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i64>
    %224 = buffer %223, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i64>
    %225 = buffer %221#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i1>
    %226 = buffer %225, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i1>
    %trueResult_10, %falseResult_11 = cond_br %226, %224 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i64>
    %227 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <>
    %trueResult_12, %falseResult_13 = cond_br %221#3, %227 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %trueResult_14, %falseResult_15 = cond_br %221#2, %215 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i64>
    sink %trueResult_14 {handshake.name = "sink2"} : <i64>
    %228 = buffer %25#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i64>
    %229 = buffer %221#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %229, %228 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i64>
    sink %trueResult_16 {handshake.name = "sink3"} : <i64>
    %trueResult_18, %falseResult_19 = cond_br %221#0, %30#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i64>
    sink %trueResult_18 {handshake.name = "sink4"} : <i64>
    %230 = mux %234#0 [%7, %trueResult_8] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %231:2 = fork [2] %230 {handshake.bb = 2 : ui32, handshake.name = "fork32"} : <i64>
    %232 = mux %234#1 [%10, %trueResult_10] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i64>, <i64>] to <i64>
    %233:2 = fork [2] %232 {handshake.bb = 2 : ui32, handshake.name = "fork33"} : <i64>
    %result_20, %index_21 = control_merge [%trueResult_2, %trueResult_12]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %234:2 = fork [2] %index_21 {handshake.bb = 2 : ui32, handshake.name = "fork34"} : <i1>
    sink %result_20 {handshake.name = "sink5"} : <>
    %235 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %236 = constant %235 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = 32 : i64} : <>, <i64>
    %237 = xori %231#1, %233#1 {handshake.bb = 2 : ui32, handshake.name = "xori4"} : <i64>
    %238 = shrui %237, %236 {handshake.bb = 2 : ui32, handshake.name = "shrui20"} : <i64>
    %239 = xori %233#0, %238 {handshake.bb = 2 : ui32, handshake.name = "xori5"} : <i64>
    %240 = xori %239, %231#0 {handshake.bb = 2 : ui32, handshake.name = "xori6"} : <i64>
    %241 = trunci %240 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %241, %0#2 : <i32>, <>
  }
}

