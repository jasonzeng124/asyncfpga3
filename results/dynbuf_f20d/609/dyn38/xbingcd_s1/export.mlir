module {
  handshake.func @xbingcd(%arg0: !handshake.channel<i64>, %arg1: !handshake.channel<i64>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "b", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %12 = buffer %falseResult_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i64>
    %13 = mux %32#0 [%11#1, %12] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %14 = buffer %falseResult_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i64>
    %15 = mux %32#1 [%9, %14] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %17:2 = fork [2] %16 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i64>
    %18 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i64>
    %19 = mux %32#2 [%6, %18] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
    %21:4 = fork [4] %20 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i64>
    %22 = trunci %21#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i1>
    %23 = buffer %falseResult_17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i64>
    %24 = mux %32#3 [%11#0, %23] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i64>, <i64>] to <i64>
    %25 = buffer %24, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %26:5 = fork [5] %25 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i64>
    %27 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i64>
    %28 = mux %32#4 [%falseResult_7, %27] {handshake.bb = 1 : ui32, handshake.name = "mux4"} : <i1>, [<i64>, <i64>] to <i64>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i64>
    %30:9 = fork [9] %29 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i64>
    %31 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <>
    %result, %index = control_merge [%falseResult_3, %31]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %32:5 = fork [5] %index {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i1>
    %33 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %34 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %35 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %36 = constant %35 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %37 = andi %22, %36 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %38 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %39 = constant %38 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = false} : <>, <i1>
    %40 = cmpi eq, %37, %39 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %41:2 = fork [2] %40 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %42 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_19"} : <>
    %43 = constant %42 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_19", value = 1 : i64} : <>, <i64>
    %44 = shrui %21#3, %43 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i64>
    %45 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_18"} : <>
    %46 = constant %45 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_18", value = 1 : i64} : <>, <i64>
    %47 = shrui %17#1, %46 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i64>
    %48 = xori %21#2, %30#8 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i64>
    %49 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_17"} : <>
    %50 = constant %49 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_17", value = 1 : i64} : <>, <i64>
    %51 = shrui %48, %50 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i64>
    %52 = andi %21#1, %30#7 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i64>
    %53 = addi %51, %52 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i64>
    %54 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_16"} : <>
    %55 = constant %54 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_16", value = 1 : i64} : <>, <i64>
    %56 = shrui %17#0, %55 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i64>
    %57 = addi %56, %26#4 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i64>
    %58 = select %41#0[%44, %53] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %59:5 = fork [5] %58 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %60 = trunci %59#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i64> to <i1>
    %61 = select %41#1[%47, %57] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %62:3 = fork [3] %61 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %63 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_15"} : <>
    %64 = constant %63 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_15", value = 1 : i64} : <>, <i64>
    %65 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i64>
    %66 = shrui %65, %64 {handshake.bb = 1 : ui32, handshake.name = "shrui4"} : <i64>
    %67:4 = fork [4] %66 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %68 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_4"} : <>
    %69 = constant %68 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_4", value = 0 : i64} : <>, <i64>
    %70 = cmpi eq, %67#3, %69 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %71:4 = fork [4] %70 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %72 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %73 = constant %72 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = true} : <>, <i1>
    %74 = andi %60, %73 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %75 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %76 = constant %75 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = false} : <>, <i1>
    %77 = cmpi eq, %74, %76 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %78:2 = fork [2] %77 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %79 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_14"} : <>
    %80 = constant %79 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_14", value = 1 : i64} : <>, <i64>
    %81 = shrui %59#4, %80 {handshake.bb = 1 : ui32, handshake.name = "shrui5"} : <i64>
    %82 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_13"} : <>
    %83 = constant %82 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_13", value = 1 : i64} : <>, <i64>
    %84 = shrui %62#2, %83 {handshake.bb = 1 : ui32, handshake.name = "shrui6"} : <i64>
    %85 = xori %59#3, %30#6 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i64>
    %86 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_12"} : <>
    %87 = constant %86 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_12", value = 1 : i64} : <>, <i64>
    %88 = shrui %85, %87 {handshake.bb = 1 : ui32, handshake.name = "shrui7"} : <i64>
    %89 = andi %59#2, %30#5 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i64>
    %90 = addi %88, %89 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i64>
    %91 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_11"} : <>
    %92 = constant %91 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_11", value = 1 : i64} : <>, <i64>
    %93 = shrui %62#1, %92 {handshake.bb = 1 : ui32, handshake.name = "shrui8"} : <i64>
    %94 = addi %93, %26#3 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %95 = select %78#0[%81, %90] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %96:5 = fork [5] %95 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i64>
    %97 = trunci %96#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i1>
    %98 = select %78#1[%84, %94] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %99:3 = fork [3] %98 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i64>
    %100 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_10"} : <>
    %101 = constant %100 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_10", value = 1 : i64} : <>, <i64>
    %102 = shrui %67#2, %101 {handshake.bb = 1 : ui32, handshake.name = "shrui9"} : <i64>
    %103:3 = fork [3] %102 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i64>
    %104 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_3"} : <>
    %105 = constant %104 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_3", value = 0 : i64} : <>, <i64>
    %106 = cmpi eq, %103#2, %105 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %107 = select %71#3[%59#1, %96#4] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %108 = select %71#2[%62#0, %99#2] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i64>
    %109 = select %71#1[%67#1, %103#1] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i64>
    %110 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_2"} : <>
    %111 = constant %110 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_2", value = 0 : i64} : <>, <i64>
    %112 = cmpi ne, %67#0, %111 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i64>
    %113 = andi %112, %106 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %114 = ori %71#0, %113 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %115:5 = fork [5] %114 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i1>
    %116 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %117 = constant %116 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = true} : <>, <i1>
    %118 = andi %97, %117 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %119 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %120 = constant %119 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = false} : <>, <i1>
    %121 = cmpi eq, %118, %120 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %122:2 = fork [2] %121 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i1>
    %123 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_9"} : <>
    %124 = constant %123 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_9", value = 1 : i64} : <>, <i64>
    %125 = shrui %96#3, %124 {handshake.bb = 1 : ui32, handshake.name = "shrui10"} : <i64>
    %126 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %127 = constant %126 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 1 : i64} : <>, <i64>
    %128 = shrui %99#1, %127 {handshake.bb = 1 : ui32, handshake.name = "shrui11"} : <i64>
    %129 = xori %96#2, %30#4 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i64>
    %130 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %131 = constant %130 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 1 : i64} : <>, <i64>
    %132 = shrui %129, %131 {handshake.bb = 1 : ui32, handshake.name = "shrui12"} : <i64>
    %133 = andi %96#1, %30#3 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i64>
    %134 = addi %132, %133 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i64>
    %135 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %136 = constant %135 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 1 : i64} : <>, <i64>
    %137 = shrui %99#0, %136 {handshake.bb = 1 : ui32, handshake.name = "shrui13"} : <i64>
    %138 = addi %137, %26#2 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %139 = select %122#0[%125, %134] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i64>
    %140:5 = fork [5] %139 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i64>
    %141 = trunci %140#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i64> to <i1>
    %142 = constant %33 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = true} : <>, <i1>
    %143 = select %122#1[%128, %138] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i64>
    %144:3 = fork [3] %143 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i64>
    %145 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %146 = constant %145 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 1 : i64} : <>, <i64>
    %147 = shrui %103#0, %146 {handshake.bb = 1 : ui32, handshake.name = "shrui14"} : <i64>
    %148:3 = fork [3] %147 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i64>
    %149 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_1"} : <>
    %150 = constant %149 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_1", value = 0 : i64} : <>, <i64>
    %151 = cmpi eq, %148#2, %150 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i64>
    %152 = select %115#4[%107, %140#4] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i64>
    %153 = select %115#3[%108, %144#2] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i64>
    %154 = select %115#2[%109, %148#1] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i64>
    %155 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %156 = constant %155 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %157 = xori %115#1, %156 {handshake.bb = 1 : ui32, handshake.name = "xori7"} : <i1>
    %158 = andi %157, %151 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %159 = ori %115#0, %158 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %160:5 = fork [5] %159 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i1>
    %161 = andi %141, %142 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %162 = constant %34 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = false} : <>, <i1>
    %163 = cmpi eq, %161, %162 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %164:2 = fork [2] %163 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i1>
    %165 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %166 = constant %165 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 1 : i64} : <>, <i64>
    %167 = shrui %140#3, %166 {handshake.bb = 1 : ui32, handshake.name = "shrui15"} : <i64>
    %168 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %169 = constant %168 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 1 : i64} : <>, <i64>
    %170 = shrui %144#1, %169 {handshake.bb = 1 : ui32, handshake.name = "shrui16"} : <i64>
    %171 = xori %140#2, %30#2 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i64>
    %172 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %173 = constant %172 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 1 : i64} : <>, <i64>
    %174 = shrui %171, %173 {handshake.bb = 1 : ui32, handshake.name = "shrui17"} : <i64>
    %175 = andi %140#1, %30#1 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i64>
    %176 = addi %174, %175 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i64>
    %177 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %178 = constant %177 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 1 : i64} : <>, <i64>
    %179 = shrui %144#0, %178 {handshake.bb = 1 : ui32, handshake.name = "shrui18"} : <i64>
    %180 = addi %179, %26#1 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i64>
    %181 = select %164#0[%167, %176] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i64>
    %182 = select %164#1[%170, %180] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i64>
    %183 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %184 = constant %183 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 1 : i64} : <>, <i64>
    %185 = shrui %148#0, %184 {handshake.bb = 1 : ui32, handshake.name = "shrui19"} : <i64>
    %186:2 = fork [2] %185 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i64>
    %187 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %188 = constant %187 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = 0 : i64} : <>, <i64>
    %189 = cmpi eq, %186#1, %188 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i64>
    %190 = select %160#4[%152, %181] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i64>
    %191 = select %160#3[%153, %182] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i64>
    %192 = select %160#2[%154, %186#0] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i64>
    %193 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %194 = constant %193 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %195 = xori %160#1, %194 {handshake.bb = 1 : ui32, handshake.name = "xori8"} : <i1>
    %196 = andi %195, %189 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %197 = ori %160#0, %196 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %198:6 = fork [6] %197 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %198#5, %190 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    %trueResult_10, %falseResult_11 = cond_br %198#4, %191 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i64>
    %trueResult_12, %falseResult_13 = cond_br %198#3, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %trueResult_14, %falseResult_15 = cond_br %198#2, %192 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i64>
    sink %trueResult_14 {handshake.name = "sink2"} : <i64>
    %trueResult_16, %falseResult_17 = cond_br %198#1, %26#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i64>
    sink %trueResult_16 {handshake.name = "sink3"} : <i64>
    %trueResult_18, %falseResult_19 = cond_br %198#0, %30#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i64>
    sink %trueResult_18 {handshake.name = "sink4"} : <i64>
    %199 = mux %203#0 [%7, %trueResult_8] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %200:2 = fork [2] %199 {handshake.bb = 2 : ui32, handshake.name = "fork32"} : <i64>
    %201 = mux %203#1 [%10, %trueResult_10] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i64>, <i64>] to <i64>
    %202:2 = fork [2] %201 {handshake.bb = 2 : ui32, handshake.name = "fork33"} : <i64>
    %result_20, %index_21 = control_merge [%trueResult_2, %trueResult_12]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %203:2 = fork [2] %index_21 {handshake.bb = 2 : ui32, handshake.name = "fork34"} : <i1>
    sink %result_20 {handshake.name = "sink5"} : <>
    %204 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %205 = constant %204 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = 32 : i64} : <>, <i64>
    %206 = xori %200#1, %202#1 {handshake.bb = 2 : ui32, handshake.name = "xori4"} : <i64>
    %207 = shrui %206, %205 {handshake.bb = 2 : ui32, handshake.name = "shrui20"} : <i64>
    %208 = xori %202#0, %207 {handshake.bb = 2 : ui32, handshake.name = "xori5"} : <i64>
    %209 = xori %208, %200#0 {handshake.bb = 2 : ui32, handshake.name = "xori6"} : <i64>
    %210 = trunci %209 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %210, %0#2 : <i32>, <>
  }
}

