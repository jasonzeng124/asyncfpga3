module {
  handshake.func @twoloops(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 5.000000e-01 : f64, "1" = 1.000000e+00 : f64, "2" = 5.000000e-01 : f64, "3" = 1.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [10 : ui32], "1" = [12 : ui32], "2" = [3 : ui32], "3" = [6 : ui32]}>, resNames = ["out0", "end"]} {
    %0:2 = fork [2] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer0"} : <i1>
    %6:3 = fork [3] %5 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %6#2, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %6#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink0"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %6#0, %0#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %7:3 = fork [3] %trueResult_0 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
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
    %19:5 = fork [5] %18 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %20 = constant %10#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %19#1, %20 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i1>
    sink %falseResult_5 {handshake.name = "sink2"} : <i1>
    %21 = extui %trueResult_4 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %22:2 = fork [2] %21 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %19#4, %trueResult {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %19#0, %17 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <i3>
    %trueResult_10, %falseResult_11 = cond_br %19#3, %10#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %trueResult_12, %falseResult_13 = cond_br %19#2, %7#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %23:2 = fork [2] %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i3>
    %24 = extui %23#1 {handshake.bb = 2 : ui32, handshake.name = "extui1"} : <i3> to <i32>
    %25:2 = fork [2] %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %26 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %27 = constant %26 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 3 : i32} : <>, <i32>
    %28:2 = fork [2] %27 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %29 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %30 = constant %29 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = -8 : i32} : <>, <i32>
    %31 = subi %falseResult_13, %24 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %32:2 = fork [2] %31 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %33 = addi %32#1, %30 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %34 = shrui %33, %28#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %35 = shli %34, %28#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %36 = constant %25#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %37 = extui %36 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %38 = mux %54#1 [%falseResult_7, %trueResult_14] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i32>
    %40:2 = fork [2] %39 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %41 = mux %54#2 [%37, %trueResult_16] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %42 = buffer %41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i32>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %44:9 = fork [9] %43 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %45 = buffer %54#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i1>
    %46 = buffer %trueResult_18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i3>
    %47 = mux %45 [%23#0, %46] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %48 = mux %54#3 [%32#0, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %51:2 = fork [2] %50 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %52 = buffer %trueResult_22, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i32>
    %53 = mux %54#4 [%35, %52] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%25#1, %trueResult_24]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %54:5 = fork [5] %index {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i1>
    %55 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %56 = constant %55 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 8 : i32} : <>, <i32>
    %57 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %58 = constant %57 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 6 : i32} : <>, <i32>
    %59 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %60 = constant %59 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 5 : i32} : <>, <i32>
    %61 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %62 = constant %61 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 4 : i32} : <>, <i32>
    %63 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %64 = constant %63 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = 2 : i32} : <>, <i32>
    %65 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %66 = constant %65 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 1 : i32} : <>, <i32>
    %67 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %68 = constant %67 {handshake.bb = 3 : ui32, handshake.name = "constant25", value = 3 : i32} : <>, <i32>
    %69 = source {handshake.bb = 3 : ui32, handshake.name = "source12"} : <>
    %70 = constant %69 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 7 : i32} : <>, <i32>
    %71:9 = fork [9] %70 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %72 = buffer %40#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i32>
    %73 = shli %72, %71#8 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %74 = buffer %40#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i32>
    %75 = xori %74, %73 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %76 = addi %75, %44#8 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %77:2 = fork [2] %76 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %78 = addi %44#7, %66 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %79 = buffer %71#7, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %80 = shli %77#1, %79 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %81 = xori %77#0, %80 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %82 = addi %81, %78 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %83:2 = fork [2] %82 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %84 = addi %44#6, %64 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %85 = buffer %71#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %86 = shli %83#1, %85 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %87 = xori %83#0, %86 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %88 = addi %87, %84 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %89:2 = fork [2] %88 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %90 = addi %44#5, %68 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %91 = buffer %71#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %92 = shli %89#1, %91 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %93 = buffer %89#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %94 = xori %93, %92 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %95 = addi %94, %90 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %96:2 = fork [2] %95 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %97 = addi %44#4, %62 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %98 = buffer %71#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %99 = shli %96#1, %98 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i32>
    %100 = xori %96#0, %99 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %101 = addi %100, %97 {handshake.bb = 3 : ui32, handshake.name = "addi10"} : <i32>
    %102 = buffer %101, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %103:2 = fork [2] %102 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %104 = buffer %44#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %105 = addi %104, %60 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i32>
    %106 = buffer %71#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %107 = shli %103#1, %106 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i32>
    %108 = xori %103#0, %107 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %109 = addi %108, %105 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i32>
    %110:2 = fork [2] %109 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %111 = buffer %44#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %112 = addi %111, %58 {handshake.bb = 3 : ui32, handshake.name = "addi13"} : <i32>
    %113 = buffer %71#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %114 = shli %110#1, %113 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i32>
    %115 = xori %110#0, %114 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %116 = addi %115, %112 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i32>
    %117:2 = fork [2] %116 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %118 = addi %44#1, %71#1 {handshake.bb = 3 : ui32, handshake.name = "addi15"} : <i32>
    %119 = buffer %71#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %120 = shli %117#1, %119 {handshake.bb = 3 : ui32, handshake.name = "shli8"} : <i32>
    %121 = xori %117#0, %120 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %122 = buffer %118, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %123 = addi %121, %122 {handshake.bb = 3 : ui32, handshake.name = "addi16"} : <i32>
    %124 = buffer %44#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %125 = addi %124, %56 {handshake.bb = 3 : ui32, handshake.name = "addi17"} : <i32>
    %126:2 = fork [2] %125 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %127 = cmpi ne, %126#1, %51#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %128:6 = fork [6] %127 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %128#5, %123 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %trueResult_16, %falseResult_17 = cond_br %128#4, %126#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_17 {handshake.name = "sink5"} : <i32>
    %129 = buffer %47, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i3>
    %trueResult_18, %falseResult_19 = cond_br %128#0, %129 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i3>
    %trueResult_20, %falseResult_21 = cond_br %128#3, %51#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink6"} : <i32>
    %130 = buffer %53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %131 = buffer %130, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %128#2, %131 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %132 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <>
    %trueResult_24, %falseResult_25 = cond_br %128#1, %132 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <>
    %133 = source {handshake.bb = 4 : ui32, handshake.name = "source13"} : <>
    %134 = constant %133 {handshake.bb = 4 : ui32, handshake.name = "constant27", value = 8 : i32} : <>, <i32>
    %135 = addi %falseResult_23, %134 {handshake.bb = 4 : ui32, handshake.name = "addi18"} : <i32>
    %136:2 = fork [2] %falseResult_15 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i32>
    %137 = mux %142#1 [%22#0, %136#1] {handshake.bb = 5 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %138 = mux %142#2 [%trueResult_6, %136#0] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %139 = mux %142#3 [%22#1, %135] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %140 = mux %142#0 [%trueResult_8, %falseResult_19] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i3>, <i3>] to <i3>
    %141:2 = fork [2] %140 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i3>
    %result_26, %index_27 = control_merge [%trueResult_10, %falseResult_25]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %142:4 = fork [4] %index_27 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i1>
    %143:3 = fork [3] %result_26 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <>
    %144 = constant %143#0 {handshake.bb = 5 : ui32, handshake.name = "constant4", value = 0 : i3} : <>, <i3>
    %145 = cmpi ne, %141#1, %144 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i3>
    %146:6 = fork [6] %145 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %146#1, %138 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink8"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %146#2, %139 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_31 {handshake.name = "sink9"} : <i32>
    %147 = constant %143#1 {handshake.bb = 5 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %trueResult_32, %falseResult_33 = cond_br %146#5, %147 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i1>
    sink %falseResult_33 {handshake.name = "sink10"} : <i1>
    %148 = extui %trueResult_32 {handshake.bb = 5 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %trueResult_34, %falseResult_35 = cond_br %146#0, %141#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i3>
    sink %falseResult_35 {handshake.name = "sink11"} : <i3>
    %trueResult_36, %falseResult_37 = cond_br %146#3, %143#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <>
    %trueResult_38, %falseResult_39 = cond_br %146#4, %137 {handshake.bb = 5 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink12"} : <i32>
    %149 = mux %163#1 [%trueResult_28, %trueResult_42] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %150 = buffer %149, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer28"} : <i32>
    %151 = buffer %150, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer29"} : <i32>
    %152:2 = fork [2] %151 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i32>
    %153 = mux %163#2 [%trueResult_30, %trueResult_44] {handshake.bb = 6 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %154 = buffer %153, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer30"} : <i32>
    %155 = buffer %154, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer31"} : <i32>
    %156:2 = fork [2] %155 {handshake.bb = 6 : ui32, handshake.name = "fork32"} : <i32>
    %157 = mux %163#3 [%148, %trueResult_46] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %158 = mux %163#0 [%trueResult_34, %trueResult_48] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i3>, <i3>] to <i3>
    %159 = buffer %158, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer34"} : <i3>
    %160 = buffer %159, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer35"} : <i3>
    %161:2 = fork [2] %160 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i3>
    %162 = extui %161#1 {handshake.bb = 6 : ui32, handshake.name = "extui4"} : <i3> to <i32>
    %result_40, %index_41 = control_merge [%trueResult_36, %trueResult_50]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %163:4 = fork [4] %index_41 {handshake.bb = 6 : ui32, handshake.name = "fork34"} : <i1>
    %164 = source {handshake.bb = 6 : ui32, handshake.name = "source14"} : <>
    %165 = constant %164 {handshake.bb = 6 : ui32, handshake.name = "constant29", value = 1 : i32} : <>, <i32>
    %166:2 = fork [2] %165 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i32>
    %167 = source {handshake.bb = 6 : ui32, handshake.name = "source15"} : <>
    %168 = constant %167 {handshake.bb = 6 : ui32, handshake.name = "constant30", value = 7 : i32} : <>, <i32>
    %169 = shli %152#1, %168 {handshake.bb = 6 : ui32, handshake.name = "shli9"} : <i32>
    %170 = xori %152#0, %169 {handshake.bb = 6 : ui32, handshake.name = "xori8"} : <i32>
    %171 = addi %170, %156#1 {handshake.bb = 6 : ui32, handshake.name = "addi19"} : <i32>
    %172 = addi %156#0, %166#1 {handshake.bb = 6 : ui32, handshake.name = "addi20"} : <i32>
    %173 = buffer %157, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer32"} : <i32>
    %174 = buffer %173, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer33"} : <i32>
    %175 = addi %174, %166#0 {handshake.bb = 6 : ui32, handshake.name = "addi21"} : <i32>
    %176:2 = fork [2] %175 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i32>
    %177 = cmpi ne, %176#1, %162 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %178:5 = fork [5] %177 {handshake.bb = 6 : ui32, handshake.name = "fork37"} : <i1>
    %trueResult_42, %falseResult_43 = cond_br %178#4, %171 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_44, %falseResult_45 = cond_br %178#3, %172 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_45 {handshake.name = "sink13"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %178#2, %176#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %falseResult_47 {handshake.name = "sink14"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %178#0, %161#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i3>
    sink %falseResult_49 {handshake.name = "sink15"} : <i3>
    %179 = buffer %result_40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer36"} : <>
    %trueResult_50, %falseResult_51 = cond_br %178#1, %179 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %180 = mux %index_53 [%falseResult, %falseResult_39, %falseResult_43] {handshake.bb = 7 : ui32, handshake.name = "mux13"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %181:2 = fork [2] %180 {handshake.bb = 7 : ui32, handshake.name = "fork38"} : <i32>
    %182 = trunci %181#0 {handshake.bb = 7 : ui32, handshake.name = "trunci1"} : <i32> to <i8>
    %183 = constant %184 {handshake.bb = 7 : ui32, handshake.name = "constant6", value = -1 : i8} : <>, <i8>
    %result_52, %index_53 = control_merge [%falseResult_3, %falseResult_37, %falseResult_51]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    %184 = source {handshake.bb = 7 : ui32, handshake.name = "source16"} : <>
    %185 = source {handshake.bb = 7 : ui32, handshake.name = "source17"} : <>
    %186 = buffer %182, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer37"} : <i8>
    %187 = andi %186, %183 {handshake.bb = 7 : ui32, handshake.name = "andi1"} : <i8>
    %188:2 = fork [2] %187 {handshake.bb = 7 : ui32, handshake.name = "fork39"} : <i8>
    %189 = constant %185 {handshake.bb = 7 : ui32, handshake.name = "constant7", value = 0 : i8} : <>, <i8>
    %190 = cmpi ugt, %188#1, %189 {handshake.bb = 7 : ui32, handshake.name = "cmpi5"} : <i8>
    %191:3 = fork [3] %190 {handshake.bb = 7 : ui32, handshake.name = "fork40"} : <i1>
    %trueResult_54, %falseResult_55 = cond_br %191#1, %181#1 {handshake.bb = 7 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    %trueResult_56, %falseResult_57 = cond_br %191#0, %188#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br36"} : <i1>, <i8>
    sink %falseResult_57 {handshake.name = "sink16"} : <i8>
    %trueResult_58, %falseResult_59 = cond_br %191#2, %result_52 {handshake.bb = 7 : ui32, handshake.name = "cond_br37"} : <i1>, <>
    %192 = buffer %trueResult_54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer38"} : <i32>
    %193:3 = fork [3] %trueResult_56 {handshake.bb = 8 : ui32, handshake.name = "fork41"} : <i8>
    %194 = extui %193#2 {handshake.bb = 8 : ui32, handshake.name = "extui5"} : <i8> to <i10>
    %195 = constant %201 {handshake.bb = 8 : ui32, handshake.name = "constant8", value = -1 : i10} : <>, <i10>
    %196 = trunci %193#0 {handshake.bb = 8 : ui32, handshake.name = "trunci2"} : <i8> to <i3>
    %197 = constant %200#1 {handshake.bb = 8 : ui32, handshake.name = "constant9", value = -1 : i3} : <>, <i3>
    %198:2 = fork [2] %trueResult_58 {handshake.bb = 8 : ui32, handshake.name = "fork42"} : <>
    %199 = source {handshake.bb = 8 : ui32, handshake.name = "source18"} : <>
    %200:2 = fork [2] %199 {handshake.bb = 8 : ui32, handshake.name = "fork43"} : <>
    %201 = source {handshake.bb = 8 : ui32, handshake.name = "source19"} : <>
    %202 = addi %194, %195 {handshake.bb = 8 : ui32, handshake.name = "addi22"} : <i10>
    %203 = andi %196, %197 {handshake.bb = 8 : ui32, handshake.name = "andi2"} : <i3>
    %204 = constant %200#0 {handshake.bb = 8 : ui32, handshake.name = "constant10", value = 7 : i10} : <>, <i10>
    %205 = cmpi ult, %202, %204 {handshake.bb = 8 : ui32, handshake.name = "cmpi6"} : <i10>
    %206:5 = fork [5] %205 {handshake.bb = 8 : ui32, handshake.name = "fork44"} : <i1>
    %207 = constant %198#0 {handshake.bb = 8 : ui32, handshake.name = "constant11", value = false} : <>, <i1>
    %trueResult_60, %falseResult_61 = cond_br %206#3, %207 {handshake.bb = 8 : ui32, handshake.name = "cond_br38"} : <i1>, <i1>
    sink %falseResult_61 {handshake.name = "sink18"} : <i1>
    %208 = extui %trueResult_60 {handshake.bb = 8 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %trueResult_62, %falseResult_63 = cond_br %206#1, %192 {handshake.bb = 8 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %trueResult_64, %falseResult_65 = cond_br %206#4, %203 {handshake.bb = 8 : ui32, handshake.name = "cond_br40"} : <i1>, <i3>
    %trueResult_66, %falseResult_67 = cond_br %206#2, %198#1 {handshake.bb = 8 : ui32, handshake.name = "cond_br41"} : <i1>, <>
    %trueResult_68, %falseResult_69 = cond_br %206#0, %193#1 {handshake.bb = 8 : ui32, handshake.name = "cond_br42"} : <i1>, <i8>
    sink %trueResult_68 {handshake.name = "sink19"} : <i8>
    %209 = extui %falseResult_69 {handshake.bb = 9 : ui32, handshake.name = "extui7"} : <i8> to <i9>
    %210:2 = fork [2] %falseResult_65 {handshake.bb = 9 : ui32, handshake.name = "fork45"} : <i3>
    %211 = extui %210#0 {handshake.bb = 9 : ui32, handshake.name = "extui8"} : <i3> to <i9>
    %212:2 = fork [2] %falseResult_67 {handshake.bb = 9 : ui32, handshake.name = "fork46"} : <>
    %213 = subi %209, %211 {handshake.bb = 9 : ui32, handshake.name = "subi1"} : <i9>
    %214 = constant %212#0 {handshake.bb = 9 : ui32, handshake.name = "constant12", value = false} : <>, <i1>
    %215 = extui %214 {handshake.bb = 9 : ui32, handshake.name = "extui9"} : <i1> to <i32>
    %216 = mux %226#2 [%215, %trueResult_72] {handshake.bb = 10 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %217 = mux %226#3 [%falseResult_63, %trueResult_74] {handshake.bb = 10 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %218 = buffer %217, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer41"} : <i32>
    %219:2 = fork [2] %218 {handshake.bb = 10 : ui32, handshake.name = "fork47"} : <i32>
    %220 = mux %226#1 [%210#1, %trueResult_76] {handshake.bb = 10 : ui32, handshake.name = "mux16"} : <i1>, [<i3>, <i3>] to <i3>
    %221 = mux %226#0 [%213, %trueResult_78] {handshake.bb = 10 : ui32, handshake.name = "mux17"} : <i1>, [<i9>, <i9>] to <i9>
    %222 = buffer %221, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer46"} : <i9>
    %223 = buffer %222, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer47"} : <i9>
    %224:2 = fork [2] %223 {handshake.bb = 10 : ui32, handshake.name = "fork48"} : <i9>
    %225 = extsi %224#1 {handshake.bb = 10 : ui32, handshake.name = "extsi0"} : <i9> to <i32>
    %result_70, %index_71 = control_merge [%212#1, %trueResult_80]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %226:4 = fork [4] %index_71 {handshake.bb = 10 : ui32, handshake.name = "fork49"} : <i1>
    %227 = source {handshake.bb = 10 : ui32, handshake.name = "source20"} : <>
    %228 = constant %227 {handshake.bb = 10 : ui32, handshake.name = "constant37", value = 40503 : i32} : <>, <i32>
    %229:8 = fork [8] %228 {handshake.bb = 10 : ui32, handshake.name = "fork50"} : <i32>
    %230 = source {handshake.bb = 10 : ui32, handshake.name = "source21"} : <>
    %231 = constant %230 {handshake.bb = 10 : ui32, handshake.name = "constant38", value = 8 : i32} : <>, <i32>
    %232 = source {handshake.bb = 10 : ui32, handshake.name = "source22"} : <>
    %233 = constant %232 {handshake.bb = 10 : ui32, handshake.name = "constant39", value = 3 : i32} : <>, <i32>
    %234:8 = fork [8] %233 {handshake.bb = 10 : ui32, handshake.name = "fork51"} : <i32>
    %235 = buffer %219#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer43"} : <i32>
    %236 = shrui %235, %234#7 {handshake.bb = 10 : ui32, handshake.name = "shrui1"} : <i32>
    %237 = buffer %219#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer42"} : <i32>
    %238 = xori %237, %236 {handshake.bb = 10 : ui32, handshake.name = "xori9"} : <i32>
    %239 = addi %238, %229#7 {handshake.bb = 10 : ui32, handshake.name = "addi23"} : <i32>
    %240:2 = fork [2] %239 {handshake.bb = 10 : ui32, handshake.name = "fork52"} : <i32>
    %241 = shrui %240#1, %234#6 {handshake.bb = 10 : ui32, handshake.name = "shrui2"} : <i32>
    %242 = xori %240#0, %241 {handshake.bb = 10 : ui32, handshake.name = "xori10"} : <i32>
    %243 = addi %242, %229#6 {handshake.bb = 10 : ui32, handshake.name = "addi24"} : <i32>
    %244:2 = fork [2] %243 {handshake.bb = 10 : ui32, handshake.name = "fork53"} : <i32>
    %245 = shrui %244#1, %234#5 {handshake.bb = 10 : ui32, handshake.name = "shrui3"} : <i32>
    %246 = xori %244#0, %245 {handshake.bb = 10 : ui32, handshake.name = "xori11"} : <i32>
    %247 = addi %246, %229#5 {handshake.bb = 10 : ui32, handshake.name = "addi25"} : <i32>
    %248:2 = fork [2] %247 {handshake.bb = 10 : ui32, handshake.name = "fork54"} : <i32>
    %249 = shrui %248#1, %234#4 {handshake.bb = 10 : ui32, handshake.name = "shrui4"} : <i32>
    %250 = xori %248#0, %249 {handshake.bb = 10 : ui32, handshake.name = "xori12"} : <i32>
    %251 = addi %250, %229#4 {handshake.bb = 10 : ui32, handshake.name = "addi26"} : <i32>
    %252:2 = fork [2] %251 {handshake.bb = 10 : ui32, handshake.name = "fork55"} : <i32>
    %253 = shrui %252#1, %234#3 {handshake.bb = 10 : ui32, handshake.name = "shrui5"} : <i32>
    %254 = xori %252#0, %253 {handshake.bb = 10 : ui32, handshake.name = "xori13"} : <i32>
    %255 = buffer %229#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer52"} : <i32>
    %256 = addi %254, %255 {handshake.bb = 10 : ui32, handshake.name = "addi27"} : <i32>
    %257 = buffer %256, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer56"} : <i32>
    %258:2 = fork [2] %257 {handshake.bb = 10 : ui32, handshake.name = "fork56"} : <i32>
    %259 = buffer %234#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer55"} : <i32>
    %260 = shrui %258#1, %259 {handshake.bb = 10 : ui32, handshake.name = "shrui6"} : <i32>
    %261 = xori %258#0, %260 {handshake.bb = 10 : ui32, handshake.name = "xori14"} : <i32>
    %262 = buffer %229#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer51"} : <i32>
    %263 = addi %261, %262 {handshake.bb = 10 : ui32, handshake.name = "addi28"} : <i32>
    %264:2 = fork [2] %263 {handshake.bb = 10 : ui32, handshake.name = "fork57"} : <i32>
    %265 = buffer %234#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer54"} : <i32>
    %266 = shrui %264#1, %265 {handshake.bb = 10 : ui32, handshake.name = "shrui7"} : <i32>
    %267 = xori %264#0, %266 {handshake.bb = 10 : ui32, handshake.name = "xori15"} : <i32>
    %268 = buffer %229#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer50"} : <i32>
    %269 = addi %267, %268 {handshake.bb = 10 : ui32, handshake.name = "addi29"} : <i32>
    %270:2 = fork [2] %269 {handshake.bb = 10 : ui32, handshake.name = "fork58"} : <i32>
    %271 = buffer %234#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer53"} : <i32>
    %272 = shrui %270#1, %271 {handshake.bb = 10 : ui32, handshake.name = "shrui8"} : <i32>
    %273 = xori %270#0, %272 {handshake.bb = 10 : ui32, handshake.name = "xori16"} : <i32>
    %274 = buffer %229#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer49"} : <i32>
    %275 = addi %273, %274 {handshake.bb = 10 : ui32, handshake.name = "addi30"} : <i32>
    %276 = buffer %216, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer39"} : <i32>
    %277 = buffer %276, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer40"} : <i32>
    %278 = addi %277, %231 {handshake.bb = 10 : ui32, handshake.name = "addi31"} : <i32>
    %279:2 = fork [2] %278 {handshake.bb = 10 : ui32, handshake.name = "fork59"} : <i32>
    %280 = cmpi ne, %279#1, %225 {handshake.bb = 10 : ui32, handshake.name = "cmpi7"} : <i32>
    %281:5 = fork [5] %280 {handshake.bb = 10 : ui32, handshake.name = "fork60"} : <i1>
    %282 = buffer %279#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer57"} : <i32>
    %trueResult_72, %falseResult_73 = cond_br %281#4, %282 {handshake.bb = 10 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    sink %falseResult_73 {handshake.name = "sink21"} : <i32>
    %trueResult_74, %falseResult_75 = cond_br %281#3, %275 {handshake.bb = 10 : ui32, handshake.name = "cond_br44"} : <i1>, <i32>
    %283:2 = fork [2] %falseResult_75 {handshake.bb = 10 : ui32, handshake.name = "fork61"} : <i32>
    %284 = buffer %220, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer44"} : <i3>
    %285 = buffer %284, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer45"} : <i3>
    %trueResult_76, %falseResult_77 = cond_br %281#1, %285 {handshake.bb = 10 : ui32, handshake.name = "cond_br45"} : <i1>, <i3>
    %trueResult_78, %falseResult_79 = cond_br %281#0, %224#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br46"} : <i1>, <i9>
    sink %falseResult_79 {handshake.name = "sink22"} : <i9>
    %286 = buffer %result_70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer48"} : <>
    %trueResult_80, %falseResult_81 = cond_br %281#2, %286 {handshake.bb = 10 : ui32, handshake.name = "cond_br47"} : <i1>, <>
    %287 = mux %291#1 [%208, %283#1] {handshake.bb = 11 : ui32, handshake.name = "mux18"} : <i1>, [<i32>, <i32>] to <i32>
    %288 = mux %291#2 [%trueResult_62, %283#0] {handshake.bb = 11 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %289 = mux %291#0 [%trueResult_64, %falseResult_77] {handshake.bb = 11 : ui32, handshake.name = "mux20"} : <i1>, [<i3>, <i3>] to <i3>
    %290:2 = fork [2] %289 {handshake.bb = 11 : ui32, handshake.name = "fork62"} : <i3>
    %result_82, %index_83 = control_merge [%trueResult_66, %falseResult_81]  {handshake.bb = 11 : ui32, handshake.name = "control_merge10"} : [<>, <>] to <>, <i1>
    %291:3 = fork [3] %index_83 {handshake.bb = 11 : ui32, handshake.name = "fork63"} : <i1>
    %292:3 = fork [3] %result_82 {handshake.bb = 11 : ui32, handshake.name = "fork64"} : <>
    %293 = constant %292#0 {handshake.bb = 11 : ui32, handshake.name = "constant44", value = 0 : i3} : <>, <i3>
    %294 = cmpi ne, %290#1, %293 {handshake.bb = 11 : ui32, handshake.name = "cmpi8"} : <i3>
    %295 = buffer %294, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer58"} : <i1>
    %296:5 = fork [5] %295 {handshake.bb = 11 : ui32, handshake.name = "fork65"} : <i1>
    %trueResult_84, %falseResult_85 = cond_br %296#1, %288 {handshake.bb = 11 : ui32, handshake.name = "cond_br48"} : <i1>, <i32>
    sink %falseResult_85 {handshake.name = "sink23"} : <i32>
    %297 = constant %292#1 {handshake.bb = 11 : ui32, handshake.name = "constant45", value = false} : <>, <i1>
    %trueResult_86, %falseResult_87 = cond_br %296#4, %297 {handshake.bb = 11 : ui32, handshake.name = "cond_br49"} : <i1>, <i1>
    sink %falseResult_87 {handshake.name = "sink24"} : <i1>
    %298 = extui %trueResult_86 {handshake.bb = 11 : ui32, handshake.name = "extui10"} : <i1> to <i32>
    %trueResult_88, %falseResult_89 = cond_br %296#0, %290#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br50"} : <i1>, <i3>
    sink %falseResult_89 {handshake.name = "sink25"} : <i3>
    %trueResult_90, %falseResult_91 = cond_br %296#2, %292#2 {handshake.bb = 11 : ui32, handshake.name = "cond_br51"} : <i1>, <>
    %trueResult_92, %falseResult_93 = cond_br %296#3, %287 {handshake.bb = 11 : ui32, handshake.name = "cond_br52"} : <i1>, <i32>
    sink %trueResult_92 {handshake.name = "sink26"} : <i32>
    %299 = mux %310#1 [%trueResult_84, %trueResult_96] {handshake.bb = 12 : ui32, handshake.name = "mux21"} : <i1>, [<i32>, <i32>] to <i32>
    %300 = buffer %299, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer59"} : <i32>
    %301:2 = fork [2] %300 {handshake.bb = 12 : ui32, handshake.name = "fork66"} : <i32>
    %302 = buffer %trueResult_98, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer64"} : <i32>
    %303 = mux %310#2 [%298, %302] {handshake.bb = 12 : ui32, handshake.name = "mux22"} : <i1>, [<i32>, <i32>] to <i32>
    %304 = buffer %trueResult_100, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer65"} : <i3>
    %305 = mux %310#0 [%trueResult_88, %304] {handshake.bb = 12 : ui32, handshake.name = "mux23"} : <i1>, [<i3>, <i3>] to <i3>
    %306 = buffer %305, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer61"} : <i3>
    %307:2 = fork [2] %306 {handshake.bb = 12 : ui32, handshake.name = "fork67"} : <i3>
    %308 = extui %307#1 {handshake.bb = 12 : ui32, handshake.name = "extui11"} : <i3> to <i32>
    %309 = buffer %trueResult_102, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer66"} : <>
    %result_94, %index_95 = control_merge [%trueResult_90, %309]  {handshake.bb = 12 : ui32, handshake.name = "control_merge11"} : [<>, <>] to <>, <i1>
    %310:3 = fork [3] %index_95 {handshake.bb = 12 : ui32, handshake.name = "fork68"} : <i1>
    %311 = source {handshake.bb = 12 : ui32, handshake.name = "source23"} : <>
    %312 = constant %311 {handshake.bb = 12 : ui32, handshake.name = "constant41", value = 40503 : i32} : <>, <i32>
    %313 = source {handshake.bb = 12 : ui32, handshake.name = "source24"} : <>
    %314 = constant %313 {handshake.bb = 12 : ui32, handshake.name = "constant42", value = 1 : i32} : <>, <i32>
    %315 = source {handshake.bb = 12 : ui32, handshake.name = "source25"} : <>
    %316 = constant %315 {handshake.bb = 12 : ui32, handshake.name = "constant43", value = 3 : i32} : <>, <i32>
    %317 = shrui %301#1, %316 {handshake.bb = 12 : ui32, handshake.name = "shrui9"} : <i32>
    %318 = xori %301#0, %317 {handshake.bb = 12 : ui32, handshake.name = "xori17"} : <i32>
    %319 = buffer %318, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer62"} : <i32>
    %320 = addi %319, %312 {handshake.bb = 12 : ui32, handshake.name = "addi32"} : <i32>
    %321 = buffer %303, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer60"} : <i32>
    %322 = addi %321, %314 {handshake.bb = 12 : ui32, handshake.name = "addi33"} : <i32>
    %323:2 = fork [2] %322 {handshake.bb = 12 : ui32, handshake.name = "fork69"} : <i32>
    %324 = cmpi ne, %323#1, %308 {handshake.bb = 12 : ui32, handshake.name = "cmpi9"} : <i32>
    %325:4 = fork [4] %324 {handshake.bb = 12 : ui32, handshake.name = "fork70"} : <i1>
    %326 = buffer %325#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer63"} : <i1>
    %trueResult_96, %falseResult_97 = cond_br %326, %320 {handshake.bb = 12 : ui32, handshake.name = "cond_br53"} : <i1>, <i32>
    %trueResult_98, %falseResult_99 = cond_br %325#2, %323#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br54"} : <i1>, <i32>
    sink %falseResult_99 {handshake.name = "sink27"} : <i32>
    %trueResult_100, %falseResult_101 = cond_br %325#0, %307#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br55"} : <i1>, <i3>
    sink %falseResult_101 {handshake.name = "sink28"} : <i3>
    %trueResult_102, %falseResult_103 = cond_br %325#1, %result_94 {handshake.bb = 12 : ui32, handshake.name = "cond_br56"} : <i1>, <>
    %327 = mux %index_105 [%falseResult_55, %falseResult_93, %falseResult_97] {handshake.bb = 13 : ui32, handshake.name = "mux24"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_104, %index_105 = control_merge [%falseResult_59, %falseResult_91, %falseResult_103]  {handshake.bb = 13 : ui32, handshake.name = "control_merge12"} : [<>, <>, <>] to <>, <i2>
    sink %result_104 {handshake.name = "sink29"} : <>
    end {handshake.bb = 13 : ui32, handshake.name = "end0"} %327, %0#0 : <i32>, <>
  }
}

