module {
  handshake.func @xbingcd(%arg0: !handshake.channel<i64>, %arg1: !handshake.channel<i64>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "b", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.33333332999999998 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %13 = mux %28#0 [%12#1, %falseResult_15] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %14 = mux %28#1 [%10, %falseResult_11] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
    %16:2 = fork [2] %15 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i64>
    %17 = mux %28#2 [%7, %falseResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %19:4 = fork [4] %18 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i64>
    %20 = trunci %19#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i1>
    %21 = mux %28#3 [%12#0, %falseResult_17] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i64>, <i64>] to <i64>
    %22 = buffer %21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i64>
    %23 = buffer %22, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i64>
    %24:5 = fork [5] %23 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i64>
    %25 = mux %28#4 [%falseResult_7, %falseResult_19] {handshake.bb = 1 : ui32, handshake.name = "mux4"} : <i1>, [<i64>, <i64>] to <i64>
    %26 = buffer %25, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i64>
    %27:9 = fork [9] %26 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i64>
    %result, %index = control_merge [%falseResult_3, %falseResult_13]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %28:5 = fork [5] %index {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i1>
    %29 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %30 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %31 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %32 = constant %31 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %33 = andi %20, %32 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %34 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %35 = constant %34 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = false} : <>, <i1>
    %36 = cmpi eq, %33, %35 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %37:2 = fork [2] %36 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %38 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_19"} : <>
    %39 = constant %38 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_19", value = 1 : i64} : <>, <i64>
    %40 = shrui %19#3, %39 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i64>
    %41 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_18"} : <>
    %42 = constant %41 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_18", value = 1 : i64} : <>, <i64>
    %43 = shrui %16#1, %42 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i64>
    %44 = xori %19#2, %27#8 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i64>
    %45 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_17"} : <>
    %46 = constant %45 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_17", value = 1 : i64} : <>, <i64>
    %47 = shrui %44, %46 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i64>
    %48 = andi %19#1, %27#7 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i64>
    %49 = addi %47, %48 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i64>
    %50 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_16"} : <>
    %51 = constant %50 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_16", value = 1 : i64} : <>, <i64>
    %52 = shrui %16#0, %51 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i64>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i64>
    %54 = addi %53, %24#4 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i64>
    %55 = select %37#0[%40, %49] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i64>
    %57:5 = fork [5] %56 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %58 = trunci %57#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i64> to <i1>
    %59 = buffer %37#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i1>
    %60 = select %59[%43, %54] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %61:3 = fork [3] %60 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %62 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_15"} : <>
    %63 = constant %62 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_15", value = 1 : i64} : <>, <i64>
    %64 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %65 = shrui %64, %63 {handshake.bb = 1 : ui32, handshake.name = "shrui4"} : <i64>
    %66:4 = fork [4] %65 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %67 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_4"} : <>
    %68 = constant %67 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_4", value = 0 : i64} : <>, <i64>
    %69 = cmpi eq, %66#3, %68 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %70 = buffer %69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i1>
    %71:4 = fork [4] %70 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %72 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %73 = constant %72 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = true} : <>, <i1>
    %74 = andi %58, %73 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %75 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %76 = constant %75 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = false} : <>, <i1>
    %77 = cmpi eq, %74, %76 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %78:2 = fork [2] %77 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %79 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_14"} : <>
    %80 = constant %79 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_14", value = 1 : i64} : <>, <i64>
    %81 = shrui %57#4, %80 {handshake.bb = 1 : ui32, handshake.name = "shrui5"} : <i64>
    %82 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_13"} : <>
    %83 = constant %82 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_13", value = 1 : i64} : <>, <i64>
    %84 = shrui %61#2, %83 {handshake.bb = 1 : ui32, handshake.name = "shrui6"} : <i64>
    %85 = buffer %27#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i64>
    %86 = xori %57#3, %85 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i64>
    %87 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_12"} : <>
    %88 = constant %87 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_12", value = 1 : i64} : <>, <i64>
    %89 = shrui %86, %88 {handshake.bb = 1 : ui32, handshake.name = "shrui7"} : <i64>
    %90 = buffer %27#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i64>
    %91 = andi %57#2, %90 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i64>
    %92 = addi %89, %91 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i64>
    %93 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_11"} : <>
    %94 = constant %93 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_11", value = 1 : i64} : <>, <i64>
    %95 = shrui %61#1, %94 {handshake.bb = 1 : ui32, handshake.name = "shrui8"} : <i64>
    %96 = addi %95, %24#3 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %97 = select %78#0[%81, %92] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %98:5 = fork [5] %97 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i64>
    %99 = trunci %98#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i1>
    %100 = select %78#1[%84, %96] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %101:3 = fork [3] %100 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i64>
    %102 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_10"} : <>
    %103 = constant %102 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_10", value = 1 : i64} : <>, <i64>
    %104 = shrui %66#2, %103 {handshake.bb = 1 : ui32, handshake.name = "shrui9"} : <i64>
    %105 = buffer %104, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i64>
    %106:3 = fork [3] %105 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i64>
    %107 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_3"} : <>
    %108 = constant %107 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_3", value = 0 : i64} : <>, <i64>
    %109 = cmpi eq, %106#2, %108 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %110 = select %71#3[%57#1, %98#4] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %111 = select %71#2[%61#0, %101#2] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i64>
    %112 = select %71#1[%66#1, %106#1] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i64>
    %113 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_2"} : <>
    %114 = constant %113 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_2", value = 0 : i64} : <>, <i64>
    %115 = buffer %66#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i64>
    %116 = cmpi ne, %115, %114 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i64>
    %117 = andi %116, %109 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %118 = ori %71#0, %117 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %119 = buffer %118, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i1>
    %120:5 = fork [5] %119 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i1>
    %121 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %122 = constant %121 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = true} : <>, <i1>
    %123 = andi %99, %122 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %124 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %125 = constant %124 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = false} : <>, <i1>
    %126 = cmpi eq, %123, %125 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %127 = buffer %126, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i1>
    %128:2 = fork [2] %127 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i1>
    %129 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_9"} : <>
    %130 = constant %129 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_9", value = 1 : i64} : <>, <i64>
    %131 = shrui %98#3, %130 {handshake.bb = 1 : ui32, handshake.name = "shrui10"} : <i64>
    %132 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %133 = constant %132 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 1 : i64} : <>, <i64>
    %134 = shrui %101#1, %133 {handshake.bb = 1 : ui32, handshake.name = "shrui11"} : <i64>
    %135 = buffer %27#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i64>
    %136 = xori %98#2, %135 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i64>
    %137 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %138 = constant %137 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 1 : i64} : <>, <i64>
    %139 = shrui %136, %138 {handshake.bb = 1 : ui32, handshake.name = "shrui12"} : <i64>
    %140 = buffer %27#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i64>
    %141 = andi %98#1, %140 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i64>
    %142 = addi %139, %141 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i64>
    %143 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %144 = constant %143 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 1 : i64} : <>, <i64>
    %145 = buffer %101#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i64>
    %146 = shrui %145, %144 {handshake.bb = 1 : ui32, handshake.name = "shrui13"} : <i64>
    %147 = buffer %24#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i64>
    %148 = addi %146, %147 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %149 = buffer %131, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i64>
    %150 = buffer %142, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i64>
    %151 = select %128#0[%149, %150] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i64>
    %152:5 = fork [5] %151 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i64>
    %153 = trunci %152#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i64> to <i1>
    %154 = constant %29 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = true} : <>, <i1>
    %155 = buffer %134, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i64>
    %156 = select %128#1[%155, %148] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i64>
    %157:3 = fork [3] %156 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i64>
    %158 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %159 = constant %158 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 1 : i64} : <>, <i64>
    %160 = shrui %106#0, %159 {handshake.bb = 1 : ui32, handshake.name = "shrui14"} : <i64>
    %161 = buffer %160, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i64>
    %162:3 = fork [3] %161 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i64>
    %163 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_1"} : <>
    %164 = constant %163 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_1", value = 0 : i64} : <>, <i64>
    %165 = cmpi eq, %162#2, %164 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i64>
    %166 = select %120#4[%110, %152#4] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i64>
    %167 = buffer %111, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i64>
    %168 = select %120#3[%167, %157#2] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i64>
    %169 = select %120#2[%112, %162#1] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i64>
    %170 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %171 = constant %170 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %172 = xori %120#1, %171 {handshake.bb = 1 : ui32, handshake.name = "xori7"} : <i1>
    %173 = andi %172, %165 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %174 = ori %120#0, %173 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %175:5 = fork [5] %174 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i1>
    %176 = andi %153, %154 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %177 = constant %30 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = false} : <>, <i1>
    %178 = cmpi eq, %176, %177 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %179:2 = fork [2] %178 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i1>
    %180 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %181 = constant %180 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 1 : i64} : <>, <i64>
    %182 = shrui %152#3, %181 {handshake.bb = 1 : ui32, handshake.name = "shrui15"} : <i64>
    %183 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %184 = constant %183 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 1 : i64} : <>, <i64>
    %185 = shrui %157#1, %184 {handshake.bb = 1 : ui32, handshake.name = "shrui16"} : <i64>
    %186 = buffer %27#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i64>
    %187 = xori %152#2, %186 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i64>
    %188 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %189 = constant %188 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 1 : i64} : <>, <i64>
    %190 = shrui %187, %189 {handshake.bb = 1 : ui32, handshake.name = "shrui17"} : <i64>
    %191 = buffer %27#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i64>
    %192 = andi %152#1, %191 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i64>
    %193 = addi %190, %192 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i64>
    %194 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %195 = constant %194 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 1 : i64} : <>, <i64>
    %196 = shrui %157#0, %195 {handshake.bb = 1 : ui32, handshake.name = "shrui18"} : <i64>
    %197 = buffer %24#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i64>
    %198 = addi %196, %197 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i64>
    %199 = select %179#0[%182, %193] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i64>
    %200 = select %179#1[%185, %198] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i64>
    %201 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %202 = constant %201 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 1 : i64} : <>, <i64>
    %203 = shrui %162#0, %202 {handshake.bb = 1 : ui32, handshake.name = "shrui19"} : <i64>
    %204:2 = fork [2] %203 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i64>
    %205 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %206 = constant %205 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = 0 : i64} : <>, <i64>
    %207 = cmpi eq, %204#1, %206 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i64>
    %208 = select %175#4[%166, %199] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i64>
    %209 = select %175#3[%168, %200] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i64>
    %210 = select %175#2[%169, %204#0] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i64>
    %211 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %212 = constant %211 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %213 = xori %175#1, %212 {handshake.bb = 1 : ui32, handshake.name = "xori8"} : <i1>
    %214 = andi %213, %207 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %215 = buffer %175#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i1>
    %216 = buffer %214, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i1>
    %217 = ori %215, %216 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %218:6 = fork [6] %217 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i1>
    %219 = buffer %208, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i64>
    %trueResult_8, %falseResult_9 = cond_br %218#5, %219 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    %220 = buffer %209, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i64>
    %trueResult_10, %falseResult_11 = cond_br %218#4, %220 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i64>
    %221 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <>
    %trueResult_12, %falseResult_13 = cond_br %218#3, %221 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %222 = buffer %210, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i64>
    %trueResult_14, %falseResult_15 = cond_br %218#2, %222 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i64>
    sink %trueResult_14 {handshake.name = "sink2"} : <i64>
    %223 = buffer %24#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i64>
    %trueResult_16, %falseResult_17 = cond_br %218#1, %223 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i64>
    sink %trueResult_16 {handshake.name = "sink3"} : <i64>
    %224 = buffer %27#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i64>
    %trueResult_18, %falseResult_19 = cond_br %218#0, %224 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i64>
    sink %trueResult_18 {handshake.name = "sink4"} : <i64>
    %225 = mux %229#0 [%8, %trueResult_8] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %226:2 = fork [2] %225 {handshake.bb = 2 : ui32, handshake.name = "fork32"} : <i64>
    %227 = mux %229#1 [%11, %trueResult_10] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i64>, <i64>] to <i64>
    %228:2 = fork [2] %227 {handshake.bb = 2 : ui32, handshake.name = "fork33"} : <i64>
    %result_20, %index_21 = control_merge [%trueResult_2, %trueResult_12]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %229:2 = fork [2] %index_21 {handshake.bb = 2 : ui32, handshake.name = "fork34"} : <i1>
    sink %result_20 {handshake.name = "sink5"} : <>
    %230 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %231 = constant %230 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = 32 : i64} : <>, <i64>
    %232 = xori %226#1, %228#1 {handshake.bb = 2 : ui32, handshake.name = "xori4"} : <i64>
    %233 = shrui %232, %231 {handshake.bb = 2 : ui32, handshake.name = "shrui20"} : <i64>
    %234 = xori %228#0, %233 {handshake.bb = 2 : ui32, handshake.name = "xori5"} : <i64>
    %235 = xori %234, %226#0 {handshake.bb = 2 : ui32, handshake.name = "xori6"} : <i64>
    %236 = trunci %235 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %236, %0#2 : <i32>, <>
  }
}

