module {
  handshake.func @xbingcd(%arg0: !handshake.channel<i64>, %arg1: !handshake.channel<i64>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "b", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 2.000000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %25 = buffer %24, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i64>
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
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i64>
    %55:5 = fork [5] %54 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %56 = trunci %55#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i64> to <i1>
    %57 = select %36#1[%42, %52] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i64>
    %59:3 = fork [3] %58 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %60 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_15"} : <>
    %61 = constant %60 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_15", value = 1 : i64} : <>, <i64>
    %62 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %63 = shrui %62, %61 {handshake.bb = 1 : ui32, handshake.name = "shrui4"} : <i64>
    %64 = buffer %63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i64>
    %65:4 = fork [4] %64 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %66 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_4"} : <>
    %67 = constant %66 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_4", value = 0 : i64} : <>, <i64>
    %68 = cmpi eq, %65#3, %67 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %69:4 = fork [4] %68 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %70 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %71 = constant %70 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = true} : <>, <i1>
    %72 = andi %56, %71 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %73 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %74 = constant %73 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = false} : <>, <i1>
    %75 = cmpi eq, %72, %74 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %76:2 = fork [2] %75 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %77 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_14"} : <>
    %78 = constant %77 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_14", value = 1 : i64} : <>, <i64>
    %79 = shrui %55#4, %78 {handshake.bb = 1 : ui32, handshake.name = "shrui5"} : <i64>
    %80 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_13"} : <>
    %81 = constant %80 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_13", value = 1 : i64} : <>, <i64>
    %82 = shrui %59#2, %81 {handshake.bb = 1 : ui32, handshake.name = "shrui6"} : <i64>
    %83 = buffer %26#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i64>
    %84 = xori %55#3, %83 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i64>
    %85 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_12"} : <>
    %86 = constant %85 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_12", value = 1 : i64} : <>, <i64>
    %87 = shrui %84, %86 {handshake.bb = 1 : ui32, handshake.name = "shrui7"} : <i64>
    %88 = buffer %26#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i64>
    %89 = andi %55#2, %88 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i64>
    %90 = addi %87, %89 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i64>
    %91 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_11"} : <>
    %92 = constant %91 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_11", value = 1 : i64} : <>, <i64>
    %93 = shrui %59#1, %92 {handshake.bb = 1 : ui32, handshake.name = "shrui8"} : <i64>
    %94 = buffer %23#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i64>
    %95 = addi %93, %94 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %96 = select %76#0[%79, %90] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %97 = buffer %96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i64>
    %98:5 = fork [5] %97 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i64>
    %99 = trunci %98#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i1>
    %100 = select %76#1[%82, %95] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %101 = buffer %100, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i64>
    %102:3 = fork [3] %101 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i64>
    %103 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_10"} : <>
    %104 = constant %103 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_10", value = 1 : i64} : <>, <i64>
    %105 = shrui %65#2, %104 {handshake.bb = 1 : ui32, handshake.name = "shrui9"} : <i64>
    %106:3 = fork [3] %105 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i64>
    %107 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_3"} : <>
    %108 = constant %107 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_3", value = 0 : i64} : <>, <i64>
    %109 = cmpi eq, %106#2, %108 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %110 = select %69#3[%55#1, %98#4] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %111 = select %69#2[%59#0, %102#2] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i64>
    %112 = select %69#1[%65#1, %106#1] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i64>
    %113 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_2"} : <>
    %114 = constant %113 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_2", value = 0 : i64} : <>, <i64>
    %115 = cmpi ne, %65#0, %114 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i64>
    %116 = andi %115, %109 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %117 = ori %69#0, %116 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %118 = buffer %117, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i1>
    %119:5 = fork [5] %118 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i1>
    %120 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %121 = constant %120 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = true} : <>, <i1>
    %122 = andi %99, %121 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %123 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %124 = constant %123 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = false} : <>, <i1>
    %125 = cmpi eq, %122, %124 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %126:2 = fork [2] %125 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i1>
    %127 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_9"} : <>
    %128 = constant %127 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_9", value = 1 : i64} : <>, <i64>
    %129 = shrui %98#3, %128 {handshake.bb = 1 : ui32, handshake.name = "shrui10"} : <i64>
    %130 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %131 = constant %130 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 1 : i64} : <>, <i64>
    %132 = shrui %102#1, %131 {handshake.bb = 1 : ui32, handshake.name = "shrui11"} : <i64>
    %133 = buffer %26#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i64>
    %134 = xori %98#2, %133 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i64>
    %135 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %136 = constant %135 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 1 : i64} : <>, <i64>
    %137 = shrui %134, %136 {handshake.bb = 1 : ui32, handshake.name = "shrui12"} : <i64>
    %138 = buffer %26#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i64>
    %139 = andi %98#1, %138 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i64>
    %140 = addi %137, %139 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i64>
    %141 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %142 = constant %141 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 1 : i64} : <>, <i64>
    %143 = shrui %102#0, %142 {handshake.bb = 1 : ui32, handshake.name = "shrui13"} : <i64>
    %144 = buffer %23#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i64>
    %145 = addi %143, %144 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %146 = select %126#0[%129, %140] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i64>
    %147 = buffer %146, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i64>
    %148:5 = fork [5] %147 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i64>
    %149 = trunci %148#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i64> to <i1>
    %150 = constant %28 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = true} : <>, <i1>
    %151 = select %126#1[%132, %145] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i64>
    %152 = buffer %151, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i64>
    %153:3 = fork [3] %152 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i64>
    %154 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %155 = constant %154 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 1 : i64} : <>, <i64>
    %156 = shrui %106#0, %155 {handshake.bb = 1 : ui32, handshake.name = "shrui14"} : <i64>
    %157 = buffer %156, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i64>
    %158:3 = fork [3] %157 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i64>
    %159 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_1"} : <>
    %160 = constant %159 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_1", value = 0 : i64} : <>, <i64>
    %161 = cmpi eq, %158#2, %160 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i64>
    %162 = select %119#4[%110, %148#4] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i64>
    %163 = select %119#3[%111, %153#2] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i64>
    %164 = select %119#2[%112, %158#1] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i64>
    %165 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %166 = constant %165 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %167 = xori %119#1, %166 {handshake.bb = 1 : ui32, handshake.name = "xori7"} : <i1>
    %168 = andi %167, %161 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %169 = ori %119#0, %168 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %170 = buffer %169, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i1>
    %171:5 = fork [5] %170 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i1>
    %172 = andi %149, %150 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %173 = constant %29 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = false} : <>, <i1>
    %174 = cmpi eq, %172, %173 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %175 = buffer %174, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i1>
    %176:2 = fork [2] %175 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i1>
    %177 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %178 = constant %177 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 1 : i64} : <>, <i64>
    %179 = shrui %148#3, %178 {handshake.bb = 1 : ui32, handshake.name = "shrui15"} : <i64>
    %180 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %181 = constant %180 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 1 : i64} : <>, <i64>
    %182 = shrui %153#1, %181 {handshake.bb = 1 : ui32, handshake.name = "shrui16"} : <i64>
    %183 = buffer %26#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i64>
    %184 = xori %148#2, %183 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i64>
    %185 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %186 = constant %185 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 1 : i64} : <>, <i64>
    %187 = shrui %184, %186 {handshake.bb = 1 : ui32, handshake.name = "shrui17"} : <i64>
    %188 = buffer %26#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i64>
    %189 = andi %148#1, %188 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i64>
    %190 = addi %187, %189 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i64>
    %191 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %192 = constant %191 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 1 : i64} : <>, <i64>
    %193 = buffer %153#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i64>
    %194 = shrui %193, %192 {handshake.bb = 1 : ui32, handshake.name = "shrui18"} : <i64>
    %195 = buffer %23#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i64>
    %196 = addi %194, %195 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i64>
    %197 = buffer %190, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i64>
    %198 = select %176#0[%179, %197] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i64>
    %199 = select %176#1[%182, %196] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i64>
    %200 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %201 = constant %200 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 1 : i64} : <>, <i64>
    %202 = shrui %158#0, %201 {handshake.bb = 1 : ui32, handshake.name = "shrui19"} : <i64>
    %203 = buffer %202, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i64>
    %204:2 = fork [2] %203 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i64>
    %205 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %206 = constant %205 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = 0 : i64} : <>, <i64>
    %207 = cmpi eq, %204#1, %206 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i64>
    %208 = select %171#4[%162, %198] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i64>
    %209 = select %171#3[%163, %199] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i64>
    %210 = select %171#2[%164, %204#0] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i64>
    %211 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %212 = constant %211 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %213 = xori %171#1, %212 {handshake.bb = 1 : ui32, handshake.name = "xori8"} : <i1>
    %214 = andi %213, %207 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %215 = ori %171#0, %214 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %216 = buffer %215, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i1>
    %217:6 = fork [6] %216 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i1>
    %218 = buffer %208, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i64>
    %trueResult_8, %falseResult_9 = cond_br %217#5, %218 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    %219 = buffer %209, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i64>
    %trueResult_10, %falseResult_11 = cond_br %217#4, %219 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i64>
    %220 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <>
    %trueResult_12, %falseResult_13 = cond_br %217#3, %220 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %221 = buffer %210, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i64>
    %trueResult_14, %falseResult_15 = cond_br %217#2, %221 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i64>
    sink %trueResult_14 {handshake.name = "sink2"} : <i64>
    %222 = buffer %23#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i64>
    %trueResult_16, %falseResult_17 = cond_br %217#1, %222 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i64>
    sink %trueResult_16 {handshake.name = "sink3"} : <i64>
    %223 = buffer %26#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i64>
    %trueResult_18, %falseResult_19 = cond_br %217#0, %223 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i64>
    sink %trueResult_18 {handshake.name = "sink4"} : <i64>
    %224 = mux %228#0 [%8, %trueResult_8] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %225:2 = fork [2] %224 {handshake.bb = 2 : ui32, handshake.name = "fork32"} : <i64>
    %226 = mux %228#1 [%11, %trueResult_10] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i64>, <i64>] to <i64>
    %227:2 = fork [2] %226 {handshake.bb = 2 : ui32, handshake.name = "fork33"} : <i64>
    %result_20, %index_21 = control_merge [%trueResult_2, %trueResult_12]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %228:2 = fork [2] %index_21 {handshake.bb = 2 : ui32, handshake.name = "fork34"} : <i1>
    sink %result_20 {handshake.name = "sink5"} : <>
    %229 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %230 = constant %229 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = 32 : i64} : <>, <i64>
    %231 = xori %225#1, %227#1 {handshake.bb = 2 : ui32, handshake.name = "xori4"} : <i64>
    %232 = shrui %231, %230 {handshake.bb = 2 : ui32, handshake.name = "shrui20"} : <i64>
    %233 = xori %227#0, %232 {handshake.bb = 2 : ui32, handshake.name = "xori5"} : <i64>
    %234 = xori %233, %225#0 {handshake.bb = 2 : ui32, handshake.name = "xori6"} : <i64>
    %235 = trunci %234 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %235, %0#2 : <i32>, <>
  }
}

