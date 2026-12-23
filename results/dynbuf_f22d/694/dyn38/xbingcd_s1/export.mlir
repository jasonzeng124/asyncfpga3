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
    %12 = mux %28#0 [%11#1, %falseResult_15] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %13 = mux %28#1 [%9, %falseResult_11] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %14:2 = fork [2] %13 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i64>
    %15 = mux %28#2 [%6, %falseResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i64>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %18:4 = fork [4] %17 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i64>
    %19 = trunci %18#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i1>
    %20 = mux %28#3 [%11#0, %falseResult_17] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i64>, <i64>] to <i64>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
    %22 = buffer %21, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %23:5 = fork [5] %22 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i64>
    %24 = mux %28#4 [%falseResult_7, %falseResult_19] {handshake.bb = 1 : ui32, handshake.name = "mux4"} : <i1>, [<i64>, <i64>] to <i64>
    %25 = buffer %24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i64>
    %26 = buffer %25, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i64>
    %27:9 = fork [9] %26 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i64>
    %result, %index = control_merge [%falseResult_3, %falseResult_13]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %28:5 = fork [5] %index {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i1>
    %29 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %30 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %31 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %32 = constant %31 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %33 = andi %19, %32 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %34 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %35 = constant %34 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = false} : <>, <i1>
    %36 = cmpi eq, %33, %35 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %37:2 = fork [2] %36 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %38 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_19"} : <>
    %39 = constant %38 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_19", value = 1 : i64} : <>, <i64>
    %40 = shrui %18#3, %39 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i64>
    %41 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_18"} : <>
    %42 = constant %41 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_18", value = 1 : i64} : <>, <i64>
    %43 = shrui %14#1, %42 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i64>
    %44 = xori %18#2, %27#8 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i64>
    %45 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_17"} : <>
    %46 = constant %45 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_17", value = 1 : i64} : <>, <i64>
    %47 = shrui %44, %46 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i64>
    %48 = andi %18#1, %27#7 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i64>
    %49 = addi %47, %48 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i64>
    %50 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_16"} : <>
    %51 = constant %50 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_16", value = 1 : i64} : <>, <i64>
    %52 = shrui %14#0, %51 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i64>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i64>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i64>
    %55 = addi %54, %23#4 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i64>
    %56 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i64>
    %57 = select %37#0[%40, %56] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %58:5 = fork [5] %57 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %59 = trunci %58#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i64> to <i1>
    %60 = buffer %43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i64>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i64>
    %62 = select %37#1[%61, %55] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %63:3 = fork [3] %62 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %64 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_15"} : <>
    %65 = constant %64 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_15", value = 1 : i64} : <>, <i64>
    %66 = shrui %12, %65 {handshake.bb = 1 : ui32, handshake.name = "shrui4"} : <i64>
    %67 = buffer %66, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i64>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i64>
    %69:4 = fork [4] %68 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %70 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_4"} : <>
    %71 = constant %70 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_4", value = 0 : i64} : <>, <i64>
    %72 = cmpi eq, %69#3, %71 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %73:4 = fork [4] %72 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %74 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %75 = constant %74 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = true} : <>, <i1>
    %76 = andi %59, %75 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %77 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %78 = constant %77 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = false} : <>, <i1>
    %79 = cmpi eq, %76, %78 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %80:2 = fork [2] %79 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %81 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_14"} : <>
    %82 = constant %81 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_14", value = 1 : i64} : <>, <i64>
    %83 = shrui %58#4, %82 {handshake.bb = 1 : ui32, handshake.name = "shrui5"} : <i64>
    %84 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_13"} : <>
    %85 = constant %84 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_13", value = 1 : i64} : <>, <i64>
    %86 = shrui %63#2, %85 {handshake.bb = 1 : ui32, handshake.name = "shrui6"} : <i64>
    %87 = xori %58#3, %27#6 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i64>
    %88 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_12"} : <>
    %89 = constant %88 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_12", value = 1 : i64} : <>, <i64>
    %90 = shrui %87, %89 {handshake.bb = 1 : ui32, handshake.name = "shrui7"} : <i64>
    %91 = andi %58#2, %27#5 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i64>
    %92 = addi %90, %91 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i64>
    %93 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_11"} : <>
    %94 = constant %93 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_11", value = 1 : i64} : <>, <i64>
    %95 = shrui %63#1, %94 {handshake.bb = 1 : ui32, handshake.name = "shrui8"} : <i64>
    %96 = addi %95, %23#3 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %97 = select %80#0[%83, %92] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %98:5 = fork [5] %97 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i64>
    %99 = trunci %98#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i1>
    %100 = select %80#1[%86, %96] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %101:3 = fork [3] %100 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i64>
    %102 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_10"} : <>
    %103 = constant %102 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_10", value = 1 : i64} : <>, <i64>
    %104 = shrui %69#2, %103 {handshake.bb = 1 : ui32, handshake.name = "shrui9"} : <i64>
    %105:3 = fork [3] %104 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i64>
    %106 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_3"} : <>
    %107 = constant %106 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_3", value = 0 : i64} : <>, <i64>
    %108 = cmpi eq, %105#2, %107 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %109 = select %73#3[%58#1, %98#4] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %110 = select %73#2[%63#0, %101#2] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i64>
    %111 = select %73#1[%69#1, %105#1] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i64>
    %112 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_2"} : <>
    %113 = constant %112 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_2", value = 0 : i64} : <>, <i64>
    %114 = cmpi ne, %69#0, %113 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i64>
    %115 = andi %114, %108 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %116 = ori %73#0, %115 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %117:5 = fork [5] %116 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i1>
    %118 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %119 = constant %118 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = true} : <>, <i1>
    %120 = andi %99, %119 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %121 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %122 = constant %121 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = false} : <>, <i1>
    %123 = cmpi eq, %120, %122 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %124:2 = fork [2] %123 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i1>
    %125 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_9"} : <>
    %126 = constant %125 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_9", value = 1 : i64} : <>, <i64>
    %127 = shrui %98#3, %126 {handshake.bb = 1 : ui32, handshake.name = "shrui10"} : <i64>
    %128 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %129 = constant %128 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 1 : i64} : <>, <i64>
    %130 = shrui %101#1, %129 {handshake.bb = 1 : ui32, handshake.name = "shrui11"} : <i64>
    %131 = xori %98#2, %27#4 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i64>
    %132 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %133 = constant %132 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 1 : i64} : <>, <i64>
    %134 = shrui %131, %133 {handshake.bb = 1 : ui32, handshake.name = "shrui12"} : <i64>
    %135 = andi %98#1, %27#3 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i64>
    %136 = addi %134, %135 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i64>
    %137 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %138 = constant %137 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 1 : i64} : <>, <i64>
    %139 = shrui %101#0, %138 {handshake.bb = 1 : ui32, handshake.name = "shrui13"} : <i64>
    %140 = addi %139, %23#2 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %141 = select %124#0[%127, %136] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i64>
    %142:5 = fork [5] %141 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i64>
    %143 = trunci %142#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i64> to <i1>
    %144 = constant %29 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = true} : <>, <i1>
    %145 = select %124#1[%130, %140] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i64>
    %146:3 = fork [3] %145 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i64>
    %147 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %148 = constant %147 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 1 : i64} : <>, <i64>
    %149 = shrui %105#0, %148 {handshake.bb = 1 : ui32, handshake.name = "shrui14"} : <i64>
    %150:3 = fork [3] %149 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i64>
    %151 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_1"} : <>
    %152 = constant %151 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_1", value = 0 : i64} : <>, <i64>
    %153 = cmpi eq, %150#2, %152 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i64>
    %154 = select %117#4[%109, %142#4] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i64>
    %155 = select %117#3[%110, %146#2] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i64>
    %156 = select %117#2[%111, %150#1] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i64>
    %157 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %158 = constant %157 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %159 = xori %117#1, %158 {handshake.bb = 1 : ui32, handshake.name = "xori7"} : <i1>
    %160 = andi %159, %153 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %161 = ori %117#0, %160 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %162:5 = fork [5] %161 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i1>
    %163 = andi %143, %144 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %164 = constant %30 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = false} : <>, <i1>
    %165 = cmpi eq, %163, %164 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %166:2 = fork [2] %165 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i1>
    %167 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %168 = constant %167 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 1 : i64} : <>, <i64>
    %169 = shrui %142#3, %168 {handshake.bb = 1 : ui32, handshake.name = "shrui15"} : <i64>
    %170 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %171 = constant %170 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 1 : i64} : <>, <i64>
    %172 = shrui %146#1, %171 {handshake.bb = 1 : ui32, handshake.name = "shrui16"} : <i64>
    %173 = xori %142#2, %27#2 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i64>
    %174 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %175 = constant %174 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 1 : i64} : <>, <i64>
    %176 = shrui %173, %175 {handshake.bb = 1 : ui32, handshake.name = "shrui17"} : <i64>
    %177 = andi %142#1, %27#1 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i64>
    %178 = addi %176, %177 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i64>
    %179 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %180 = constant %179 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 1 : i64} : <>, <i64>
    %181 = shrui %146#0, %180 {handshake.bb = 1 : ui32, handshake.name = "shrui18"} : <i64>
    %182 = addi %181, %23#1 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i64>
    %183 = select %166#0[%169, %178] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i64>
    %184 = select %166#1[%172, %182] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i64>
    %185 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %186 = constant %185 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 1 : i64} : <>, <i64>
    %187 = shrui %150#0, %186 {handshake.bb = 1 : ui32, handshake.name = "shrui19"} : <i64>
    %188:2 = fork [2] %187 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i64>
    %189 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %190 = constant %189 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = 0 : i64} : <>, <i64>
    %191 = cmpi eq, %188#1, %190 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i64>
    %192 = select %162#4[%154, %183] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i64>
    %193 = select %162#3[%155, %184] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i64>
    %194 = select %162#2[%156, %188#0] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i64>
    %195 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %196 = constant %195 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %197 = xori %162#1, %196 {handshake.bb = 1 : ui32, handshake.name = "xori8"} : <i1>
    %198 = andi %197, %191 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %199 = ori %162#0, %198 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %200:6 = fork [6] %199 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %200#5, %192 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    %trueResult_10, %falseResult_11 = cond_br %200#4, %193 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i64>
    %201 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %202 = buffer %201, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <>
    %trueResult_12, %falseResult_13 = cond_br %200#3, %202 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %trueResult_14, %falseResult_15 = cond_br %200#2, %194 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i64>
    sink %trueResult_14 {handshake.name = "sink2"} : <i64>
    %trueResult_16, %falseResult_17 = cond_br %200#1, %23#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i64>
    sink %trueResult_16 {handshake.name = "sink3"} : <i64>
    %trueResult_18, %falseResult_19 = cond_br %200#0, %27#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i64>
    sink %trueResult_18 {handshake.name = "sink4"} : <i64>
    %203 = mux %207#0 [%7, %trueResult_8] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %204:2 = fork [2] %203 {handshake.bb = 2 : ui32, handshake.name = "fork32"} : <i64>
    %205 = mux %207#1 [%10, %trueResult_10] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i64>, <i64>] to <i64>
    %206:2 = fork [2] %205 {handshake.bb = 2 : ui32, handshake.name = "fork33"} : <i64>
    %result_20, %index_21 = control_merge [%trueResult_2, %trueResult_12]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %207:2 = fork [2] %index_21 {handshake.bb = 2 : ui32, handshake.name = "fork34"} : <i1>
    sink %result_20 {handshake.name = "sink5"} : <>
    %208 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %209 = constant %208 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = 32 : i64} : <>, <i64>
    %210 = xori %204#1, %206#1 {handshake.bb = 2 : ui32, handshake.name = "xori4"} : <i64>
    %211 = shrui %210, %209 {handshake.bb = 2 : ui32, handshake.name = "shrui20"} : <i64>
    %212 = xori %206#0, %211 {handshake.bb = 2 : ui32, handshake.name = "xori5"} : <i64>
    %213 = xori %212, %204#0 {handshake.bb = 2 : ui32, handshake.name = "xori6"} : <i64>
    %214 = trunci %213 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %214, %0#2 : <i32>, <>
  }
}

