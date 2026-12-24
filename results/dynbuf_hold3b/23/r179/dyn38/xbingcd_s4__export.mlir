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
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i64>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i64>
    %18:4 = fork [4] %17 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i64>
    %19 = trunci %18#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i1>
    %20 = mux %28#3 [%11#0, %falseResult_17] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i64>, <i64>] to <i64>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i64>
    %22 = buffer %21, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i64>
    %23:5 = fork [5] %22 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i64>
    %24 = mux %28#4 [%falseResult_7, %falseResult_19] {handshake.bb = 1 : ui32, handshake.name = "mux4"} : <i1>, [<i64>, <i64>] to <i64>
    %25 = buffer %24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i64>
    %26 = buffer %25, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i64>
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
    %43 = buffer %14#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %45 = shrui %44, %42 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i64>
    %46 = xori %18#2, %27#8 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i64>
    %47 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_17"} : <>
    %48 = constant %47 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_17", value = 1 : i64} : <>, <i64>
    %49 = shrui %46, %48 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i64>
    %50 = andi %18#1, %27#7 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i64>
    %51 = addi %49, %50 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i64>
    %52 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_16"} : <>
    %53 = constant %52 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_16", value = 1 : i64} : <>, <i64>
    %54 = shrui %14#0, %53 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i64>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i64>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i64>
    %57 = addi %56, %23#4 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i64>
    %58 = select %37#0[%40, %51] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %59:5 = fork [5] %58 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %60 = trunci %59#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i64> to <i1>
    %61 = select %37#1[%45, %57] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %62:3 = fork [3] %61 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %63 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_15"} : <>
    %64 = constant %63 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_15", value = 1 : i64} : <>, <i64>
    %65 = buffer %12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i64>
    %66 = buffer %65, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %67 = shrui %66, %64 {handshake.bb = 1 : ui32, handshake.name = "shrui4"} : <i64>
    %68:4 = fork [4] %67 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %69 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_4"} : <>
    %70 = constant %69 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_4", value = 0 : i64} : <>, <i64>
    %71 = cmpi eq, %68#3, %70 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %72:4 = fork [4] %71 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %73 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %74 = constant %73 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = true} : <>, <i1>
    %75 = andi %60, %74 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %76 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %77 = constant %76 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = false} : <>, <i1>
    %78 = cmpi eq, %75, %77 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %79:2 = fork [2] %78 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %80 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_14"} : <>
    %81 = constant %80 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_14", value = 1 : i64} : <>, <i64>
    %82 = shrui %59#4, %81 {handshake.bb = 1 : ui32, handshake.name = "shrui5"} : <i64>
    %83 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_13"} : <>
    %84 = constant %83 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_13", value = 1 : i64} : <>, <i64>
    %85 = shrui %62#2, %84 {handshake.bb = 1 : ui32, handshake.name = "shrui6"} : <i64>
    %86 = xori %59#3, %27#6 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i64>
    %87 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_12"} : <>
    %88 = constant %87 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_12", value = 1 : i64} : <>, <i64>
    %89 = shrui %86, %88 {handshake.bb = 1 : ui32, handshake.name = "shrui7"} : <i64>
    %90 = andi %59#2, %27#5 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i64>
    %91 = addi %89, %90 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i64>
    %92 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_11"} : <>
    %93 = constant %92 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_11", value = 1 : i64} : <>, <i64>
    %94 = shrui %62#1, %93 {handshake.bb = 1 : ui32, handshake.name = "shrui8"} : <i64>
    %95 = addi %94, %23#3 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %96 = select %79#0[%82, %91] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %97:5 = fork [5] %96 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i64>
    %98 = trunci %97#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i1>
    %99 = select %79#1[%85, %95] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %100:3 = fork [3] %99 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i64>
    %101 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_10"} : <>
    %102 = constant %101 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_10", value = 1 : i64} : <>, <i64>
    %103 = shrui %68#2, %102 {handshake.bb = 1 : ui32, handshake.name = "shrui9"} : <i64>
    %104:3 = fork [3] %103 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i64>
    %105 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_3"} : <>
    %106 = constant %105 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_3", value = 0 : i64} : <>, <i64>
    %107 = cmpi eq, %104#2, %106 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %108 = select %72#3[%59#1, %97#4] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %109 = select %72#2[%62#0, %100#2] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i64>
    %110 = select %72#1[%68#1, %104#1] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i64>
    %111 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_2"} : <>
    %112 = constant %111 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_2", value = 0 : i64} : <>, <i64>
    %113 = cmpi ne, %68#0, %112 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i64>
    %114 = andi %113, %107 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %115 = ori %72#0, %114 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %116:5 = fork [5] %115 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i1>
    %117 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %118 = constant %117 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = true} : <>, <i1>
    %119 = andi %98, %118 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %120 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %121 = constant %120 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = false} : <>, <i1>
    %122 = cmpi eq, %119, %121 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %123:2 = fork [2] %122 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i1>
    %124 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_9"} : <>
    %125 = constant %124 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_9", value = 1 : i64} : <>, <i64>
    %126 = shrui %97#3, %125 {handshake.bb = 1 : ui32, handshake.name = "shrui10"} : <i64>
    %127 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %128 = constant %127 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 1 : i64} : <>, <i64>
    %129 = shrui %100#1, %128 {handshake.bb = 1 : ui32, handshake.name = "shrui11"} : <i64>
    %130 = xori %97#2, %27#4 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i64>
    %131 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %132 = constant %131 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 1 : i64} : <>, <i64>
    %133 = shrui %130, %132 {handshake.bb = 1 : ui32, handshake.name = "shrui12"} : <i64>
    %134 = andi %97#1, %27#3 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i64>
    %135 = addi %133, %134 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i64>
    %136 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %137 = constant %136 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 1 : i64} : <>, <i64>
    %138 = shrui %100#0, %137 {handshake.bb = 1 : ui32, handshake.name = "shrui13"} : <i64>
    %139 = addi %138, %23#2 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %140 = select %123#0[%126, %135] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i64>
    %141:5 = fork [5] %140 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i64>
    %142 = trunci %141#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i64> to <i1>
    %143 = constant %29 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = true} : <>, <i1>
    %144 = select %123#1[%129, %139] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i64>
    %145:3 = fork [3] %144 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i64>
    %146 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %147 = constant %146 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 1 : i64} : <>, <i64>
    %148 = shrui %104#0, %147 {handshake.bb = 1 : ui32, handshake.name = "shrui14"} : <i64>
    %149:3 = fork [3] %148 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i64>
    %150 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_1"} : <>
    %151 = constant %150 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_1", value = 0 : i64} : <>, <i64>
    %152 = cmpi eq, %149#2, %151 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i64>
    %153 = select %116#4[%108, %141#4] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i64>
    %154 = select %116#3[%109, %145#2] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i64>
    %155 = select %116#2[%110, %149#1] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i64>
    %156 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %157 = constant %156 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %158 = xori %116#1, %157 {handshake.bb = 1 : ui32, handshake.name = "xori7"} : <i1>
    %159 = andi %158, %152 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %160 = ori %116#0, %159 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %161:5 = fork [5] %160 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i1>
    %162 = andi %142, %143 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %163 = constant %30 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = false} : <>, <i1>
    %164 = cmpi eq, %162, %163 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %165:2 = fork [2] %164 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i1>
    %166 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %167 = constant %166 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 1 : i64} : <>, <i64>
    %168 = shrui %141#3, %167 {handshake.bb = 1 : ui32, handshake.name = "shrui15"} : <i64>
    %169 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %170 = constant %169 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 1 : i64} : <>, <i64>
    %171 = shrui %145#1, %170 {handshake.bb = 1 : ui32, handshake.name = "shrui16"} : <i64>
    %172 = xori %141#2, %27#2 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i64>
    %173 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %174 = constant %173 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 1 : i64} : <>, <i64>
    %175 = shrui %172, %174 {handshake.bb = 1 : ui32, handshake.name = "shrui17"} : <i64>
    %176 = andi %141#1, %27#1 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i64>
    %177 = addi %175, %176 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i64>
    %178 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %179 = constant %178 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 1 : i64} : <>, <i64>
    %180 = shrui %145#0, %179 {handshake.bb = 1 : ui32, handshake.name = "shrui18"} : <i64>
    %181 = addi %180, %23#1 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i64>
    %182 = select %165#0[%168, %177] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i64>
    %183 = select %165#1[%171, %181] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i64>
    %184 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %185 = constant %184 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 1 : i64} : <>, <i64>
    %186 = shrui %149#0, %185 {handshake.bb = 1 : ui32, handshake.name = "shrui19"} : <i64>
    %187:2 = fork [2] %186 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i64>
    %188 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %189 = constant %188 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = 0 : i64} : <>, <i64>
    %190 = cmpi eq, %187#1, %189 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i64>
    %191 = select %161#4[%153, %182] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i64>
    %192 = select %161#3[%154, %183] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i64>
    %193 = select %161#2[%155, %187#0] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i64>
    %194 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %195 = constant %194 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %196 = xori %161#1, %195 {handshake.bb = 1 : ui32, handshake.name = "xori8"} : <i1>
    %197 = andi %196, %190 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %198 = ori %161#0, %197 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %199:6 = fork [6] %198 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %199#5, %191 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    %trueResult_10, %falseResult_11 = cond_br %199#4, %192 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i64>
    %200 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <>
    %201 = buffer %200, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <>
    %trueResult_12, %falseResult_13 = cond_br %199#3, %201 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %trueResult_14, %falseResult_15 = cond_br %199#2, %193 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i64>
    sink %trueResult_14 {handshake.name = "sink2"} : <i64>
    %trueResult_16, %falseResult_17 = cond_br %199#1, %23#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i64>
    sink %trueResult_16 {handshake.name = "sink3"} : <i64>
    %trueResult_18, %falseResult_19 = cond_br %199#0, %27#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i64>
    sink %trueResult_18 {handshake.name = "sink4"} : <i64>
    %202 = mux %206#0 [%7, %trueResult_8] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %203:2 = fork [2] %202 {handshake.bb = 2 : ui32, handshake.name = "fork32"} : <i64>
    %204 = mux %206#1 [%10, %trueResult_10] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i64>, <i64>] to <i64>
    %205:2 = fork [2] %204 {handshake.bb = 2 : ui32, handshake.name = "fork33"} : <i64>
    %result_20, %index_21 = control_merge [%trueResult_2, %trueResult_12]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %206:2 = fork [2] %index_21 {handshake.bb = 2 : ui32, handshake.name = "fork34"} : <i1>
    sink %result_20 {handshake.name = "sink5"} : <>
    %207 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %208 = constant %207 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = 32 : i64} : <>, <i64>
    %209 = xori %203#1, %205#1 {handshake.bb = 2 : ui32, handshake.name = "xori4"} : <i64>
    %210 = shrui %209, %208 {handshake.bb = 2 : ui32, handshake.name = "shrui20"} : <i64>
    %211 = xori %205#0, %210 {handshake.bb = 2 : ui32, handshake.name = "xori5"} : <i64>
    %212 = xori %211, %203#0 {handshake.bb = 2 : ui32, handshake.name = "xori6"} : <i64>
    %213 = trunci %212 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %213, %0#2 : <i32>, <>
  }
}

