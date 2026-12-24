module {
  handshake.func @twoloops(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.14285713999999999 : f64, "1" = 1.000000e+00 : f64, "2" = 0.000000e+00 : f64, "3" = 1.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [10 : ui32], "1" = [12 : ui32], "2" = [3 : ui32], "3" = [6 : ui32]}>, resNames = ["out0", "end"]} {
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
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i1>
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
    %24:2 = fork [2] %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i3>
    %25 = extui %24#1 {handshake.bb = 2 : ui32, handshake.name = "extui1"} : <i3> to <i32>
    %26:2 = fork [2] %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %27 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %28 = constant %27 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 3 : i32} : <>, <i32>
    %29:2 = fork [2] %28 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %30 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %31 = constant %30 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = -8 : i32} : <>, <i32>
    %32 = subi %falseResult_13, %25 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i32>
    %34:2 = fork [2] %33 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %35 = addi %34#1, %31 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %36 = shrui %35, %29#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %37 = shli %36, %29#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %38 = constant %26#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %39 = extui %38 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %40 = buffer %24#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i3>
    %41 = buffer %37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i32>
    %42 = mux %57#1 [%falseResult_7, %trueResult_14] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %45:2 = fork [2] %44 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %46 = mux %57#2 [%39, %trueResult_16] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %49:9 = fork [9] %48 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %50 = buffer %trueResult_18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i3>
    %51 = mux %57#0 [%40, %50] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %52 = mux %57#3 [%34#0, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %55:2 = fork [2] %54 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %56 = mux %57#4 [%41, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%26#1, %trueResult_24]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %57:5 = fork [5] %index {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i1>
    %58 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %59 = constant %58 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 8 : i32} : <>, <i32>
    %60 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %61 = constant %60 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 6 : i32} : <>, <i32>
    %62 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %63 = constant %62 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 5 : i32} : <>, <i32>
    %64 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %65 = constant %64 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 4 : i32} : <>, <i32>
    %66 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %67 = constant %66 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = 2 : i32} : <>, <i32>
    %68 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %69 = constant %68 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 1 : i32} : <>, <i32>
    %70 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %71 = constant %70 {handshake.bb = 3 : ui32, handshake.name = "constant25", value = 3 : i32} : <>, <i32>
    %72 = source {handshake.bb = 3 : ui32, handshake.name = "source12"} : <>
    %73 = constant %72 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 7 : i32} : <>, <i32>
    %74:9 = fork [9] %73 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %75 = shli %45#1, %74#8 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %76 = xori %45#0, %75 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %77 = addi %76, %49#8 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %78:2 = fork [2] %77 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %79 = addi %49#7, %69 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %80 = shli %78#1, %74#7 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %81 = xori %78#0, %80 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %82 = addi %81, %79 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %83 = buffer %82, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %84:2 = fork [2] %83 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %85 = addi %49#6, %67 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %86 = shli %84#1, %74#6 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %87 = xori %84#0, %86 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %88 = addi %87, %85 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %89 = buffer %88, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %90:2 = fork [2] %89 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %91 = addi %49#5, %71 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %92 = shli %90#1, %74#5 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %93 = xori %90#0, %92 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %94 = addi %93, %91 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %95 = buffer %94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %96:2 = fork [2] %95 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %97 = addi %49#4, %65 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %98 = shli %96#1, %74#4 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i32>
    %99 = xori %96#0, %98 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %100 = addi %99, %97 {handshake.bb = 3 : ui32, handshake.name = "addi10"} : <i32>
    %101 = buffer %100, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %102:2 = fork [2] %101 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %103 = addi %49#3, %63 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i32>
    %104 = shli %102#1, %74#3 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i32>
    %105 = xori %102#0, %104 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %106 = addi %105, %103 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i32>
    %107:2 = fork [2] %106 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %108 = addi %49#2, %61 {handshake.bb = 3 : ui32, handshake.name = "addi13"} : <i32>
    %109 = shli %107#1, %74#2 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i32>
    %110 = xori %107#0, %109 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %111 = buffer %110, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %112 = addi %111, %108 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i32>
    %113 = buffer %112, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %114:2 = fork [2] %113 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %115 = addi %49#1, %74#1 {handshake.bb = 3 : ui32, handshake.name = "addi15"} : <i32>
    %116 = shli %114#1, %74#0 {handshake.bb = 3 : ui32, handshake.name = "shli8"} : <i32>
    %117 = xori %114#0, %116 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %118 = addi %117, %115 {handshake.bb = 3 : ui32, handshake.name = "addi16"} : <i32>
    %119 = addi %49#0, %59 {handshake.bb = 3 : ui32, handshake.name = "addi17"} : <i32>
    %120 = buffer %119, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %121:2 = fork [2] %120 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %122 = cmpi ne, %121#1, %55#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %123 = buffer %122, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i1>
    %124:6 = fork [6] %123 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i1>
    %125 = buffer %118, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %124#5, %125 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %trueResult_16, %falseResult_17 = cond_br %124#4, %121#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_17 {handshake.name = "sink5"} : <i32>
    %126 = buffer %51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i3>
    %127 = buffer %126, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i3>
    %trueResult_18, %falseResult_19 = cond_br %124#0, %127 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i3>
    %trueResult_20, %falseResult_21 = cond_br %124#3, %55#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink6"} : <i32>
    %128 = buffer %56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %129 = buffer %128, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %124#2, %129 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %130 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <>
    %trueResult_24, %falseResult_25 = cond_br %124#1, %130 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <>
    %131 = source {handshake.bb = 4 : ui32, handshake.name = "source13"} : <>
    %132 = constant %131 {handshake.bb = 4 : ui32, handshake.name = "constant27", value = 8 : i32} : <>, <i32>
    %133 = addi %falseResult_23, %132 {handshake.bb = 4 : ui32, handshake.name = "addi18"} : <i32>
    %134:2 = fork [2] %falseResult_15 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i32>
    %135 = mux %140#1 [%23#0, %134#1] {handshake.bb = 5 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %136 = mux %140#2 [%trueResult_6, %134#0] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %137 = mux %140#3 [%23#1, %133] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %138 = mux %140#0 [%trueResult_8, %falseResult_19] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i3>, <i3>] to <i3>
    %139:2 = fork [2] %138 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i3>
    %result_26, %index_27 = control_merge [%trueResult_10, %falseResult_25]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %140:4 = fork [4] %index_27 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i1>
    %141:3 = fork [3] %result_26 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <>
    %142 = constant %141#0 {handshake.bb = 5 : ui32, handshake.name = "constant4", value = 0 : i3} : <>, <i3>
    %143 = cmpi ne, %139#1, %142 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i3>
    %144:6 = fork [6] %143 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %144#1, %136 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink8"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %144#2, %137 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_31 {handshake.name = "sink9"} : <i32>
    %145 = constant %141#1 {handshake.bb = 5 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %trueResult_32, %falseResult_33 = cond_br %144#5, %145 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i1>
    sink %falseResult_33 {handshake.name = "sink10"} : <i1>
    %146 = extui %trueResult_32 {handshake.bb = 5 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %trueResult_34, %falseResult_35 = cond_br %144#0, %139#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i3>
    sink %falseResult_35 {handshake.name = "sink11"} : <i3>
    %147 = buffer %144#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer26"} : <i1>
    %trueResult_36, %falseResult_37 = cond_br %147, %141#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <>
    %trueResult_38, %falseResult_39 = cond_br %144#4, %135 {handshake.bb = 5 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink12"} : <i32>
    %148 = mux %162#1 [%trueResult_28, %trueResult_42] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %149 = buffer %148, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer27"} : <i32>
    %150 = buffer %149, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer28"} : <i32>
    %151:2 = fork [2] %150 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i32>
    %152 = mux %162#2 [%trueResult_30, %trueResult_44] {handshake.bb = 6 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %153 = buffer %152, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer29"} : <i32>
    %154 = buffer %153, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer30"} : <i32>
    %155:2 = fork [2] %154 {handshake.bb = 6 : ui32, handshake.name = "fork32"} : <i32>
    %156 = mux %162#3 [%146, %trueResult_46] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %157 = mux %162#0 [%trueResult_34, %trueResult_48] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i3>, <i3>] to <i3>
    %158 = buffer %157, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer33"} : <i3>
    %159 = buffer %158, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer34"} : <i3>
    %160:2 = fork [2] %159 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i3>
    %161 = extui %160#1 {handshake.bb = 6 : ui32, handshake.name = "extui4"} : <i3> to <i32>
    %result_40, %index_41 = control_merge [%trueResult_36, %trueResult_50]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %162:4 = fork [4] %index_41 {handshake.bb = 6 : ui32, handshake.name = "fork34"} : <i1>
    %163 = source {handshake.bb = 6 : ui32, handshake.name = "source14"} : <>
    %164 = constant %163 {handshake.bb = 6 : ui32, handshake.name = "constant29", value = 1 : i32} : <>, <i32>
    %165:2 = fork [2] %164 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i32>
    %166 = source {handshake.bb = 6 : ui32, handshake.name = "source15"} : <>
    %167 = constant %166 {handshake.bb = 6 : ui32, handshake.name = "constant30", value = 7 : i32} : <>, <i32>
    %168 = shli %151#1, %167 {handshake.bb = 6 : ui32, handshake.name = "shli9"} : <i32>
    %169 = xori %151#0, %168 {handshake.bb = 6 : ui32, handshake.name = "xori8"} : <i32>
    %170 = addi %169, %155#1 {handshake.bb = 6 : ui32, handshake.name = "addi19"} : <i32>
    %171 = addi %155#0, %165#1 {handshake.bb = 6 : ui32, handshake.name = "addi20"} : <i32>
    %172 = buffer %156, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer31"} : <i32>
    %173 = buffer %172, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer32"} : <i32>
    %174 = addi %173, %165#0 {handshake.bb = 6 : ui32, handshake.name = "addi21"} : <i32>
    %175:2 = fork [2] %174 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i32>
    %176 = cmpi ne, %175#1, %161 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %177:5 = fork [5] %176 {handshake.bb = 6 : ui32, handshake.name = "fork37"} : <i1>
    %trueResult_42, %falseResult_43 = cond_br %177#4, %170 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_44, %falseResult_45 = cond_br %177#3, %171 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_45 {handshake.name = "sink13"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %177#2, %175#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %falseResult_47 {handshake.name = "sink14"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %177#0, %160#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i3>
    sink %falseResult_49 {handshake.name = "sink15"} : <i3>
    %178 = buffer %result_40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer35"} : <>
    %trueResult_50, %falseResult_51 = cond_br %177#1, %178 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %179 = mux %index_53 [%falseResult, %falseResult_39, %falseResult_43] {handshake.bb = 7 : ui32, handshake.name = "mux13"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %180 = buffer %179, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer36"} : <i32>
    %181:2 = fork [2] %180 {handshake.bb = 7 : ui32, handshake.name = "fork38"} : <i32>
    %182 = trunci %181#0 {handshake.bb = 7 : ui32, handshake.name = "trunci1"} : <i32> to <i8>
    %183 = constant %184 {handshake.bb = 7 : ui32, handshake.name = "constant6", value = -1 : i8} : <>, <i8>
    %result_52, %index_53 = control_merge [%falseResult_3, %falseResult_37, %falseResult_51]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    %184 = source {handshake.bb = 7 : ui32, handshake.name = "source16"} : <>
    %185 = source {handshake.bb = 7 : ui32, handshake.name = "source17"} : <>
    %186 = andi %182, %183 {handshake.bb = 7 : ui32, handshake.name = "andi1"} : <i8>
    %187:2 = fork [2] %186 {handshake.bb = 7 : ui32, handshake.name = "fork39"} : <i8>
    %188 = constant %185 {handshake.bb = 7 : ui32, handshake.name = "constant7", value = 0 : i8} : <>, <i8>
    %189 = buffer %187#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer37"} : <i8>
    %190 = cmpi ugt, %189, %188 {handshake.bb = 7 : ui32, handshake.name = "cmpi5"} : <i8>
    %191:3 = fork [3] %190 {handshake.bb = 7 : ui32, handshake.name = "fork40"} : <i1>
    %trueResult_54, %falseResult_55 = cond_br %191#1, %181#1 {handshake.bb = 7 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    %trueResult_56, %falseResult_57 = cond_br %191#0, %187#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br36"} : <i1>, <i8>
    sink %falseResult_57 {handshake.name = "sink16"} : <i8>
    %trueResult_58, %falseResult_59 = cond_br %191#2, %result_52 {handshake.bb = 7 : ui32, handshake.name = "cond_br37"} : <i1>, <>
    %192:3 = fork [3] %trueResult_56 {handshake.bb = 8 : ui32, handshake.name = "fork41"} : <i8>
    %193 = buffer %192#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer38"} : <i8>
    %194 = extui %193 {handshake.bb = 8 : ui32, handshake.name = "extui5"} : <i8> to <i10>
    %195 = constant %201 {handshake.bb = 8 : ui32, handshake.name = "constant8", value = -1 : i10} : <>, <i10>
    %196 = trunci %192#0 {handshake.bb = 8 : ui32, handshake.name = "trunci2"} : <i8> to <i3>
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
    %trueResult_62, %falseResult_63 = cond_br %206#1, %trueResult_54 {handshake.bb = 8 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %209 = buffer %203, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer39"} : <i3>
    %trueResult_64, %falseResult_65 = cond_br %206#4, %209 {handshake.bb = 8 : ui32, handshake.name = "cond_br40"} : <i1>, <i3>
    %trueResult_66, %falseResult_67 = cond_br %206#2, %198#1 {handshake.bb = 8 : ui32, handshake.name = "cond_br41"} : <i1>, <>
    %trueResult_68, %falseResult_69 = cond_br %206#0, %192#1 {handshake.bb = 8 : ui32, handshake.name = "cond_br42"} : <i1>, <i8>
    sink %trueResult_68 {handshake.name = "sink19"} : <i8>
    %210 = extui %falseResult_69 {handshake.bb = 9 : ui32, handshake.name = "extui7"} : <i8> to <i9>
    %211:2 = fork [2] %falseResult_65 {handshake.bb = 9 : ui32, handshake.name = "fork45"} : <i3>
    %212 = extui %211#0 {handshake.bb = 9 : ui32, handshake.name = "extui8"} : <i3> to <i9>
    %213:2 = fork [2] %falseResult_67 {handshake.bb = 9 : ui32, handshake.name = "fork46"} : <>
    %214 = subi %210, %212 {handshake.bb = 9 : ui32, handshake.name = "subi1"} : <i9>
    %215 = constant %213#0 {handshake.bb = 9 : ui32, handshake.name = "constant12", value = false} : <>, <i1>
    %216 = extui %215 {handshake.bb = 9 : ui32, handshake.name = "extui9"} : <i1> to <i32>
    %217 = buffer %214, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer40"} : <i9>
    %218 = mux %229#2 [%216, %trueResult_72] {handshake.bb = 10 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %219 = mux %229#3 [%falseResult_63, %trueResult_74] {handshake.bb = 10 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %220 = buffer %219, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer43"} : <i32>
    %221 = buffer %220, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer44"} : <i32>
    %222:2 = fork [2] %221 {handshake.bb = 10 : ui32, handshake.name = "fork47"} : <i32>
    %223 = mux %229#1 [%211#1, %trueResult_76] {handshake.bb = 10 : ui32, handshake.name = "mux16"} : <i1>, [<i3>, <i3>] to <i3>
    %224 = mux %229#0 [%217, %trueResult_78] {handshake.bb = 10 : ui32, handshake.name = "mux17"} : <i1>, [<i9>, <i9>] to <i9>
    %225 = buffer %224, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer47"} : <i9>
    %226 = buffer %225, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer48"} : <i9>
    %227:2 = fork [2] %226 {handshake.bb = 10 : ui32, handshake.name = "fork48"} : <i9>
    %228 = extsi %227#1 {handshake.bb = 10 : ui32, handshake.name = "extsi0"} : <i9> to <i32>
    %result_70, %index_71 = control_merge [%213#1, %trueResult_80]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %229:4 = fork [4] %index_71 {handshake.bb = 10 : ui32, handshake.name = "fork49"} : <i1>
    %230 = source {handshake.bb = 10 : ui32, handshake.name = "source20"} : <>
    %231 = constant %230 {handshake.bb = 10 : ui32, handshake.name = "constant37", value = 40503 : i32} : <>, <i32>
    %232:8 = fork [8] %231 {handshake.bb = 10 : ui32, handshake.name = "fork50"} : <i32>
    %233 = source {handshake.bb = 10 : ui32, handshake.name = "source21"} : <>
    %234 = constant %233 {handshake.bb = 10 : ui32, handshake.name = "constant38", value = 8 : i32} : <>, <i32>
    %235 = source {handshake.bb = 10 : ui32, handshake.name = "source22"} : <>
    %236 = constant %235 {handshake.bb = 10 : ui32, handshake.name = "constant39", value = 3 : i32} : <>, <i32>
    %237:8 = fork [8] %236 {handshake.bb = 10 : ui32, handshake.name = "fork51"} : <i32>
    %238 = shrui %222#1, %237#7 {handshake.bb = 10 : ui32, handshake.name = "shrui1"} : <i32>
    %239 = xori %222#0, %238 {handshake.bb = 10 : ui32, handshake.name = "xori9"} : <i32>
    %240 = addi %239, %232#7 {handshake.bb = 10 : ui32, handshake.name = "addi23"} : <i32>
    %241 = buffer %240, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer66"} : <i32>
    %242:2 = fork [2] %241 {handshake.bb = 10 : ui32, handshake.name = "fork52"} : <i32>
    %243 = buffer %237#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer65"} : <i32>
    %244 = shrui %242#1, %243 {handshake.bb = 10 : ui32, handshake.name = "shrui2"} : <i32>
    %245 = xori %242#0, %244 {handshake.bb = 10 : ui32, handshake.name = "xori10"} : <i32>
    %246 = buffer %232#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer58"} : <i32>
    %247 = buffer %245, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer67"} : <i32>
    %248 = addi %247, %246 {handshake.bb = 10 : ui32, handshake.name = "addi24"} : <i32>
    %249:2 = fork [2] %248 {handshake.bb = 10 : ui32, handshake.name = "fork53"} : <i32>
    %250 = buffer %237#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer64"} : <i32>
    %251 = shrui %249#1, %250 {handshake.bb = 10 : ui32, handshake.name = "shrui3"} : <i32>
    %252 = xori %249#0, %251 {handshake.bb = 10 : ui32, handshake.name = "xori11"} : <i32>
    %253 = buffer %232#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer57"} : <i32>
    %254 = addi %252, %253 {handshake.bb = 10 : ui32, handshake.name = "addi25"} : <i32>
    %255:2 = fork [2] %254 {handshake.bb = 10 : ui32, handshake.name = "fork54"} : <i32>
    %256 = buffer %237#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer63"} : <i32>
    %257 = shrui %255#1, %256 {handshake.bb = 10 : ui32, handshake.name = "shrui4"} : <i32>
    %258 = xori %255#0, %257 {handshake.bb = 10 : ui32, handshake.name = "xori12"} : <i32>
    %259 = buffer %232#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer56"} : <i32>
    %260 = buffer %258, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer68"} : <i32>
    %261 = addi %260, %259 {handshake.bb = 10 : ui32, handshake.name = "addi26"} : <i32>
    %262:2 = fork [2] %261 {handshake.bb = 10 : ui32, handshake.name = "fork55"} : <i32>
    %263 = buffer %237#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer62"} : <i32>
    %264 = shrui %262#1, %263 {handshake.bb = 10 : ui32, handshake.name = "shrui5"} : <i32>
    %265 = xori %262#0, %264 {handshake.bb = 10 : ui32, handshake.name = "xori13"} : <i32>
    %266 = buffer %232#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer55"} : <i32>
    %267 = buffer %265, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer69"} : <i32>
    %268 = addi %267, %266 {handshake.bb = 10 : ui32, handshake.name = "addi27"} : <i32>
    %269:2 = fork [2] %268 {handshake.bb = 10 : ui32, handshake.name = "fork56"} : <i32>
    %270 = buffer %237#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer61"} : <i32>
    %271 = shrui %269#1, %270 {handshake.bb = 10 : ui32, handshake.name = "shrui6"} : <i32>
    %272 = xori %269#0, %271 {handshake.bb = 10 : ui32, handshake.name = "xori14"} : <i32>
    %273 = buffer %232#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer54"} : <i32>
    %274 = addi %272, %273 {handshake.bb = 10 : ui32, handshake.name = "addi28"} : <i32>
    %275 = buffer %274, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer70"} : <i32>
    %276:2 = fork [2] %275 {handshake.bb = 10 : ui32, handshake.name = "fork57"} : <i32>
    %277 = buffer %237#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer60"} : <i32>
    %278 = shrui %276#1, %277 {handshake.bb = 10 : ui32, handshake.name = "shrui7"} : <i32>
    %279 = xori %276#0, %278 {handshake.bb = 10 : ui32, handshake.name = "xori15"} : <i32>
    %280 = buffer %232#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer53"} : <i32>
    %281 = addi %279, %280 {handshake.bb = 10 : ui32, handshake.name = "addi29"} : <i32>
    %282:2 = fork [2] %281 {handshake.bb = 10 : ui32, handshake.name = "fork58"} : <i32>
    %283 = buffer %237#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer59"} : <i32>
    %284 = shrui %282#1, %283 {handshake.bb = 10 : ui32, handshake.name = "shrui8"} : <i32>
    %285 = xori %282#0, %284 {handshake.bb = 10 : ui32, handshake.name = "xori16"} : <i32>
    %286 = buffer %232#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer52"} : <i32>
    %287 = buffer %285, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer71"} : <i32>
    %288 = addi %287, %286 {handshake.bb = 10 : ui32, handshake.name = "addi30"} : <i32>
    %289 = buffer %218, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer41"} : <i32>
    %290 = buffer %289, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer42"} : <i32>
    %291 = addi %290, %234 {handshake.bb = 10 : ui32, handshake.name = "addi31"} : <i32>
    %292:2 = fork [2] %291 {handshake.bb = 10 : ui32, handshake.name = "fork59"} : <i32>
    %293 = buffer %228, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer50"} : <i32>
    %294 = cmpi ne, %292#1, %293 {handshake.bb = 10 : ui32, handshake.name = "cmpi7"} : <i32>
    %295:5 = fork [5] %294 {handshake.bb = 10 : ui32, handshake.name = "fork60"} : <i1>
    %trueResult_72, %falseResult_73 = cond_br %295#4, %292#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    sink %falseResult_73 {handshake.name = "sink21"} : <i32>
    %trueResult_74, %falseResult_75 = cond_br %295#3, %288 {handshake.bb = 10 : ui32, handshake.name = "cond_br44"} : <i1>, <i32>
    %296:2 = fork [2] %falseResult_75 {handshake.bb = 10 : ui32, handshake.name = "fork61"} : <i32>
    %297 = buffer %223, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer45"} : <i3>
    %298 = buffer %297, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer46"} : <i3>
    %trueResult_76, %falseResult_77 = cond_br %295#1, %298 {handshake.bb = 10 : ui32, handshake.name = "cond_br45"} : <i1>, <i3>
    %299 = buffer %227#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer49"} : <i9>
    %trueResult_78, %falseResult_79 = cond_br %295#0, %299 {handshake.bb = 10 : ui32, handshake.name = "cond_br46"} : <i1>, <i9>
    sink %falseResult_79 {handshake.name = "sink22"} : <i9>
    %300 = buffer %result_70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer51"} : <>
    %trueResult_80, %falseResult_81 = cond_br %295#2, %300 {handshake.bb = 10 : ui32, handshake.name = "cond_br47"} : <i1>, <>
    %301 = mux %306#1 [%208, %296#1] {handshake.bb = 11 : ui32, handshake.name = "mux18"} : <i1>, [<i32>, <i32>] to <i32>
    %302 = mux %306#2 [%trueResult_62, %296#0] {handshake.bb = 11 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %303 = mux %306#0 [%trueResult_64, %falseResult_77] {handshake.bb = 11 : ui32, handshake.name = "mux20"} : <i1>, [<i3>, <i3>] to <i3>
    %304 = buffer %303, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer72"} : <i3>
    %305:2 = fork [2] %304 {handshake.bb = 11 : ui32, handshake.name = "fork62"} : <i3>
    %result_82, %index_83 = control_merge [%trueResult_66, %falseResult_81]  {handshake.bb = 11 : ui32, handshake.name = "control_merge10"} : [<>, <>] to <>, <i1>
    %306:3 = fork [3] %index_83 {handshake.bb = 11 : ui32, handshake.name = "fork63"} : <i1>
    %307 = buffer %result_82, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer73"} : <>
    %308:3 = fork [3] %307 {handshake.bb = 11 : ui32, handshake.name = "fork64"} : <>
    %309 = constant %308#0 {handshake.bb = 11 : ui32, handshake.name = "constant44", value = 0 : i3} : <>, <i3>
    %310 = cmpi ne, %305#1, %309 {handshake.bb = 11 : ui32, handshake.name = "cmpi8"} : <i3>
    %311:5 = fork [5] %310 {handshake.bb = 11 : ui32, handshake.name = "fork65"} : <i1>
    %trueResult_84, %falseResult_85 = cond_br %311#1, %302 {handshake.bb = 11 : ui32, handshake.name = "cond_br48"} : <i1>, <i32>
    sink %falseResult_85 {handshake.name = "sink23"} : <i32>
    %312 = constant %308#1 {handshake.bb = 11 : ui32, handshake.name = "constant45", value = false} : <>, <i1>
    %trueResult_86, %falseResult_87 = cond_br %311#4, %312 {handshake.bb = 11 : ui32, handshake.name = "cond_br49"} : <i1>, <i1>
    sink %falseResult_87 {handshake.name = "sink24"} : <i1>
    %313 = extui %trueResult_86 {handshake.bb = 11 : ui32, handshake.name = "extui10"} : <i1> to <i32>
    %trueResult_88, %falseResult_89 = cond_br %311#0, %305#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br50"} : <i1>, <i3>
    sink %falseResult_89 {handshake.name = "sink25"} : <i3>
    %trueResult_90, %falseResult_91 = cond_br %311#2, %308#2 {handshake.bb = 11 : ui32, handshake.name = "cond_br51"} : <i1>, <>
    %trueResult_92, %falseResult_93 = cond_br %311#3, %301 {handshake.bb = 11 : ui32, handshake.name = "cond_br52"} : <i1>, <i32>
    sink %trueResult_92 {handshake.name = "sink26"} : <i32>
    %314 = mux %324#1 [%trueResult_84, %trueResult_96] {handshake.bb = 12 : ui32, handshake.name = "mux21"} : <i1>, [<i32>, <i32>] to <i32>
    %315 = buffer %314, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer74"} : <i32>
    %316 = buffer %315, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer75"} : <i32>
    %317:2 = fork [2] %316 {handshake.bb = 12 : ui32, handshake.name = "fork66"} : <i32>
    %318 = mux %324#2 [%313, %trueResult_98] {handshake.bb = 12 : ui32, handshake.name = "mux22"} : <i1>, [<i32>, <i32>] to <i32>
    %319 = mux %324#0 [%trueResult_88, %trueResult_100] {handshake.bb = 12 : ui32, handshake.name = "mux23"} : <i1>, [<i3>, <i3>] to <i3>
    %320 = buffer %319, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer78"} : <i3>
    %321 = buffer %320, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer79"} : <i3>
    %322:2 = fork [2] %321 {handshake.bb = 12 : ui32, handshake.name = "fork67"} : <i3>
    %323 = extui %322#1 {handshake.bb = 12 : ui32, handshake.name = "extui11"} : <i3> to <i32>
    %result_94, %index_95 = control_merge [%trueResult_90, %trueResult_102]  {handshake.bb = 12 : ui32, handshake.name = "control_merge11"} : [<>, <>] to <>, <i1>
    %324:3 = fork [3] %index_95 {handshake.bb = 12 : ui32, handshake.name = "fork68"} : <i1>
    %325 = source {handshake.bb = 12 : ui32, handshake.name = "source23"} : <>
    %326 = constant %325 {handshake.bb = 12 : ui32, handshake.name = "constant41", value = 40503 : i32} : <>, <i32>
    %327 = source {handshake.bb = 12 : ui32, handshake.name = "source24"} : <>
    %328 = constant %327 {handshake.bb = 12 : ui32, handshake.name = "constant42", value = 1 : i32} : <>, <i32>
    %329 = source {handshake.bb = 12 : ui32, handshake.name = "source25"} : <>
    %330 = constant %329 {handshake.bb = 12 : ui32, handshake.name = "constant43", value = 3 : i32} : <>, <i32>
    %331 = shrui %317#1, %330 {handshake.bb = 12 : ui32, handshake.name = "shrui9"} : <i32>
    %332 = xori %317#0, %331 {handshake.bb = 12 : ui32, handshake.name = "xori17"} : <i32>
    %333 = addi %332, %326 {handshake.bb = 12 : ui32, handshake.name = "addi32"} : <i32>
    %334 = buffer %318, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer76"} : <i32>
    %335 = buffer %334, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer77"} : <i32>
    %336 = addi %335, %328 {handshake.bb = 12 : ui32, handshake.name = "addi33"} : <i32>
    %337:2 = fork [2] %336 {handshake.bb = 12 : ui32, handshake.name = "fork69"} : <i32>
    %338 = cmpi ne, %337#1, %323 {handshake.bb = 12 : ui32, handshake.name = "cmpi9"} : <i32>
    %339:4 = fork [4] %338 {handshake.bb = 12 : ui32, handshake.name = "fork70"} : <i1>
    %trueResult_96, %falseResult_97 = cond_br %339#3, %333 {handshake.bb = 12 : ui32, handshake.name = "cond_br53"} : <i1>, <i32>
    %trueResult_98, %falseResult_99 = cond_br %339#2, %337#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br54"} : <i1>, <i32>
    sink %falseResult_99 {handshake.name = "sink27"} : <i32>
    %trueResult_100, %falseResult_101 = cond_br %339#0, %322#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br55"} : <i1>, <i3>
    sink %falseResult_101 {handshake.name = "sink28"} : <i3>
    %340 = buffer %result_94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer80"} : <>
    %trueResult_102, %falseResult_103 = cond_br %339#1, %340 {handshake.bb = 12 : ui32, handshake.name = "cond_br56"} : <i1>, <>
    %341 = mux %index_105 [%falseResult_55, %falseResult_93, %falseResult_97] {handshake.bb = 13 : ui32, handshake.name = "mux24"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_104, %index_105 = control_merge [%falseResult_59, %falseResult_91, %falseResult_103]  {handshake.bb = 13 : ui32, handshake.name = "control_merge12"} : [<>, <>, <>] to <>, <i2>
    sink %result_104 {handshake.name = "sink29"} : <>
    end {handshake.bb = 13 : ui32, handshake.name = "end0"} %341, %0#0 : <i32>, <>
  }
}

