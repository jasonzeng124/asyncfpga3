module {
  handshake.func @twoloops(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [10 : ui32], "1" = [3 : ui32], "2" = [12 : ui32], "3" = [6 : ui32]}>, resNames = ["out0", "end"]} {
    %0:2 = fork [2] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer126"} : <i1>
    %6 = buffer %5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 0 : ui32, handshake.name = "buffer127"} : <i1>
    %7:3 = fork [3] %6 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %7#2, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %7#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink0"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %7#0, %0#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %8 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer131"} : <i32>
    %9 = buffer %8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer132"} : <i32>
    %10:3 = fork [3] %9 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %11 = trunci %10#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i2>
    %12 = constant %17#0 {handshake.bb = 1 : ui32, handshake.name = "constant1", value = -1 : i2} : <>, <i2>
    %13 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer133"} : <>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer134"} : <>
    %15:2 = fork [2] %14 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %17:2 = fork [2] %16 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %18 = constant %17#1 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 3 : i32} : <>, <i32>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %20 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = -1 : i32} : <>, <i32>
    %21 = addi %10#2, %20 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %22 = andi %11, %12 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %23 = buffer %21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer135"} : <i32>
    %24 = cmpi ult, %23, %18 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %25 = buffer %24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer137"} : <i1>
    %26 = buffer %25, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer138"} : <i1>
    %27:5 = fork [5] %26 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %28 = constant %15#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %27#1, %28 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i1>
    sink %falseResult_5 {handshake.name = "sink2"} : <i1>
    %29 = buffer %trueResult_4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer139"} : <i1>
    %30 = extui %29 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %31 = buffer %30, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer140"} : <i32>
    %32:2 = fork [2] %31 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %33 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer129"} : <i32>
    %34 = buffer %33, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer130"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %27#4, %34 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %35 = buffer %22, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer136"} : <i2>
    %trueResult_8, %falseResult_9 = cond_br %27#0, %35 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <i2>
    %trueResult_10, %falseResult_11 = cond_br %27#3, %15#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %trueResult_12, %falseResult_13 = cond_br %27#2, %10#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %36 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer143"} : <i2>
    %37:2 = fork [2] %36 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i2>
    %38 = buffer %37#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer147"} : <i2>
    %39 = extui %38 {handshake.bb = 2 : ui32, handshake.name = "extui1"} : <i2> to <i32>
    %40:2 = fork [2] %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %41 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %42 = constant %41 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 2 : i32} : <>, <i32>
    %43:2 = fork [2] %42 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %44 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %45 = constant %44 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = -4 : i32} : <>, <i32>
    %46 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer145"} : <i32>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer146"} : <i32>
    %48 = buffer %39, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer148"} : <i32>
    %49 = subi %47, %48 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer149"} : <i32>
    %51:2 = fork [2] %50 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %52 = addi %51#1, %45 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer150"} : <i32>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer151"} : <i32>
    %55 = shrui %54, %43#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %56 = shli %55, %43#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %57 = constant %40#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %58 = extui %57 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %59 = buffer %trueResult_14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer76"} : <i32>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer77"} : <i32>
    %61 = mux %78#1 [%falseResult_7, %60] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i32>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i32>
    %64:2 = fork [2] %63 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %65 = buffer %trueResult_16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer78"} : <i32>
    %66 = mux %78#2 [%58, %65] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %67 = buffer %66, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <i32>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <i32>
    %69:5 = fork [5] %68 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %70 = mux %78#0 [%37#0, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i2>, <i2>] to <i2>
    %71 = buffer %trueResult_20, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer79"} : <i32>
    %72 = mux %78#3 [%51#0, %71] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %73:2 = fork [2] %72 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %74 = buffer %trueResult_22, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer80"} : <i32>
    %75 = mux %78#4 [%56, %74] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %76 = buffer %trueResult_24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer81"} : <>
    %77 = buffer %76, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer82"} : <>
    %result, %index = control_merge [%40#1, %77]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %78:5 = fork [5] %index {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i1>
    %79 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %80 = constant %79 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 4 : i32} : <>, <i32>
    %81 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %82 = constant %81 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %83 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %84 = constant %83 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 7 : i32} : <>, <i32>
    %85:4 = fork [4] %84 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %86 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %87 = constant %86 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 2 : i32} : <>, <i32>
    %88 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %89 = constant %88 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 3 : i32} : <>, <i32>
    %90 = shli %64#1, %85#3 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %91 = xori %64#0, %90 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %92 = buffer %91, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer53"} : <i32>
    %93 = buffer %92, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer54"} : <i32>
    %94 = addi %93, %69#4 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %95 = buffer %94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer55"} : <i32>
    %96 = buffer %95, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer56"} : <i32>
    %97:2 = fork [2] %96 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %98 = addi %69#3, %82 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %99 = buffer %85#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer52"} : <i32>
    %100 = shli %97#1, %99 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %101 = xori %97#0, %100 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %102 = buffer %98, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer57"} : <i32>
    %103 = buffer %101, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer58"} : <i32>
    %104 = buffer %103, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer59"} : <i32>
    %105 = addi %104, %102 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %106 = buffer %105, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer60"} : <i32>
    %107 = buffer %106, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer61"} : <i32>
    %108:2 = fork [2] %107 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %109 = addi %69#2, %87 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %110 = buffer %85#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer51"} : <i32>
    %111 = shli %108#1, %110 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %112 = xori %108#0, %111 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %113 = buffer %109, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer62"} : <i32>
    %114 = buffer %112, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer63"} : <i32>
    %115 = buffer %114, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer64"} : <i32>
    %116 = addi %115, %113 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %117 = buffer %116, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer65"} : <i32>
    %118 = buffer %117, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer66"} : <i32>
    %119:2 = fork [2] %118 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %120 = addi %69#1, %89 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %121 = buffer %85#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer50"} : <i32>
    %122 = shli %119#1, %121 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %123 = xori %119#0, %122 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %124 = buffer %120, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer67"} : <i32>
    %125 = buffer %124, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer68"} : <i32>
    %126 = buffer %123, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer69"} : <i32>
    %127 = buffer %126, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer70"} : <i32>
    %128 = addi %127, %125 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %129 = addi %69#0, %80 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %130:2 = fork [2] %129 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %131 = buffer %73#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer47"} : <i32>
    %132 = buffer %130#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer72"} : <i32>
    %133 = cmpi ne, %132, %131 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %134 = buffer %133, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer73"} : <i1>
    %135 = buffer %134, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer74"} : <i1>
    %136:6 = fork [6] %135 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %136#5, %128 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %137 = buffer %130#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer71"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %136#4, %137 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_17 {handshake.name = "sink5"} : <i32>
    %138 = buffer %70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <i2>
    %139 = buffer %138, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer45"} : <i2>
    %140 = buffer %136#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer75"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %140, %139 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i2>
    %141 = buffer %73#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer46"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %136#3, %141 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink6"} : <i32>
    %142 = buffer %75, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer48"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %136#2, %142 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %143 = buffer %result, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer49"} : <>
    %trueResult_24, %falseResult_25 = cond_br %136#1, %143 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <>
    %144 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %145 = constant %144 {handshake.bb = 4 : ui32, handshake.name = "constant21", value = 4 : i32} : <>, <i32>
    %146 = buffer %falseResult_23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer152"} : <i32>
    %147 = addi %146, %145 {handshake.bb = 4 : ui32, handshake.name = "addi10"} : <i32>
    %148 = buffer %falseResult_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer154"} : <i32>
    %149:2 = fork [2] %148 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i32>
    %150 = buffer %147, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer153"} : <i32>
    %151 = mux %164#1 [%32#0, %149#1] {handshake.bb = 5 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %152 = buffer %trueResult_6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer141"} : <i32>
    %153 = mux %164#2 [%152, %149#0] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %154 = buffer %150, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer155"} : <i32>
    %155 = mux %164#3 [%32#1, %154] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %156 = buffer %trueResult_8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer142"} : <i2>
    %157 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer156"} : <i2>
    %158 = buffer %164#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer162"} : <i1>
    %159 = mux %158 [%156, %157] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i2>, <i2>] to <i2>
    %160 = buffer %159, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer159"} : <i2>
    %161:2 = fork [2] %160 {handshake.bb = 5 : ui32, handshake.name = "fork23"} : <i2>
    %162 = buffer %trueResult_10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer144"} : <>
    %result_26, %index_27 = control_merge [%162, %falseResult_25]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %163 = buffer %index_27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer161"} : <i1>
    %164:4 = fork [4] %163 {handshake.bb = 5 : ui32, handshake.name = "fork24"} : <i1>
    %165 = buffer %result_26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer160"} : <>
    %166:3 = fork [3] %165 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <>
    %167 = constant %166#0 {handshake.bb = 5 : ui32, handshake.name = "constant4", value = 0 : i2} : <>, <i2>
    %168 = cmpi ne, %161#1, %167 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i2>
    %169 = buffer %168, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer163"} : <i1>
    %170 = buffer %169, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer164"} : <i1>
    %171:6 = fork [6] %170 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i1>
    %172 = buffer %153, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer158"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %171#1, %172 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink8"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %171#2, %155 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_31 {handshake.name = "sink9"} : <i32>
    %173 = constant %166#1 {handshake.bb = 5 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %trueResult_32, %falseResult_33 = cond_br %171#5, %173 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i1>
    sink %falseResult_33 {handshake.name = "sink10"} : <i1>
    %174 = extui %trueResult_32 {handshake.bb = 5 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %trueResult_34, %falseResult_35 = cond_br %171#0, %161#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i2>
    sink %falseResult_35 {handshake.name = "sink11"} : <i2>
    %trueResult_36, %falseResult_37 = cond_br %171#3, %166#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <>
    %175 = buffer %151, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer157"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %171#4, %175 {handshake.bb = 5 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink12"} : <i32>
    %176 = buffer %trueResult_42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer118"} : <i32>
    %177 = buffer %176, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer119"} : <i32>
    %178 = mux %196#1 [%trueResult_28, %177] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %179 = buffer %178, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer102"} : <i32>
    %180 = buffer %179, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer103"} : <i32>
    %181:2 = fork [2] %180 {handshake.bb = 6 : ui32, handshake.name = "fork27"} : <i32>
    %182 = buffer %trueResult_44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer120"} : <i32>
    %183 = buffer %182, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer121"} : <i32>
    %184 = mux %196#2 [%trueResult_30, %183] {handshake.bb = 6 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %185 = buffer %184, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer104"} : <i32>
    %186 = buffer %185, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer105"} : <i32>
    %187:2 = fork [2] %186 {handshake.bb = 6 : ui32, handshake.name = "fork28"} : <i32>
    %188 = buffer %trueResult_46, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer122"} : <i32>
    %189 = mux %196#3 [%174, %188] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %190 = buffer %trueResult_48, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer123"} : <i2>
    %191 = mux %196#0 [%trueResult_34, %190] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i2>, <i2>] to <i2>
    %192:2 = fork [2] %191 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <i2>
    %193 = extui %192#1 {handshake.bb = 6 : ui32, handshake.name = "extui4"} : <i2> to <i32>
    %194 = buffer %trueResult_50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer124"} : <>
    %195 = buffer %194, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer125"} : <>
    %result_40, %index_41 = control_merge [%trueResult_36, %195]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %196:4 = fork [4] %index_41 {handshake.bb = 6 : ui32, handshake.name = "fork30"} : <i1>
    %197 = source {handshake.bb = 6 : ui32, handshake.name = "source11"} : <>
    %198 = constant %197 {handshake.bb = 6 : ui32, handshake.name = "constant23", value = 1 : i32} : <>, <i32>
    %199:2 = fork [2] %198 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i32>
    %200 = source {handshake.bb = 6 : ui32, handshake.name = "source12"} : <>
    %201 = constant %200 {handshake.bb = 6 : ui32, handshake.name = "constant24", value = 7 : i32} : <>, <i32>
    %202 = shli %181#1, %201 {handshake.bb = 6 : ui32, handshake.name = "shli5"} : <i32>
    %203 = xori %181#0, %202 {handshake.bb = 6 : ui32, handshake.name = "xori4"} : <i32>
    %204 = buffer %203, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer112"} : <i32>
    %205 = buffer %204, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer113"} : <i32>
    %206 = addi %205, %187#1 {handshake.bb = 6 : ui32, handshake.name = "addi11"} : <i32>
    %207 = buffer %199#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer111"} : <i32>
    %208 = addi %187#0, %207 {handshake.bb = 6 : ui32, handshake.name = "addi12"} : <i32>
    %209 = buffer %189, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer106"} : <i32>
    %210 = buffer %209, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer107"} : <i32>
    %211 = addi %210, %199#0 {handshake.bb = 6 : ui32, handshake.name = "addi13"} : <i32>
    %212:2 = fork [2] %211 {handshake.bb = 6 : ui32, handshake.name = "fork32"} : <i32>
    %213 = buffer %193, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer109"} : <i32>
    %214 = buffer %212#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer115"} : <i32>
    %215 = cmpi ne, %214, %213 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %216 = buffer %215, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer116"} : <i1>
    %217 = buffer %216, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer117"} : <i1>
    %218:5 = fork [5] %217 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i1>
    %trueResult_42, %falseResult_43 = cond_br %218#4, %206 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_44, %falseResult_45 = cond_br %218#3, %208 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_45 {handshake.name = "sink13"} : <i32>
    %219 = buffer %212#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer114"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %218#2, %219 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %falseResult_47 {handshake.name = "sink14"} : <i32>
    %220 = buffer %192#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer108"} : <i2>
    %trueResult_48, %falseResult_49 = cond_br %218#0, %220 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i2>
    sink %falseResult_49 {handshake.name = "sink15"} : <i2>
    %221 = buffer %result_40, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer110"} : <>
    %trueResult_50, %falseResult_51 = cond_br %218#1, %221 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %222 = buffer %falseResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer128"} : <i32>
    %223 = buffer %falseResult_39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer165"} : <i32>
    %224 = buffer %index_53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer170"} : <i2>
    %225 = mux %224 [%222, %223, %falseResult_43] {handshake.bb = 7 : ui32, handshake.name = "mux13"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %226 = buffer %225, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer166"} : <i32>
    %227:2 = fork [2] %226 {handshake.bb = 7 : ui32, handshake.name = "fork34"} : <i32>
    %228 = trunci %227#0 {handshake.bb = 7 : ui32, handshake.name = "trunci1"} : <i32> to <i8>
    %229 = constant %230 {handshake.bb = 7 : ui32, handshake.name = "constant6", value = -1 : i8} : <>, <i8>
    %result_52, %index_53 = control_merge [%falseResult_3, %falseResult_37, %falseResult_51]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    %230 = source {handshake.bb = 7 : ui32, handshake.name = "source13"} : <>
    %231 = source {handshake.bb = 7 : ui32, handshake.name = "source14"} : <>
    %232 = andi %228, %229 {handshake.bb = 7 : ui32, handshake.name = "andi1"} : <i8>
    %233 = buffer %232, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer171"} : <i8>
    %234:2 = fork [2] %233 {handshake.bb = 7 : ui32, handshake.name = "fork35"} : <i8>
    %235 = constant %231 {handshake.bb = 7 : ui32, handshake.name = "constant7", value = 0 : i8} : <>, <i8>
    %236 = cmpi ugt, %234#1, %235 {handshake.bb = 7 : ui32, handshake.name = "cmpi5"} : <i8>
    %237 = buffer %236, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer173"} : <i1>
    %238 = buffer %237, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer174"} : <i1>
    %239:3 = fork [3] %238 {handshake.bb = 7 : ui32, handshake.name = "fork36"} : <i1>
    %240 = buffer %227#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer167"} : <i32>
    %trueResult_54, %falseResult_55 = cond_br %239#1, %240 {handshake.bb = 7 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    %241 = buffer %234#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer172"} : <i8>
    %trueResult_56, %falseResult_57 = cond_br %239#0, %241 {handshake.bb = 7 : ui32, handshake.name = "cond_br36"} : <i1>, <i8>
    sink %falseResult_57 {handshake.name = "sink16"} : <i8>
    %242 = buffer %result_52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer168"} : <>
    %243 = buffer %242, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer169"} : <>
    %trueResult_58, %falseResult_59 = cond_br %239#2, %243 {handshake.bb = 7 : ui32, handshake.name = "cond_br37"} : <i1>, <>
    %244 = buffer %trueResult_56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer178"} : <i8>
    %245 = buffer %244, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer179"} : <i8>
    %246:3 = fork [3] %245 {handshake.bb = 8 : ui32, handshake.name = "fork37"} : <i8>
    %247 = extui %246#2 {handshake.bb = 8 : ui32, handshake.name = "extui5"} : <i8> to <i10>
    %248 = constant %256 {handshake.bb = 8 : ui32, handshake.name = "constant8", value = -1 : i10} : <>, <i10>
    %249 = trunci %246#0 {handshake.bb = 8 : ui32, handshake.name = "trunci2"} : <i8> to <i2>
    %250 = constant %255#1 {handshake.bb = 8 : ui32, handshake.name = "constant9", value = -1 : i2} : <>, <i2>
    %251 = buffer %trueResult_58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer180"} : <>
    %252 = buffer %251, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer181"} : <>
    %253:2 = fork [2] %252 {handshake.bb = 8 : ui32, handshake.name = "fork38"} : <>
    %254 = source {handshake.bb = 8 : ui32, handshake.name = "source15"} : <>
    %255:2 = fork [2] %254 {handshake.bb = 8 : ui32, handshake.name = "fork39"} : <>
    %256 = source {handshake.bb = 8 : ui32, handshake.name = "source16"} : <>
    %257 = addi %247, %248 {handshake.bb = 8 : ui32, handshake.name = "addi14"} : <i10>
    %258 = andi %249, %250 {handshake.bb = 8 : ui32, handshake.name = "andi2"} : <i2>
    %259 = constant %255#0 {handshake.bb = 8 : ui32, handshake.name = "constant38", value = 3 : i10} : <>, <i10>
    %260 = buffer %257, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer182"} : <i10>
    %261 = cmpi ult, %260, %259 {handshake.bb = 8 : ui32, handshake.name = "cmpi6"} : <i10>
    %262 = buffer %261, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer184"} : <i1>
    %263 = buffer %262, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer185"} : <i1>
    %264:5 = fork [5] %263 {handshake.bb = 8 : ui32, handshake.name = "fork40"} : <i1>
    %265 = constant %253#0 {handshake.bb = 8 : ui32, handshake.name = "constant39", value = false} : <>, <i1>
    %trueResult_60, %falseResult_61 = cond_br %264#3, %265 {handshake.bb = 8 : ui32, handshake.name = "cond_br38"} : <i1>, <i1>
    sink %falseResult_61 {handshake.name = "sink18"} : <i1>
    %266 = extui %trueResult_60 {handshake.bb = 8 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %267 = buffer %trueResult_54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer176"} : <i32>
    %268 = buffer %267, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer177"} : <i32>
    %trueResult_62, %falseResult_63 = cond_br %264#1, %268 {handshake.bb = 8 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %269 = buffer %258, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer183"} : <i2>
    %trueResult_64, %falseResult_65 = cond_br %264#4, %269 {handshake.bb = 8 : ui32, handshake.name = "cond_br40"} : <i1>, <i2>
    %trueResult_66, %falseResult_67 = cond_br %264#2, %253#1 {handshake.bb = 8 : ui32, handshake.name = "cond_br41"} : <i1>, <>
    %trueResult_68, %falseResult_69 = cond_br %264#0, %246#1 {handshake.bb = 8 : ui32, handshake.name = "cond_br42"} : <i1>, <i8>
    sink %trueResult_68 {handshake.name = "sink19"} : <i8>
    %270 = buffer %falseResult_69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer191"} : <i8>
    %271 = extui %270 {handshake.bb = 9 : ui32, handshake.name = "extui7"} : <i8> to <i9>
    %272 = buffer %falseResult_65, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer189"} : <i2>
    %273:2 = fork [2] %272 {handshake.bb = 9 : ui32, handshake.name = "fork41"} : <i2>
    %274 = buffer %273#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer193"} : <i2>
    %275 = extui %274 {handshake.bb = 9 : ui32, handshake.name = "extui8"} : <i2> to <i9>
    %276:2 = fork [2] %falseResult_67 {handshake.bb = 9 : ui32, handshake.name = "fork42"} : <>
    %277 = buffer %271, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer192"} : <i9>
    %278 = subi %277, %275 {handshake.bb = 9 : ui32, handshake.name = "subi1"} : <i9>
    %279 = constant %276#0 {handshake.bb = 9 : ui32, handshake.name = "constant40", value = false} : <>, <i1>
    %280 = extui %279 {handshake.bb = 9 : ui32, handshake.name = "extui9"} : <i1> to <i32>
    %281 = buffer %trueResult_72, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer34"} : <i32>
    %282 = mux %297#2 [%280, %281] {handshake.bb = 10 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %283 = buffer %trueResult_74, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer35"} : <i32>
    %284 = buffer %283, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer36"} : <i32>
    %285 = mux %297#3 [%falseResult_63, %284] {handshake.bb = 10 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %286 = buffer %285, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer2"} : <i32>
    %287 = buffer %286, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer3"} : <i32>
    %288:2 = fork [2] %287 {handshake.bb = 10 : ui32, handshake.name = "fork43"} : <i32>
    %289 = mux %297#1 [%273#1, %trueResult_76] {handshake.bb = 10 : ui32, handshake.name = "mux16"} : <i1>, [<i2>, <i2>] to <i2>
    %290 = buffer %trueResult_78, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer37"} : <i9>
    %291 = mux %297#0 [%278, %290] {handshake.bb = 10 : ui32, handshake.name = "mux17"} : <i1>, [<i9>, <i9>] to <i9>
    %292:2 = fork [2] %291 {handshake.bb = 10 : ui32, handshake.name = "fork44"} : <i9>
    %293 = buffer %292#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer7"} : <i9>
    %294 = extsi %293 {handshake.bb = 10 : ui32, handshake.name = "extsi0"} : <i9> to <i32>
    %295 = buffer %trueResult_80, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer38"} : <>
    %296 = buffer %295, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer39"} : <>
    %result_70, %index_71 = control_merge [%276#1, %296]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %297:4 = fork [4] %index_71 {handshake.bb = 10 : ui32, handshake.name = "fork45"} : <i1>
    %298 = source {handshake.bb = 10 : ui32, handshake.name = "source17"} : <>
    %299 = constant %298 {handshake.bb = 10 : ui32, handshake.name = "constant31", value = 40503 : i32} : <>, <i32>
    %300:4 = fork [4] %299 {handshake.bb = 10 : ui32, handshake.name = "fork46"} : <i32>
    %301 = source {handshake.bb = 10 : ui32, handshake.name = "source18"} : <>
    %302 = constant %301 {handshake.bb = 10 : ui32, handshake.name = "constant32", value = 4 : i32} : <>, <i32>
    %303 = source {handshake.bb = 10 : ui32, handshake.name = "source19"} : <>
    %304 = constant %303 {handshake.bb = 10 : ui32, handshake.name = "constant33", value = 3 : i32} : <>, <i32>
    %305:4 = fork [4] %304 {handshake.bb = 10 : ui32, handshake.name = "fork47"} : <i32>
    %306 = shrui %288#1, %305#3 {handshake.bb = 10 : ui32, handshake.name = "shrui1"} : <i32>
    %307 = xori %288#0, %306 {handshake.bb = 10 : ui32, handshake.name = "xori5"} : <i32>
    %308 = buffer %307, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer15"} : <i32>
    %309 = buffer %308, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer16"} : <i32>
    %310 = addi %309, %300#3 {handshake.bb = 10 : ui32, handshake.name = "addi15"} : <i32>
    %311 = buffer %310, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer17"} : <i32>
    %312 = buffer %311, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer18"} : <i32>
    %313:2 = fork [2] %312 {handshake.bb = 10 : ui32, handshake.name = "fork48"} : <i32>
    %314 = buffer %305#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer14"} : <i32>
    %315 = shrui %313#1, %314 {handshake.bb = 10 : ui32, handshake.name = "shrui2"} : <i32>
    %316 = xori %313#0, %315 {handshake.bb = 10 : ui32, handshake.name = "xori6"} : <i32>
    %317 = buffer %300#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer11"} : <i32>
    %318 = buffer %316, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer19"} : <i32>
    %319 = buffer %318, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer20"} : <i32>
    %320 = addi %319, %317 {handshake.bb = 10 : ui32, handshake.name = "addi16"} : <i32>
    %321 = buffer %320, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer21"} : <i32>
    %322 = buffer %321, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer22"} : <i32>
    %323:2 = fork [2] %322 {handshake.bb = 10 : ui32, handshake.name = "fork49"} : <i32>
    %324 = buffer %305#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer13"} : <i32>
    %325 = shrui %323#1, %324 {handshake.bb = 10 : ui32, handshake.name = "shrui3"} : <i32>
    %326 = xori %323#0, %325 {handshake.bb = 10 : ui32, handshake.name = "xori7"} : <i32>
    %327 = buffer %300#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer10"} : <i32>
    %328 = buffer %326, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer23"} : <i32>
    %329 = buffer %328, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer24"} : <i32>
    %330 = addi %329, %327 {handshake.bb = 10 : ui32, handshake.name = "addi17"} : <i32>
    %331 = buffer %330, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer25"} : <i32>
    %332 = buffer %331, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer26"} : <i32>
    %333:2 = fork [2] %332 {handshake.bb = 10 : ui32, handshake.name = "fork50"} : <i32>
    %334 = buffer %305#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer12"} : <i32>
    %335 = shrui %333#1, %334 {handshake.bb = 10 : ui32, handshake.name = "shrui4"} : <i32>
    %336 = xori %333#0, %335 {handshake.bb = 10 : ui32, handshake.name = "xori8"} : <i32>
    %337 = buffer %300#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer9"} : <i32>
    %338 = buffer %336, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer27"} : <i32>
    %339 = buffer %338, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer28"} : <i32>
    %340 = addi %339, %337 {handshake.bb = 10 : ui32, handshake.name = "addi18"} : <i32>
    %341 = buffer %282, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer0"} : <i32>
    %342 = buffer %341, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer1"} : <i32>
    %343 = addi %342, %302 {handshake.bb = 10 : ui32, handshake.name = "addi19"} : <i32>
    %344:2 = fork [2] %343 {handshake.bb = 10 : ui32, handshake.name = "fork51"} : <i32>
    %345 = buffer %344#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer30"} : <i32>
    %346 = cmpi ne, %345, %294 {handshake.bb = 10 : ui32, handshake.name = "cmpi7"} : <i32>
    %347 = buffer %346, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer31"} : <i1>
    %348 = buffer %347, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer32"} : <i1>
    %349:5 = fork [5] %348 {handshake.bb = 10 : ui32, handshake.name = "fork52"} : <i1>
    %350 = buffer %344#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer29"} : <i32>
    %trueResult_72, %falseResult_73 = cond_br %349#4, %350 {handshake.bb = 10 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    sink %falseResult_73 {handshake.name = "sink21"} : <i32>
    %trueResult_74, %falseResult_75 = cond_br %349#3, %340 {handshake.bb = 10 : ui32, handshake.name = "cond_br44"} : <i1>, <i32>
    %351:2 = fork [2] %falseResult_75 {handshake.bb = 10 : ui32, handshake.name = "fork53"} : <i32>
    %352 = buffer %289, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer4"} : <i2>
    %353 = buffer %352, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer5"} : <i2>
    %354 = buffer %349#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer33"} : <i1>
    %trueResult_76, %falseResult_77 = cond_br %354, %353 {handshake.bb = 10 : ui32, handshake.name = "cond_br45"} : <i1>, <i2>
    %355 = buffer %292#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer6"} : <i9>
    %trueResult_78, %falseResult_79 = cond_br %349#0, %355 {handshake.bb = 10 : ui32, handshake.name = "cond_br46"} : <i1>, <i9>
    sink %falseResult_79 {handshake.name = "sink22"} : <i9>
    %356 = buffer %result_70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer8"} : <>
    %trueResult_80, %falseResult_81 = cond_br %349#2, %356 {handshake.bb = 10 : ui32, handshake.name = "cond_br47"} : <i1>, <>
    %357 = buffer %266, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer186"} : <i32>
    %358 = mux %368#1 [%357, %351#1] {handshake.bb = 11 : ui32, handshake.name = "mux18"} : <i1>, [<i32>, <i32>] to <i32>
    %359 = buffer %trueResult_62, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer187"} : <i32>
    %360 = mux %368#2 [%359, %351#0] {handshake.bb = 11 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %361 = buffer %trueResult_64, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer188"} : <i2>
    %362 = mux %368#0 [%361, %falseResult_77] {handshake.bb = 11 : ui32, handshake.name = "mux20"} : <i1>, [<i2>, <i2>] to <i2>
    %363 = buffer %362, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer196"} : <i2>
    %364 = buffer %363, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer197"} : <i2>
    %365:2 = fork [2] %364 {handshake.bb = 11 : ui32, handshake.name = "fork54"} : <i2>
    %366 = buffer %trueResult_66, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer190"} : <>
    %result_82, %index_83 = control_merge [%366, %falseResult_81]  {handshake.bb = 11 : ui32, handshake.name = "control_merge10"} : [<>, <>] to <>, <i1>
    %367 = buffer %index_83, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer199"} : <i1>
    %368:3 = fork [3] %367 {handshake.bb = 11 : ui32, handshake.name = "fork55"} : <i1>
    %369 = buffer %result_82, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer198"} : <>
    %370:3 = fork [3] %369 {handshake.bb = 11 : ui32, handshake.name = "fork56"} : <>
    %371 = constant %370#0 {handshake.bb = 11 : ui32, handshake.name = "constant41", value = 0 : i2} : <>, <i2>
    %372 = cmpi ne, %365#1, %371 {handshake.bb = 11 : ui32, handshake.name = "cmpi8"} : <i2>
    %373 = buffer %372, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer200"} : <i1>
    %374 = buffer %373, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer201"} : <i1>
    %375:5 = fork [5] %374 {handshake.bb = 11 : ui32, handshake.name = "fork57"} : <i1>
    %376 = buffer %360, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer195"} : <i32>
    %trueResult_84, %falseResult_85 = cond_br %375#1, %376 {handshake.bb = 11 : ui32, handshake.name = "cond_br48"} : <i1>, <i32>
    sink %falseResult_85 {handshake.name = "sink23"} : <i32>
    %377 = constant %370#1 {handshake.bb = 11 : ui32, handshake.name = "constant42", value = false} : <>, <i1>
    %trueResult_86, %falseResult_87 = cond_br %375#4, %377 {handshake.bb = 11 : ui32, handshake.name = "cond_br49"} : <i1>, <i1>
    sink %falseResult_87 {handshake.name = "sink24"} : <i1>
    %378 = extui %trueResult_86 {handshake.bb = 11 : ui32, handshake.name = "extui10"} : <i1> to <i32>
    %trueResult_88, %falseResult_89 = cond_br %375#0, %365#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br50"} : <i1>, <i2>
    sink %falseResult_89 {handshake.name = "sink25"} : <i2>
    %trueResult_90, %falseResult_91 = cond_br %375#2, %370#2 {handshake.bb = 11 : ui32, handshake.name = "cond_br51"} : <i1>, <>
    %379 = buffer %358, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer194"} : <i32>
    %trueResult_92, %falseResult_93 = cond_br %375#3, %379 {handshake.bb = 11 : ui32, handshake.name = "cond_br52"} : <i1>, <i32>
    sink %trueResult_92 {handshake.name = "sink26"} : <i32>
    %380 = buffer %trueResult_96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer96"} : <i32>
    %381 = buffer %380, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer97"} : <i32>
    %382 = mux %396#1 [%trueResult_84, %381] {handshake.bb = 12 : ui32, handshake.name = "mux21"} : <i1>, [<i32>, <i32>] to <i32>
    %383 = buffer %382, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer83"} : <i32>
    %384 = buffer %383, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer84"} : <i32>
    %385:2 = fork [2] %384 {handshake.bb = 12 : ui32, handshake.name = "fork58"} : <i32>
    %386 = buffer %trueResult_98, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer98"} : <i32>
    %387 = mux %396#2 [%378, %386] {handshake.bb = 12 : ui32, handshake.name = "mux22"} : <i1>, [<i32>, <i32>] to <i32>
    %388 = buffer %trueResult_100, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer99"} : <i2>
    %389 = mux %396#0 [%trueResult_88, %388] {handshake.bb = 12 : ui32, handshake.name = "mux23"} : <i1>, [<i2>, <i2>] to <i2>
    %390:2 = fork [2] %389 {handshake.bb = 12 : ui32, handshake.name = "fork59"} : <i2>
    %391 = buffer %390#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer87"} : <i2>
    %392 = buffer %391, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer88"} : <i2>
    %393 = extui %392 {handshake.bb = 12 : ui32, handshake.name = "extui11"} : <i2> to <i32>
    %394 = buffer %trueResult_102, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer100"} : <>
    %395 = buffer %394, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer101"} : <>
    %result_94, %index_95 = control_merge [%trueResult_90, %395]  {handshake.bb = 12 : ui32, handshake.name = "control_merge11"} : [<>, <>] to <>, <i1>
    %396:3 = fork [3] %index_95 {handshake.bb = 12 : ui32, handshake.name = "fork60"} : <i1>
    %397 = source {handshake.bb = 12 : ui32, handshake.name = "source20"} : <>
    %398 = constant %397 {handshake.bb = 12 : ui32, handshake.name = "constant35", value = 40503 : i32} : <>, <i32>
    %399 = source {handshake.bb = 12 : ui32, handshake.name = "source21"} : <>
    %400 = constant %399 {handshake.bb = 12 : ui32, handshake.name = "constant36", value = 1 : i32} : <>, <i32>
    %401 = source {handshake.bb = 12 : ui32, handshake.name = "source22"} : <>
    %402 = constant %401 {handshake.bb = 12 : ui32, handshake.name = "constant37", value = 3 : i32} : <>, <i32>
    %403 = shrui %385#1, %402 {handshake.bb = 12 : ui32, handshake.name = "shrui5"} : <i32>
    %404 = xori %385#0, %403 {handshake.bb = 12 : ui32, handshake.name = "xori9"} : <i32>
    %405 = buffer %404, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer90"} : <i32>
    %406 = buffer %405, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer91"} : <i32>
    %407 = addi %406, %398 {handshake.bb = 12 : ui32, handshake.name = "addi20"} : <i32>
    %408 = buffer %387, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer85"} : <i32>
    %409 = addi %408, %400 {handshake.bb = 12 : ui32, handshake.name = "addi21"} : <i32>
    %410 = buffer %409, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer92"} : <i32>
    %411 = buffer %410, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer93"} : <i32>
    %412:2 = fork [2] %411 {handshake.bb = 12 : ui32, handshake.name = "fork61"} : <i32>
    %413 = cmpi ne, %412#1, %393 {handshake.bb = 12 : ui32, handshake.name = "cmpi9"} : <i32>
    %414 = buffer %413, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer95"} : <i1>
    %415:4 = fork [4] %414 {handshake.bb = 12 : ui32, handshake.name = "fork62"} : <i1>
    %trueResult_96, %falseResult_97 = cond_br %415#3, %407 {handshake.bb = 12 : ui32, handshake.name = "cond_br53"} : <i1>, <i32>
    %416 = buffer %412#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer94"} : <i32>
    %trueResult_98, %falseResult_99 = cond_br %415#2, %416 {handshake.bb = 12 : ui32, handshake.name = "cond_br54"} : <i1>, <i32>
    sink %falseResult_99 {handshake.name = "sink27"} : <i32>
    %417 = buffer %390#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer86"} : <i2>
    %trueResult_100, %falseResult_101 = cond_br %415#0, %417 {handshake.bb = 12 : ui32, handshake.name = "cond_br55"} : <i1>, <i2>
    sink %falseResult_101 {handshake.name = "sink28"} : <i2>
    %418 = buffer %result_94, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer89"} : <>
    %trueResult_102, %falseResult_103 = cond_br %415#1, %418 {handshake.bb = 12 : ui32, handshake.name = "cond_br56"} : <i1>, <>
    %419 = buffer %falseResult_55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer175"} : <i32>
    %420 = buffer %falseResult_93, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer202"} : <i32>
    %421 = buffer %index_105, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer203"} : <i2>
    %422 = mux %421 [%419, %420, %falseResult_97] {handshake.bb = 13 : ui32, handshake.name = "mux24"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_104, %index_105 = control_merge [%falseResult_59, %falseResult_91, %falseResult_103]  {handshake.bb = 13 : ui32, handshake.name = "control_merge12"} : [<>, <>, <>] to <>, <i2>
    sink %result_104 {handshake.name = "sink29"} : <>
    end {handshake.bb = 13 : ui32, handshake.name = "end0"} %422, %0#0 : <i32>, <>
  }
}

