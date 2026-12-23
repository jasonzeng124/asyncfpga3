module {
  handshake.func @xbingcd(%arg0: !handshake.channel<i64>, %arg1: !handshake.channel<i64>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "b", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 5.000000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %13 = mux %27#0 [%12#1, %falseResult_15] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %14 = mux %27#1 [%10, %falseResult_11] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
    %16:2 = fork [2] %15 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i64>
    %17 = mux %27#2 [%7, %falseResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %19:4 = fork [4] %18 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i64>
    %20 = trunci %19#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i1>
    %21 = mux %27#3 [%12#0, %falseResult_17] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i64>, <i64>] to <i64>
    %22 = buffer %21, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i64>
    %23:5 = fork [5] %22 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i64>
    %24 = mux %27#4 [%falseResult_7, %falseResult_19] {handshake.bb = 1 : ui32, handshake.name = "mux4"} : <i1>, [<i64>, <i64>] to <i64>
    %25 = buffer %24, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i64>
    %26:9 = fork [9] %25 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i64>
    %result, %index = control_merge [%falseResult_3, %falseResult_13]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %27:5 = fork [5] %index {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i1>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %29 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %30 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %31 = constant %30 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %32 = andi %20, %31 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %33 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %34 = constant %33 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = false} : <>, <i1>
    %35 = cmpi eq, %32, %34 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %36:2 = fork [2] %35 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %37 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_19"} : <>
    %38 = constant %37 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_19", value = 1 : i64} : <>, <i64>
    %39 = shrui %19#3, %38 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i64>
    %40 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_18"} : <>
    %41 = constant %40 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_18", value = 1 : i64} : <>, <i64>
    %42 = shrui %16#1, %41 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i64>
    %43 = xori %19#2, %26#8 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i64>
    %44 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_17"} : <>
    %45 = constant %44 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_17", value = 1 : i64} : <>, <i64>
    %46 = shrui %43, %45 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i64>
    %47 = andi %19#1, %26#7 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i64>
    %48 = addi %46, %47 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i64>
    %49 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_16"} : <>
    %50 = constant %49 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_16", value = 1 : i64} : <>, <i64>
    %51 = shrui %16#0, %50 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i64>
    %52 = addi %51, %23#4 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i64>
    %53 = select %36#0[%39, %48] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %54:5 = fork [5] %53 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %55 = trunci %54#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i64> to <i1>
    %56 = select %36#1[%42, %52] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %57:3 = fork [3] %56 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %58 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_15"} : <>
    %59 = constant %58 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_15", value = 1 : i64} : <>, <i64>
    %60 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %61 = shrui %60, %59 {handshake.bb = 1 : ui32, handshake.name = "shrui4"} : <i64>
    %62:4 = fork [4] %61 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %63 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_4"} : <>
    %64 = constant %63 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_4", value = 0 : i64} : <>, <i64>
    %65 = cmpi eq, %62#3, %64 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %66:4 = fork [4] %65 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %67 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %68 = constant %67 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = true} : <>, <i1>
    %69 = andi %55, %68 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %70 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %71 = constant %70 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = false} : <>, <i1>
    %72 = cmpi eq, %69, %71 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %73:2 = fork [2] %72 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %74 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_14"} : <>
    %75 = constant %74 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_14", value = 1 : i64} : <>, <i64>
    %76 = shrui %54#4, %75 {handshake.bb = 1 : ui32, handshake.name = "shrui5"} : <i64>
    %77 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_13"} : <>
    %78 = constant %77 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_13", value = 1 : i64} : <>, <i64>
    %79 = shrui %57#2, %78 {handshake.bb = 1 : ui32, handshake.name = "shrui6"} : <i64>
    %80 = xori %54#3, %26#6 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i64>
    %81 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_12"} : <>
    %82 = constant %81 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_12", value = 1 : i64} : <>, <i64>
    %83 = shrui %80, %82 {handshake.bb = 1 : ui32, handshake.name = "shrui7"} : <i64>
    %84 = andi %54#2, %26#5 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i64>
    %85 = addi %83, %84 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i64>
    %86 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_11"} : <>
    %87 = constant %86 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_11", value = 1 : i64} : <>, <i64>
    %88 = shrui %57#1, %87 {handshake.bb = 1 : ui32, handshake.name = "shrui8"} : <i64>
    %89 = addi %88, %23#3 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %90 = select %73#0[%76, %85] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %91:5 = fork [5] %90 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i64>
    %92 = trunci %91#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i1>
    %93 = select %73#1[%79, %89] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %94:3 = fork [3] %93 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i64>
    %95 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_10"} : <>
    %96 = constant %95 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_10", value = 1 : i64} : <>, <i64>
    %97 = shrui %62#2, %96 {handshake.bb = 1 : ui32, handshake.name = "shrui9"} : <i64>
    %98:3 = fork [3] %97 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i64>
    %99 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_3"} : <>
    %100 = constant %99 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_3", value = 0 : i64} : <>, <i64>
    %101 = cmpi eq, %98#2, %100 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %102 = select %66#3[%54#1, %91#4] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %103 = select %66#2[%57#0, %94#2] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i64>
    %104 = select %66#1[%62#1, %98#1] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i64>
    %105 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_2"} : <>
    %106 = constant %105 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_2", value = 0 : i64} : <>, <i64>
    %107 = cmpi ne, %62#0, %106 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i64>
    %108 = andi %107, %101 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %109 = ori %66#0, %108 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %110 = buffer %109, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %111:5 = fork [5] %110 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i1>
    %112 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %113 = constant %112 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = true} : <>, <i1>
    %114 = andi %92, %113 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %115 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %116 = constant %115 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = false} : <>, <i1>
    %117 = cmpi eq, %114, %116 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %118:2 = fork [2] %117 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i1>
    %119 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_9"} : <>
    %120 = constant %119 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_9", value = 1 : i64} : <>, <i64>
    %121 = shrui %91#3, %120 {handshake.bb = 1 : ui32, handshake.name = "shrui10"} : <i64>
    %122 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %123 = constant %122 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 1 : i64} : <>, <i64>
    %124 = shrui %94#1, %123 {handshake.bb = 1 : ui32, handshake.name = "shrui11"} : <i64>
    %125 = xori %91#2, %26#4 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i64>
    %126 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %127 = constant %126 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 1 : i64} : <>, <i64>
    %128 = shrui %125, %127 {handshake.bb = 1 : ui32, handshake.name = "shrui12"} : <i64>
    %129 = andi %91#1, %26#3 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i64>
    %130 = addi %128, %129 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i64>
    %131 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %132 = constant %131 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 1 : i64} : <>, <i64>
    %133 = shrui %94#0, %132 {handshake.bb = 1 : ui32, handshake.name = "shrui13"} : <i64>
    %134 = addi %133, %23#2 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %135 = select %118#0[%121, %130] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i64>
    %136 = buffer %135, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i64>
    %137:5 = fork [5] %136 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i64>
    %138 = trunci %137#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i64> to <i1>
    %139 = constant %28 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = true} : <>, <i1>
    %140 = select %118#1[%124, %134] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i64>
    %141 = buffer %140, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i64>
    %142:3 = fork [3] %141 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i64>
    %143 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %144 = constant %143 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 1 : i64} : <>, <i64>
    %145 = shrui %98#0, %144 {handshake.bb = 1 : ui32, handshake.name = "shrui14"} : <i64>
    %146 = buffer %145, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i64>
    %147:3 = fork [3] %146 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i64>
    %148 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_1"} : <>
    %149 = constant %148 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_1", value = 0 : i64} : <>, <i64>
    %150 = cmpi eq, %147#2, %149 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i64>
    %151 = select %111#4[%102, %137#4] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i64>
    %152 = select %111#3[%103, %142#2] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i64>
    %153 = select %111#2[%104, %147#1] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i64>
    %154 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %155 = constant %154 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %156 = xori %111#1, %155 {handshake.bb = 1 : ui32, handshake.name = "xori7"} : <i1>
    %157 = andi %156, %150 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %158 = ori %111#0, %157 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %159:5 = fork [5] %158 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i1>
    %160 = andi %138, %139 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %161 = constant %29 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = false} : <>, <i1>
    %162 = cmpi eq, %160, %161 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %163:2 = fork [2] %162 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i1>
    %164 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %165 = constant %164 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 1 : i64} : <>, <i64>
    %166 = shrui %137#3, %165 {handshake.bb = 1 : ui32, handshake.name = "shrui15"} : <i64>
    %167 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %168 = constant %167 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 1 : i64} : <>, <i64>
    %169 = shrui %142#1, %168 {handshake.bb = 1 : ui32, handshake.name = "shrui16"} : <i64>
    %170 = buffer %26#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i64>
    %171 = xori %137#2, %170 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i64>
    %172 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %173 = constant %172 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 1 : i64} : <>, <i64>
    %174 = shrui %171, %173 {handshake.bb = 1 : ui32, handshake.name = "shrui17"} : <i64>
    %175 = buffer %26#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i64>
    %176 = andi %137#1, %175 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i64>
    %177 = addi %174, %176 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i64>
    %178 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %179 = constant %178 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 1 : i64} : <>, <i64>
    %180 = shrui %142#0, %179 {handshake.bb = 1 : ui32, handshake.name = "shrui18"} : <i64>
    %181 = buffer %23#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i64>
    %182 = addi %180, %181 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i64>
    %183 = select %163#0[%166, %177] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i64>
    %184 = select %163#1[%169, %182] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i64>
    %185 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %186 = constant %185 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 1 : i64} : <>, <i64>
    %187 = shrui %147#0, %186 {handshake.bb = 1 : ui32, handshake.name = "shrui19"} : <i64>
    %188:2 = fork [2] %187 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i64>
    %189 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %190 = constant %189 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = 0 : i64} : <>, <i64>
    %191 = cmpi eq, %188#1, %190 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i64>
    %192 = select %159#4[%151, %183] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i64>
    %193 = select %159#3[%152, %184] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i64>
    %194 = select %159#2[%153, %188#0] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i64>
    %195 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %196 = constant %195 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %197 = xori %159#1, %196 {handshake.bb = 1 : ui32, handshake.name = "xori8"} : <i1>
    %198 = andi %197, %191 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %199 = ori %159#0, %198 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %200 = buffer %199, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i1>
    %201:6 = fork [6] %200 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i1>
    %202 = buffer %192, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i64>
    %trueResult_8, %falseResult_9 = cond_br %201#5, %202 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    %203 = buffer %193, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i64>
    %trueResult_10, %falseResult_11 = cond_br %201#4, %203 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i64>
    %204 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <>
    %trueResult_12, %falseResult_13 = cond_br %201#3, %204 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %205 = buffer %194, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i64>
    %trueResult_14, %falseResult_15 = cond_br %201#2, %205 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i64>
    sink %trueResult_14 {handshake.name = "sink2"} : <i64>
    %206 = buffer %23#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i64>
    %trueResult_16, %falseResult_17 = cond_br %201#1, %206 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i64>
    sink %trueResult_16 {handshake.name = "sink3"} : <i64>
    %207 = buffer %26#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i64>
    %trueResult_18, %falseResult_19 = cond_br %201#0, %207 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i64>
    sink %trueResult_18 {handshake.name = "sink4"} : <i64>
    %208 = mux %212#0 [%8, %trueResult_8] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %209:2 = fork [2] %208 {handshake.bb = 2 : ui32, handshake.name = "fork32"} : <i64>
    %210 = mux %212#1 [%11, %trueResult_10] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i64>, <i64>] to <i64>
    %211:2 = fork [2] %210 {handshake.bb = 2 : ui32, handshake.name = "fork33"} : <i64>
    %result_20, %index_21 = control_merge [%trueResult_2, %trueResult_12]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %212:2 = fork [2] %index_21 {handshake.bb = 2 : ui32, handshake.name = "fork34"} : <i1>
    sink %result_20 {handshake.name = "sink5"} : <>
    %213 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %214 = constant %213 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = 32 : i64} : <>, <i64>
    %215 = xori %209#1, %211#1 {handshake.bb = 2 : ui32, handshake.name = "xori4"} : <i64>
    %216 = shrui %215, %214 {handshake.bb = 2 : ui32, handshake.name = "shrui20"} : <i64>
    %217 = xori %211#0, %216 {handshake.bb = 2 : ui32, handshake.name = "xori5"} : <i64>
    %218 = xori %217, %209#0 {handshake.bb = 2 : ui32, handshake.name = "xori6"} : <i64>
    %219 = trunci %218 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %219, %0#2 : <i32>, <>
  }
}

