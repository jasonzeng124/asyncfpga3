module {
  handshake.func @twoloops(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.000000e-01 : f64, "1" = 5.000000e-01 : f64, "2" = 0.000000e+00 : f64, "3" = 0.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [10 : ui32], "1" = [12 : ui32], "2" = [3 : ui32], "3" = [6 : ui32]}>, resNames = ["out0", "end"]} {
    %0:2 = fork [2] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:3 = fork [3] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %5#2, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink0"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %5#0, %0#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %6 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %7:3 = fork [3] %6 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %8 = trunci %7#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i3>
    %9 = constant %12#0 {handshake.bb = 1 : ui32, handshake.name = "constant1", value = -1 : i3} : <>, <i3>
    %10:2 = fork [2] %trueResult_2 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %11 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %12:2 = fork [2] %11 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %13 = constant %12#1 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = 7 : i32} : <>, <i32>
    %14 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %15 = constant %14 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = -1 : i32} : <>, <i32>
    %16 = addi %7#2, %15 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %17 = andi %8, %9 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i3>
    %18 = cmpi ult, %16, %13 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i1>
    %20:5 = fork [5] %19 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %21 = constant %10#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %20#1, %21 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i1>
    sink %falseResult_5 {handshake.name = "sink2"} : <i1>
    %22 = extui %trueResult_4 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %23:2 = fork [2] %22 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %20#4, %trueResult {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %20#0, %17 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <i3>
    %trueResult_10, %falseResult_11 = cond_br %20#3, %10#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %trueResult_12, %falseResult_13 = cond_br %20#2, %7#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %24 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i3>
    %25:2 = fork [2] %24 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i3>
    %26 = extui %25#1 {handshake.bb = 2 : ui32, handshake.name = "extui1"} : <i3> to <i32>
    %27:2 = fork [2] %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %28 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %29 = constant %28 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 3 : i32} : <>, <i32>
    %30:2 = fork [2] %29 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %31 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %32 = constant %31 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = -8 : i32} : <>, <i32>
    %33 = subi %falseResult_13, %26 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %34 = buffer %33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i32>
    %35:2 = fork [2] %34 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %36 = addi %35#1, %32 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %37 = shrui %36, %30#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %38 = shli %37, %30#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %39 = constant %27#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %40 = extui %39 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %41 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %42 = buffer %trueResult_14, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i32>
    %43 = mux %60#1 [%41, %42] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %45:2 = fork [2] %44 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %46 = buffer %trueResult_16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <i32>
    %47 = mux %60#2 [%40, %46] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %50:9 = fork [9] %49 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %51 = buffer %trueResult_18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <i3>
    %52 = mux %60#0 [%25#0, %51] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %53 = mux %60#3 [%35#0, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %56:2 = fork [2] %55 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %57 = buffer %trueResult_22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <i32>
    %58 = mux %60#4 [%38, %57] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %59 = buffer %trueResult_24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer46"} : <>
    %result, %index = control_merge [%27#1, %59]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %60:5 = fork [5] %index {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i1>
    %61 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %62 = constant %61 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 8 : i32} : <>, <i32>
    %63 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %64 = constant %63 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 6 : i32} : <>, <i32>
    %65 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %66 = constant %65 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 5 : i32} : <>, <i32>
    %67 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %68 = constant %67 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 4 : i32} : <>, <i32>
    %69 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %70 = constant %69 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = 2 : i32} : <>, <i32>
    %71 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %72 = constant %71 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 1 : i32} : <>, <i32>
    %73 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %74 = constant %73 {handshake.bb = 3 : ui32, handshake.name = "constant25", value = 3 : i32} : <>, <i32>
    %75 = source {handshake.bb = 3 : ui32, handshake.name = "source12"} : <>
    %76 = constant %75 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 7 : i32} : <>, <i32>
    %77:9 = fork [9] %76 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %78 = shli %45#1, %77#8 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %79 = buffer %45#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %80 = xori %79, %78 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %81 = buffer %80, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %82 = addi %81, %50#8 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %83 = buffer %82, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %84:2 = fork [2] %83 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %85 = addi %50#7, %72 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %86 = shli %84#1, %77#7 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %87 = xori %84#0, %86 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %88 = addi %87, %85 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %89 = buffer %88, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %90:2 = fork [2] %89 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %91 = addi %50#6, %70 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %92 = shli %90#1, %77#6 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %93 = xori %90#0, %92 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %94 = buffer %91, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %95 = buffer %93, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %96 = addi %95, %94 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %97:2 = fork [2] %96 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %98 = addi %50#5, %74 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %99 = buffer %77#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %100 = shli %97#1, %99 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %101 = xori %97#0, %100 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %102 = buffer %98, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %103 = buffer %101, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i32>
    %104 = addi %103, %102 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %105 = buffer %104, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %106:2 = fork [2] %105 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %107 = addi %50#4, %68 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %108 = buffer %77#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %109 = shli %106#1, %108 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i32>
    %110 = buffer %106#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i32>
    %111 = xori %110, %109 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %112 = buffer %107, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i32>
    %113 = addi %111, %112 {handshake.bb = 3 : ui32, handshake.name = "addi10"} : <i32>
    %114:2 = fork [2] %113 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %115 = addi %50#3, %66 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i32>
    %116 = buffer %77#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %117 = buffer %114#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i32>
    %118 = shli %117, %116 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i32>
    %119 = buffer %114#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i32>
    %120 = xori %119, %118 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %121 = addi %120, %115 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i32>
    %122 = buffer %121, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i32>
    %123:2 = fork [2] %122 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %124 = addi %50#2, %64 {handshake.bb = 3 : ui32, handshake.name = "addi13"} : <i32>
    %125 = buffer %77#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %126 = shli %123#1, %125 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i32>
    %127 = xori %123#0, %126 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %128 = buffer %124, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i32>
    %129 = buffer %127, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i32>
    %130 = addi %129, %128 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i32>
    %131:2 = fork [2] %130 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %132 = addi %50#1, %77#1 {handshake.bb = 3 : ui32, handshake.name = "addi15"} : <i32>
    %133 = buffer %77#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %134 = shli %131#1, %133 {handshake.bb = 3 : ui32, handshake.name = "shli8"} : <i32>
    %135 = xori %131#0, %134 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %136 = buffer %132, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i32>
    %137 = buffer %135, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i32>
    %138 = addi %137, %136 {handshake.bb = 3 : ui32, handshake.name = "addi16"} : <i32>
    %139 = addi %50#0, %62 {handshake.bb = 3 : ui32, handshake.name = "addi17"} : <i32>
    %140:2 = fork [2] %139 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %141 = cmpi ne, %140#1, %56#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %142 = buffer %141, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i1>
    %143:6 = fork [6] %142 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i1>
    %144 = buffer %138, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %143#5, %144 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %trueResult_16, %falseResult_17 = cond_br %143#4, %140#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_17 {handshake.name = "sink5"} : <i32>
    %145 = buffer %52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i3>
    %146 = buffer %145, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i3>
    %trueResult_18, %falseResult_19 = cond_br %143#0, %146 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i3>
    %147 = buffer %56#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %148 = buffer %143#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i1>
    %trueResult_20, %falseResult_21 = cond_br %148, %147 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink6"} : <i32>
    %149 = buffer %58, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %143#2, %149 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %trueResult_24, %falseResult_25 = cond_br %143#1, %result {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <>
    %150 = buffer %falseResult_23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer45"} : <i32>
    %151 = source {handshake.bb = 4 : ui32, handshake.name = "source13"} : <>
    %152 = constant %151 {handshake.bb = 4 : ui32, handshake.name = "constant27", value = 8 : i32} : <>, <i32>
    %153 = addi %150, %152 {handshake.bb = 4 : ui32, handshake.name = "addi18"} : <i32>
    %154:2 = fork [2] %falseResult_15 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i32>
    %155 = buffer %153, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer47"} : <i32>
    %156 = mux %161#1 [%23#0, %154#1] {handshake.bb = 5 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %157 = mux %161#2 [%trueResult_6, %154#0] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %158 = mux %161#3 [%23#1, %155] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %159 = mux %161#0 [%trueResult_8, %falseResult_19] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i3>, <i3>] to <i3>
    %160:2 = fork [2] %159 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i3>
    %result_26, %index_27 = control_merge [%trueResult_10, %falseResult_25]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %161:4 = fork [4] %index_27 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i1>
    %162:3 = fork [3] %result_26 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <>
    %163 = constant %162#0 {handshake.bb = 5 : ui32, handshake.name = "constant4", value = 0 : i3} : <>, <i3>
    %164 = cmpi ne, %160#1, %163 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i3>
    %165 = buffer %164, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer50"} : <i1>
    %166:6 = fork [6] %165 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i1>
    %167 = buffer %157, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer48"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %166#1, %167 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink8"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %166#2, %158 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_31 {handshake.name = "sink9"} : <i32>
    %168 = constant %162#1 {handshake.bb = 5 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %169 = buffer %168, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer51"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %166#5, %169 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i1>
    sink %falseResult_33 {handshake.name = "sink10"} : <i1>
    %170 = extui %trueResult_32 {handshake.bb = 5 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %trueResult_34, %falseResult_35 = cond_br %166#0, %160#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i3>
    sink %falseResult_35 {handshake.name = "sink11"} : <i3>
    %171 = buffer %162#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer49"} : <>
    %trueResult_36, %falseResult_37 = cond_br %166#3, %171 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <>
    %trueResult_38, %falseResult_39 = cond_br %166#4, %156 {handshake.bb = 5 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink12"} : <i32>
    %172 = buffer %trueResult_42, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer67"} : <i32>
    %173 = mux %188#1 [%trueResult_28, %172] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %174 = buffer %173, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer53"} : <i32>
    %175:2 = fork [2] %174 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i32>
    %176 = buffer %trueResult_44, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer68"} : <i32>
    %177 = mux %188#2 [%trueResult_30, %176] {handshake.bb = 6 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %178 = buffer %177, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer54"} : <i32>
    %179 = buffer %178, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer55"} : <i32>
    %180:2 = fork [2] %179 {handshake.bb = 6 : ui32, handshake.name = "fork32"} : <i32>
    %181 = mux %188#3 [%170, %trueResult_46] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %182 = buffer %trueResult_34, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer52"} : <i3>
    %183 = mux %188#0 [%182, %trueResult_48] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i3>, <i3>] to <i3>
    %184 = buffer %183, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer58"} : <i3>
    %185:2 = fork [2] %184 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i3>
    %186 = extui %185#1 {handshake.bb = 6 : ui32, handshake.name = "extui4"} : <i3> to <i32>
    %187 = buffer %trueResult_50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer69"} : <>
    %result_40, %index_41 = control_merge [%trueResult_36, %187]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %188:4 = fork [4] %index_41 {handshake.bb = 6 : ui32, handshake.name = "fork34"} : <i1>
    %189 = source {handshake.bb = 6 : ui32, handshake.name = "source14"} : <>
    %190 = constant %189 {handshake.bb = 6 : ui32, handshake.name = "constant29", value = 1 : i32} : <>, <i32>
    %191:2 = fork [2] %190 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i32>
    %192 = source {handshake.bb = 6 : ui32, handshake.name = "source15"} : <>
    %193 = constant %192 {handshake.bb = 6 : ui32, handshake.name = "constant30", value = 7 : i32} : <>, <i32>
    %194 = shli %175#1, %193 {handshake.bb = 6 : ui32, handshake.name = "shli9"} : <i32>
    %195 = xori %175#0, %194 {handshake.bb = 6 : ui32, handshake.name = "xori8"} : <i32>
    %196 = buffer %195, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer60"} : <i32>
    %197 = addi %196, %180#1 {handshake.bb = 6 : ui32, handshake.name = "addi19"} : <i32>
    %198 = addi %180#0, %191#1 {handshake.bb = 6 : ui32, handshake.name = "addi20"} : <i32>
    %199 = buffer %181, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer56"} : <i32>
    %200 = buffer %199, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer57"} : <i32>
    %201 = addi %200, %191#0 {handshake.bb = 6 : ui32, handshake.name = "addi21"} : <i32>
    %202 = buffer %201, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer62"} : <i32>
    %203:2 = fork [2] %202 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i32>
    %204 = cmpi ne, %203#1, %186 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %205 = buffer %204, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer64"} : <i1>
    %206:5 = fork [5] %205 {handshake.bb = 6 : ui32, handshake.name = "fork37"} : <i1>
    %207 = buffer %197, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer61"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %206#4, %207 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_44, %falseResult_45 = cond_br %206#3, %198 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_45 {handshake.name = "sink13"} : <i32>
    %208 = buffer %203#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer63"} : <i32>
    %209 = buffer %206#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer66"} : <i1>
    %trueResult_46, %falseResult_47 = cond_br %209, %208 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %falseResult_47 {handshake.name = "sink14"} : <i32>
    %210 = buffer %185#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer59"} : <i3>
    %211 = buffer %206#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer65"} : <i1>
    %trueResult_48, %falseResult_49 = cond_br %211, %210 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i3>
    sink %falseResult_49 {handshake.name = "sink15"} : <i3>
    %trueResult_50, %falseResult_51 = cond_br %206#1, %result_40 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %212 = mux %index_53 [%falseResult, %falseResult_39, %falseResult_43] {handshake.bb = 7 : ui32, handshake.name = "mux13"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %213 = buffer %212, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer70"} : <i32>
    %214:2 = fork [2] %213 {handshake.bb = 7 : ui32, handshake.name = "fork38"} : <i32>
    %215 = trunci %214#0 {handshake.bb = 7 : ui32, handshake.name = "trunci1"} : <i32> to <i8>
    %216 = constant %218 {handshake.bb = 7 : ui32, handshake.name = "constant6", value = -1 : i8} : <>, <i8>
    %217 = buffer %falseResult_3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer0"} : <>
    %result_52, %index_53 = control_merge [%217, %falseResult_37, %falseResult_51]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    %218 = source {handshake.bb = 7 : ui32, handshake.name = "source16"} : <>
    %219 = source {handshake.bb = 7 : ui32, handshake.name = "source17"} : <>
    %220 = andi %215, %216 {handshake.bb = 7 : ui32, handshake.name = "andi1"} : <i8>
    %221:2 = fork [2] %220 {handshake.bb = 7 : ui32, handshake.name = "fork39"} : <i8>
    %222 = constant %219 {handshake.bb = 7 : ui32, handshake.name = "constant7", value = 0 : i8} : <>, <i8>
    %223 = cmpi ugt, %221#1, %222 {handshake.bb = 7 : ui32, handshake.name = "cmpi5"} : <i8>
    %224 = buffer %223, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer72"} : <i1>
    %225:3 = fork [3] %224 {handshake.bb = 7 : ui32, handshake.name = "fork40"} : <i1>
    %226 = buffer %214#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer71"} : <i32>
    %trueResult_54, %falseResult_55 = cond_br %225#1, %226 {handshake.bb = 7 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    %trueResult_56, %falseResult_57 = cond_br %225#0, %221#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br36"} : <i1>, <i8>
    sink %falseResult_57 {handshake.name = "sink16"} : <i8>
    %trueResult_58, %falseResult_59 = cond_br %225#2, %result_52 {handshake.bb = 7 : ui32, handshake.name = "cond_br37"} : <i1>, <>
    %227 = buffer %trueResult_56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer73"} : <i8>
    %228:3 = fork [3] %227 {handshake.bb = 8 : ui32, handshake.name = "fork41"} : <i8>
    %229 = extui %228#2 {handshake.bb = 8 : ui32, handshake.name = "extui5"} : <i8> to <i10>
    %230 = constant %236 {handshake.bb = 8 : ui32, handshake.name = "constant8", value = -1 : i10} : <>, <i10>
    %231 = trunci %228#0 {handshake.bb = 8 : ui32, handshake.name = "trunci2"} : <i8> to <i3>
    %232 = constant %235#1 {handshake.bb = 8 : ui32, handshake.name = "constant9", value = -1 : i3} : <>, <i3>
    %233:2 = fork [2] %trueResult_58 {handshake.bb = 8 : ui32, handshake.name = "fork42"} : <>
    %234 = source {handshake.bb = 8 : ui32, handshake.name = "source18"} : <>
    %235:2 = fork [2] %234 {handshake.bb = 8 : ui32, handshake.name = "fork43"} : <>
    %236 = source {handshake.bb = 8 : ui32, handshake.name = "source19"} : <>
    %237 = addi %229, %230 {handshake.bb = 8 : ui32, handshake.name = "addi22"} : <i10>
    %238 = andi %231, %232 {handshake.bb = 8 : ui32, handshake.name = "andi2"} : <i3>
    %239 = constant %235#0 {handshake.bb = 8 : ui32, handshake.name = "constant10", value = 7 : i10} : <>, <i10>
    %240 = cmpi ult, %237, %239 {handshake.bb = 8 : ui32, handshake.name = "cmpi6"} : <i10>
    %241 = buffer %240, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer74"} : <i1>
    %242:5 = fork [5] %241 {handshake.bb = 8 : ui32, handshake.name = "fork44"} : <i1>
    %243 = constant %233#0 {handshake.bb = 8 : ui32, handshake.name = "constant11", value = false} : <>, <i1>
    %trueResult_60, %falseResult_61 = cond_br %242#3, %243 {handshake.bb = 8 : ui32, handshake.name = "cond_br38"} : <i1>, <i1>
    sink %falseResult_61 {handshake.name = "sink18"} : <i1>
    %244 = extui %trueResult_60 {handshake.bb = 8 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %trueResult_62, %falseResult_63 = cond_br %242#1, %trueResult_54 {handshake.bb = 8 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %trueResult_64, %falseResult_65 = cond_br %242#4, %238 {handshake.bb = 8 : ui32, handshake.name = "cond_br40"} : <i1>, <i3>
    %trueResult_66, %falseResult_67 = cond_br %242#2, %233#1 {handshake.bb = 8 : ui32, handshake.name = "cond_br41"} : <i1>, <>
    %trueResult_68, %falseResult_69 = cond_br %242#0, %228#1 {handshake.bb = 8 : ui32, handshake.name = "cond_br42"} : <i1>, <i8>
    sink %trueResult_68 {handshake.name = "sink19"} : <i8>
    %245 = buffer %falseResult_63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer75"} : <i32>
    %246 = extui %falseResult_69 {handshake.bb = 9 : ui32, handshake.name = "extui7"} : <i8> to <i9>
    %247:2 = fork [2] %falseResult_65 {handshake.bb = 9 : ui32, handshake.name = "fork45"} : <i3>
    %248 = extui %247#0 {handshake.bb = 9 : ui32, handshake.name = "extui8"} : <i3> to <i9>
    %249:2 = fork [2] %falseResult_67 {handshake.bb = 9 : ui32, handshake.name = "fork46"} : <>
    %250 = subi %246, %248 {handshake.bb = 9 : ui32, handshake.name = "subi1"} : <i9>
    %251 = constant %249#0 {handshake.bb = 9 : ui32, handshake.name = "constant12", value = false} : <>, <i1>
    %252 = extui %251 {handshake.bb = 9 : ui32, handshake.name = "extui9"} : <i1> to <i32>
    %253 = mux %264#2 [%252, %trueResult_72] {handshake.bb = 10 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %254 = mux %264#3 [%245, %trueResult_74] {handshake.bb = 10 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %255 = buffer %254, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer80"} : <i32>
    %256:2 = fork [2] %255 {handshake.bb = 10 : ui32, handshake.name = "fork47"} : <i32>
    %257 = mux %264#1 [%247#1, %trueResult_76] {handshake.bb = 10 : ui32, handshake.name = "mux16"} : <i1>, [<i3>, <i3>] to <i3>
    %258 = buffer %250, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer77"} : <i9>
    %259 = mux %264#0 [%258, %trueResult_78] {handshake.bb = 10 : ui32, handshake.name = "mux17"} : <i1>, [<i9>, <i9>] to <i9>
    %260 = buffer %259, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer83"} : <i9>
    %261 = buffer %260, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer84"} : <i9>
    %262:2 = fork [2] %261 {handshake.bb = 10 : ui32, handshake.name = "fork48"} : <i9>
    %263 = extsi %262#1 {handshake.bb = 10 : ui32, handshake.name = "extsi0"} : <i9> to <i32>
    %result_70, %index_71 = control_merge [%249#1, %trueResult_80]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %264:4 = fork [4] %index_71 {handshake.bb = 10 : ui32, handshake.name = "fork49"} : <i1>
    %265 = source {handshake.bb = 10 : ui32, handshake.name = "source20"} : <>
    %266 = constant %265 {handshake.bb = 10 : ui32, handshake.name = "constant37", value = 40503 : i32} : <>, <i32>
    %267:8 = fork [8] %266 {handshake.bb = 10 : ui32, handshake.name = "fork50"} : <i32>
    %268 = source {handshake.bb = 10 : ui32, handshake.name = "source21"} : <>
    %269 = constant %268 {handshake.bb = 10 : ui32, handshake.name = "constant38", value = 8 : i32} : <>, <i32>
    %270 = source {handshake.bb = 10 : ui32, handshake.name = "source22"} : <>
    %271 = constant %270 {handshake.bb = 10 : ui32, handshake.name = "constant39", value = 3 : i32} : <>, <i32>
    %272:8 = fork [8] %271 {handshake.bb = 10 : ui32, handshake.name = "fork51"} : <i32>
    %273 = shrui %256#1, %272#7 {handshake.bb = 10 : ui32, handshake.name = "shrui1"} : <i32>
    %274 = xori %256#0, %273 {handshake.bb = 10 : ui32, handshake.name = "xori9"} : <i32>
    %275 = buffer %274, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer101"} : <i32>
    %276 = addi %275, %267#7 {handshake.bb = 10 : ui32, handshake.name = "addi23"} : <i32>
    %277 = buffer %276, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer102"} : <i32>
    %278:2 = fork [2] %277 {handshake.bb = 10 : ui32, handshake.name = "fork52"} : <i32>
    %279 = buffer %272#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer100"} : <i32>
    %280 = shrui %278#1, %279 {handshake.bb = 10 : ui32, handshake.name = "shrui2"} : <i32>
    %281 = xori %278#0, %280 {handshake.bb = 10 : ui32, handshake.name = "xori10"} : <i32>
    %282 = buffer %267#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer93"} : <i32>
    %283 = addi %281, %282 {handshake.bb = 10 : ui32, handshake.name = "addi24"} : <i32>
    %284 = buffer %283, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer103"} : <i32>
    %285:2 = fork [2] %284 {handshake.bb = 10 : ui32, handshake.name = "fork53"} : <i32>
    %286 = buffer %272#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer99"} : <i32>
    %287 = shrui %285#1, %286 {handshake.bb = 10 : ui32, handshake.name = "shrui3"} : <i32>
    %288 = xori %285#0, %287 {handshake.bb = 10 : ui32, handshake.name = "xori11"} : <i32>
    %289 = buffer %267#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer92"} : <i32>
    %290 = addi %288, %289 {handshake.bb = 10 : ui32, handshake.name = "addi25"} : <i32>
    %291 = buffer %290, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer104"} : <i32>
    %292:2 = fork [2] %291 {handshake.bb = 10 : ui32, handshake.name = "fork54"} : <i32>
    %293 = buffer %272#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer98"} : <i32>
    %294 = shrui %292#1, %293 {handshake.bb = 10 : ui32, handshake.name = "shrui4"} : <i32>
    %295 = xori %292#0, %294 {handshake.bb = 10 : ui32, handshake.name = "xori12"} : <i32>
    %296 = buffer %267#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer91"} : <i32>
    %297 = addi %295, %296 {handshake.bb = 10 : ui32, handshake.name = "addi26"} : <i32>
    %298 = buffer %297, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer105"} : <i32>
    %299:2 = fork [2] %298 {handshake.bb = 10 : ui32, handshake.name = "fork55"} : <i32>
    %300 = buffer %272#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer97"} : <i32>
    %301 = shrui %299#1, %300 {handshake.bb = 10 : ui32, handshake.name = "shrui5"} : <i32>
    %302 = xori %299#0, %301 {handshake.bb = 10 : ui32, handshake.name = "xori13"} : <i32>
    %303 = buffer %267#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer90"} : <i32>
    %304 = addi %302, %303 {handshake.bb = 10 : ui32, handshake.name = "addi27"} : <i32>
    %305:2 = fork [2] %304 {handshake.bb = 10 : ui32, handshake.name = "fork56"} : <i32>
    %306 = buffer %272#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer96"} : <i32>
    %307 = shrui %305#1, %306 {handshake.bb = 10 : ui32, handshake.name = "shrui6"} : <i32>
    %308 = buffer %305#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer106"} : <i32>
    %309 = buffer %307, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer107"} : <i32>
    %310 = xori %308, %309 {handshake.bb = 10 : ui32, handshake.name = "xori14"} : <i32>
    %311 = buffer %267#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer89"} : <i32>
    %312 = buffer %310, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer108"} : <i32>
    %313 = addi %312, %311 {handshake.bb = 10 : ui32, handshake.name = "addi28"} : <i32>
    %314:2 = fork [2] %313 {handshake.bb = 10 : ui32, handshake.name = "fork57"} : <i32>
    %315 = buffer %272#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer95"} : <i32>
    %316 = shrui %314#1, %315 {handshake.bb = 10 : ui32, handshake.name = "shrui7"} : <i32>
    %317 = xori %314#0, %316 {handshake.bb = 10 : ui32, handshake.name = "xori15"} : <i32>
    %318 = buffer %267#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer88"} : <i32>
    %319 = buffer %317, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer109"} : <i32>
    %320 = addi %319, %318 {handshake.bb = 10 : ui32, handshake.name = "addi29"} : <i32>
    %321 = buffer %320, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer110"} : <i32>
    %322:2 = fork [2] %321 {handshake.bb = 10 : ui32, handshake.name = "fork58"} : <i32>
    %323 = buffer %272#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer94"} : <i32>
    %324 = shrui %322#1, %323 {handshake.bb = 10 : ui32, handshake.name = "shrui8"} : <i32>
    %325 = xori %322#0, %324 {handshake.bb = 10 : ui32, handshake.name = "xori16"} : <i32>
    %326 = buffer %267#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer87"} : <i32>
    %327 = addi %325, %326 {handshake.bb = 10 : ui32, handshake.name = "addi30"} : <i32>
    %328 = buffer %253, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer78"} : <i32>
    %329 = buffer %328, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer79"} : <i32>
    %330 = addi %329, %269 {handshake.bb = 10 : ui32, handshake.name = "addi31"} : <i32>
    %331:2 = fork [2] %330 {handshake.bb = 10 : ui32, handshake.name = "fork59"} : <i32>
    %332 = cmpi ne, %331#1, %263 {handshake.bb = 10 : ui32, handshake.name = "cmpi7"} : <i32>
    %333 = buffer %332, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer113"} : <i1>
    %334:5 = fork [5] %333 {handshake.bb = 10 : ui32, handshake.name = "fork60"} : <i1>
    %335 = buffer %331#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer112"} : <i32>
    %trueResult_72, %falseResult_73 = cond_br %334#4, %335 {handshake.bb = 10 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    sink %falseResult_73 {handshake.name = "sink21"} : <i32>
    %336 = buffer %327, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer111"} : <i32>
    %trueResult_74, %falseResult_75 = cond_br %334#3, %336 {handshake.bb = 10 : ui32, handshake.name = "cond_br44"} : <i1>, <i32>
    %337:2 = fork [2] %falseResult_75 {handshake.bb = 10 : ui32, handshake.name = "fork61"} : <i32>
    %338 = buffer %257, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer81"} : <i3>
    %339 = buffer %338, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer82"} : <i3>
    %trueResult_76, %falseResult_77 = cond_br %334#1, %339 {handshake.bb = 10 : ui32, handshake.name = "cond_br45"} : <i1>, <i3>
    %340 = buffer %262#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer85"} : <i9>
    %trueResult_78, %falseResult_79 = cond_br %334#0, %340 {handshake.bb = 10 : ui32, handshake.name = "cond_br46"} : <i1>, <i9>
    sink %falseResult_79 {handshake.name = "sink22"} : <i9>
    %341 = buffer %result_70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer86"} : <>
    %trueResult_80, %falseResult_81 = cond_br %334#2, %341 {handshake.bb = 10 : ui32, handshake.name = "cond_br47"} : <i1>, <>
    %342 = mux %347#1 [%244, %337#1] {handshake.bb = 11 : ui32, handshake.name = "mux18"} : <i1>, [<i32>, <i32>] to <i32>
    %343 = mux %347#2 [%trueResult_62, %337#0] {handshake.bb = 11 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %344 = buffer %trueResult_64, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer76"} : <i3>
    %345 = mux %347#0 [%344, %falseResult_77] {handshake.bb = 11 : ui32, handshake.name = "mux20"} : <i1>, [<i3>, <i3>] to <i3>
    %346:2 = fork [2] %345 {handshake.bb = 11 : ui32, handshake.name = "fork62"} : <i3>
    %result_82, %index_83 = control_merge [%trueResult_66, %falseResult_81]  {handshake.bb = 11 : ui32, handshake.name = "control_merge10"} : [<>, <>] to <>, <i1>
    %347:3 = fork [3] %index_83 {handshake.bb = 11 : ui32, handshake.name = "fork63"} : <i1>
    %348:3 = fork [3] %result_82 {handshake.bb = 11 : ui32, handshake.name = "fork64"} : <>
    %349 = constant %348#0 {handshake.bb = 11 : ui32, handshake.name = "constant44", value = 0 : i3} : <>, <i3>
    %350 = cmpi ne, %346#1, %349 {handshake.bb = 11 : ui32, handshake.name = "cmpi8"} : <i3>
    %351 = buffer %350, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer114"} : <i1>
    %352:5 = fork [5] %351 {handshake.bb = 11 : ui32, handshake.name = "fork65"} : <i1>
    %trueResult_84, %falseResult_85 = cond_br %352#1, %343 {handshake.bb = 11 : ui32, handshake.name = "cond_br48"} : <i1>, <i32>
    sink %falseResult_85 {handshake.name = "sink23"} : <i32>
    %353 = constant %348#1 {handshake.bb = 11 : ui32, handshake.name = "constant45", value = false} : <>, <i1>
    %trueResult_86, %falseResult_87 = cond_br %352#4, %353 {handshake.bb = 11 : ui32, handshake.name = "cond_br49"} : <i1>, <i1>
    sink %falseResult_87 {handshake.name = "sink24"} : <i1>
    %354 = extui %trueResult_86 {handshake.bb = 11 : ui32, handshake.name = "extui10"} : <i1> to <i32>
    %trueResult_88, %falseResult_89 = cond_br %352#0, %346#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br50"} : <i1>, <i3>
    sink %falseResult_89 {handshake.name = "sink25"} : <i3>
    %trueResult_90, %falseResult_91 = cond_br %352#2, %348#2 {handshake.bb = 11 : ui32, handshake.name = "cond_br51"} : <i1>, <>
    %trueResult_92, %falseResult_93 = cond_br %352#3, %342 {handshake.bb = 11 : ui32, handshake.name = "cond_br52"} : <i1>, <i32>
    sink %trueResult_92 {handshake.name = "sink26"} : <i32>
    %355 = mux %364#1 [%trueResult_84, %trueResult_96] {handshake.bb = 12 : ui32, handshake.name = "mux21"} : <i1>, [<i32>, <i32>] to <i32>
    %356 = buffer %355, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer115"} : <i32>
    %357:2 = fork [2] %356 {handshake.bb = 12 : ui32, handshake.name = "fork66"} : <i32>
    %358 = mux %364#2 [%354, %trueResult_98] {handshake.bb = 12 : ui32, handshake.name = "mux22"} : <i1>, [<i32>, <i32>] to <i32>
    %359 = buffer %364#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer122"} : <i1>
    %360 = mux %359 [%trueResult_88, %trueResult_100] {handshake.bb = 12 : ui32, handshake.name = "mux23"} : <i1>, [<i3>, <i3>] to <i3>
    %361 = buffer %360, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer119"} : <i3>
    %362:2 = fork [2] %361 {handshake.bb = 12 : ui32, handshake.name = "fork67"} : <i3>
    %363 = extui %362#1 {handshake.bb = 12 : ui32, handshake.name = "extui11"} : <i3> to <i32>
    %result_94, %index_95 = control_merge [%trueResult_90, %trueResult_102]  {handshake.bb = 12 : ui32, handshake.name = "control_merge11"} : [<>, <>] to <>, <i1>
    %364:3 = fork [3] %index_95 {handshake.bb = 12 : ui32, handshake.name = "fork68"} : <i1>
    %365 = source {handshake.bb = 12 : ui32, handshake.name = "source23"} : <>
    %366 = constant %365 {handshake.bb = 12 : ui32, handshake.name = "constant41", value = 40503 : i32} : <>, <i32>
    %367 = source {handshake.bb = 12 : ui32, handshake.name = "source24"} : <>
    %368 = constant %367 {handshake.bb = 12 : ui32, handshake.name = "constant42", value = 1 : i32} : <>, <i32>
    %369 = source {handshake.bb = 12 : ui32, handshake.name = "source25"} : <>
    %370 = constant %369 {handshake.bb = 12 : ui32, handshake.name = "constant43", value = 3 : i32} : <>, <i32>
    %371 = shrui %357#1, %370 {handshake.bb = 12 : ui32, handshake.name = "shrui9"} : <i32>
    %372 = buffer %357#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer116"} : <i32>
    %373 = buffer %371, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer123"} : <i32>
    %374 = xori %372, %373 {handshake.bb = 12 : ui32, handshake.name = "xori17"} : <i32>
    %375 = buffer %374, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer124"} : <i32>
    %376 = addi %375, %366 {handshake.bb = 12 : ui32, handshake.name = "addi32"} : <i32>
    %377 = buffer %358, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer117"} : <i32>
    %378 = buffer %377, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer118"} : <i32>
    %379 = addi %378, %368 {handshake.bb = 12 : ui32, handshake.name = "addi33"} : <i32>
    %380:2 = fork [2] %379 {handshake.bb = 12 : ui32, handshake.name = "fork69"} : <i32>
    %381 = cmpi ne, %380#1, %363 {handshake.bb = 12 : ui32, handshake.name = "cmpi9"} : <i32>
    %382:4 = fork [4] %381 {handshake.bb = 12 : ui32, handshake.name = "fork70"} : <i1>
    %383 = buffer %382#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer129"} : <i1>
    %trueResult_96, %falseResult_97 = cond_br %383, %376 {handshake.bb = 12 : ui32, handshake.name = "cond_br53"} : <i1>, <i32>
    %384 = buffer %380#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer125"} : <i32>
    %385 = buffer %382#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer128"} : <i1>
    %trueResult_98, %falseResult_99 = cond_br %385, %384 {handshake.bb = 12 : ui32, handshake.name = "cond_br54"} : <i1>, <i32>
    sink %falseResult_99 {handshake.name = "sink27"} : <i32>
    %386 = buffer %362#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer120"} : <i3>
    %387 = buffer %382#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer126"} : <i1>
    %trueResult_100, %falseResult_101 = cond_br %387, %386 {handshake.bb = 12 : ui32, handshake.name = "cond_br55"} : <i1>, <i3>
    sink %falseResult_101 {handshake.name = "sink28"} : <i3>
    %388 = buffer %result_94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer121"} : <>
    %389 = buffer %382#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer127"} : <i1>
    %trueResult_102, %falseResult_103 = cond_br %389, %388 {handshake.bb = 12 : ui32, handshake.name = "cond_br56"} : <i1>, <>
    %390 = mux %index_105 [%falseResult_55, %falseResult_93, %falseResult_97] {handshake.bb = 13 : ui32, handshake.name = "mux24"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_104, %index_105 = control_merge [%falseResult_59, %falseResult_91, %falseResult_103]  {handshake.bb = 13 : ui32, handshake.name = "control_merge12"} : [<>, <>, <>] to <>, <i2>
    sink %result_104 {handshake.name = "sink29"} : <>
    end {handshake.bb = 13 : ui32, handshake.name = "end0"} %390, %0#0 : <i32>, <>
  }
}

