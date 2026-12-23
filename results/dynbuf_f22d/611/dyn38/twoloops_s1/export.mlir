module {
  handshake.func @twoloops(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [10 : ui32], "1" = [3 : ui32], "2" = [12 : ui32], "3" = [6 : ui32]}>, resNames = ["out0", "end"]} {
    %0:2 = fork [2] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer135"} : <i1>
    %6 = buffer %5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 0 : ui32, handshake.name = "buffer136"} : <i1>
    %7:3 = fork [3] %6 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %7#2, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %7#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink0"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %7#0, %0#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %8 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer140"} : <i32>
    %9 = buffer %8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer141"} : <i32>
    %10:3 = fork [3] %9 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %11 = trunci %10#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i2>
    %12 = constant %16#0 {handshake.bb = 1 : ui32, handshake.name = "constant1", value = -1 : i2} : <>, <i2>
    %13 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer142"} : <>
    %14:2 = fork [2] %13 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %15 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %16:2 = fork [2] %15 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %17 = constant %16#1 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 3 : i32} : <>, <i32>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %19 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = -1 : i32} : <>, <i32>
    %20 = addi %10#2, %19 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %21 = andi %11, %12 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %22 = buffer %20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer143"} : <i32>
    %23 = cmpi ult, %22, %17 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %24 = buffer %23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer145"} : <i1>
    %25 = buffer %24, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer146"} : <i1>
    %26:5 = fork [5] %25 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %27 = constant %14#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %26#1, %27 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i1>
    sink %falseResult_5 {handshake.name = "sink2"} : <i1>
    %28 = buffer %trueResult_4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer147"} : <i1>
    %29 = extui %28 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer148"} : <i32>
    %31:2 = fork [2] %30 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %32 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer138"} : <i32>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer139"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %26#4, %33 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %34 = buffer %21, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer144"} : <i2>
    %trueResult_8, %falseResult_9 = cond_br %26#0, %34 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <i2>
    %trueResult_10, %falseResult_11 = cond_br %26#3, %14#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %trueResult_12, %falseResult_13 = cond_br %26#2, %10#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %35 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer152"} : <i32>
    %36 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer151"} : <i2>
    %37:2 = fork [2] %36 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i2>
    %38 = buffer %37#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer154"} : <i2>
    %39 = extui %38 {handshake.bb = 2 : ui32, handshake.name = "extui1"} : <i2> to <i32>
    %40:2 = fork [2] %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %41 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %42 = constant %41 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 2 : i32} : <>, <i32>
    %43:2 = fork [2] %42 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %44 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %45 = constant %44 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = -4 : i32} : <>, <i32>
    %46 = buffer %35, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer153"} : <i32>
    %47 = subi %46, %39 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer155"} : <i32>
    %49:2 = fork [2] %48 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %50 = addi %49#1, %45 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer156"} : <i32>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer157"} : <i32>
    %53 = shrui %52, %43#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %54 = shli %53, %43#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %55 = constant %40#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %56 = extui %55 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %57 = mux %82#1 [%falseResult_7, %trueResult_14] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer46"} : <i32>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer47"} : <i32>
    %60:2 = fork [2] %59 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %61 = buffer %trueResult_16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer84"} : <i32>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer85"} : <i32>
    %63 = mux %82#2 [%56, %62] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %64 = buffer %63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer48"} : <i32>
    %65 = buffer %64, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer49"} : <i32>
    %66:5 = fork [5] %65 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %67 = buffer %82#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer54"} : <i1>
    %68 = buffer %trueResult_18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer86"} : <i2>
    %69 = buffer %68, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer87"} : <i2>
    %70 = mux %67 [%37#0, %69] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i2>, <i2>] to <i2>
    %71 = buffer %trueResult_20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer88"} : <i32>
    %72 = buffer %71, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer89"} : <i32>
    %73 = mux %82#3 [%49#0, %72] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %74 = buffer %73, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer50"} : <i32>
    %75 = buffer %74, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer51"} : <i32>
    %76:2 = fork [2] %75 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %77 = buffer %trueResult_22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer90"} : <i32>
    %78 = buffer %77, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer91"} : <i32>
    %79 = mux %82#4 [%54, %78] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %80 = buffer %trueResult_24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer92"} : <>
    %81 = buffer %80, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer93"} : <>
    %result, %index = control_merge [%40#1, %81]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %82:5 = fork [5] %index {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i1>
    %83 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %84 = constant %83 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 4 : i32} : <>, <i32>
    %85 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %86 = constant %85 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %87 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %88 = constant %87 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 7 : i32} : <>, <i32>
    %89:4 = fork [4] %88 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %90 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %91 = constant %90 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 2 : i32} : <>, <i32>
    %92 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %93 = constant %92 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 3 : i32} : <>, <i32>
    %94 = shli %60#1, %89#3 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %95 = xori %60#0, %94 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %96 = buffer %95, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer58"} : <i32>
    %97 = buffer %96, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer59"} : <i32>
    %98 = addi %97, %66#4 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %99:2 = fork [2] %98 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %100 = addi %66#3, %86 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %101 = buffer %89#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer57"} : <i32>
    %102 = shli %99#1, %101 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %103 = buffer %99#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer60"} : <i32>
    %104 = buffer %103, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer61"} : <i32>
    %105 = buffer %102, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer64"} : <i32>
    %106 = buffer %105, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer65"} : <i32>
    %107 = xori %104, %106 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %108 = buffer %100, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer62"} : <i32>
    %109 = buffer %108, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer63"} : <i32>
    %110 = addi %107, %109 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %111 = buffer %110, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer66"} : <i32>
    %112 = buffer %111, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer67"} : <i32>
    %113:2 = fork [2] %112 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %114 = addi %66#2, %91 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %115 = buffer %89#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer56"} : <i32>
    %116 = shli %113#1, %115 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %117 = xori %113#0, %116 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %118 = buffer %114, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer68"} : <i32>
    %119 = buffer %118, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer69"} : <i32>
    %120 = buffer %117, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer70"} : <i32>
    %121 = buffer %120, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer71"} : <i32>
    %122 = addi %121, %119 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %123:2 = fork [2] %122 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %124 = addi %66#1, %93 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %125 = buffer %89#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer55"} : <i32>
    %126 = shli %123#1, %125 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %127 = buffer %123#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer72"} : <i32>
    %128 = buffer %127, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer73"} : <i32>
    %129 = buffer %126, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer76"} : <i32>
    %130 = buffer %129, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer77"} : <i32>
    %131 = xori %128, %130 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %132 = buffer %124, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer74"} : <i32>
    %133 = buffer %132, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer75"} : <i32>
    %134 = addi %131, %133 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %135 = addi %66#0, %84 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %136 = buffer %135, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer80"} : <i32>
    %137 = buffer %136, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer81"} : <i32>
    %138:2 = fork [2] %137 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %139 = cmpi ne, %138#1, %76#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %140:6 = fork [6] %139 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i1>
    %141 = buffer %134, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer78"} : <i32>
    %142 = buffer %141, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer79"} : <i32>
    %143 = buffer %140#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer82"} : <i1>
    %144 = buffer %143, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer83"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %144, %142 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %trueResult_16, %falseResult_17 = cond_br %140#4, %138#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_17 {handshake.name = "sink5"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %140#0, %70 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i2>
    %trueResult_20, %falseResult_21 = cond_br %140#3, %76#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink6"} : <i32>
    %145 = buffer %79, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer52"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %140#2, %145 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %146 = buffer %result, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer53"} : <>
    %trueResult_24, %falseResult_25 = cond_br %140#1, %146 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <>
    %147 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %148 = constant %147 {handshake.bb = 4 : ui32, handshake.name = "constant21", value = 4 : i32} : <>, <i32>
    %149 = addi %falseResult_23, %148 {handshake.bb = 4 : ui32, handshake.name = "addi10"} : <i32>
    %150 = buffer %falseResult_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer159"} : <i32>
    %151:2 = fork [2] %150 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i32>
    %152 = buffer %149, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer158"} : <i32>
    %153 = mux %165#1 [%31#0, %151#1] {handshake.bb = 5 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %154 = buffer %trueResult_6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer149"} : <i32>
    %155 = mux %165#2 [%154, %151#0] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %156 = buffer %152, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer160"} : <i32>
    %157 = mux %165#3 [%31#1, %156] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %158 = buffer %trueResult_8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer150"} : <i2>
    %159 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer161"} : <i2>
    %160 = mux %165#0 [%158, %159] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i2>, <i2>] to <i2>
    %161 = buffer %160, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer164"} : <i2>
    %162:2 = fork [2] %161 {handshake.bb = 5 : ui32, handshake.name = "fork23"} : <i2>
    %result_26, %index_27 = control_merge [%trueResult_10, %falseResult_25]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %163 = buffer %index_27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer167"} : <i1>
    %164 = buffer %163, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer168"} : <i1>
    %165:4 = fork [4] %164 {handshake.bb = 5 : ui32, handshake.name = "fork24"} : <i1>
    %166 = buffer %result_26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer165"} : <>
    %167 = buffer %166, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer166"} : <>
    %168:3 = fork [3] %167 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <>
    %169 = constant %168#0 {handshake.bb = 5 : ui32, handshake.name = "constant4", value = 0 : i2} : <>, <i2>
    %170 = cmpi ne, %162#1, %169 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i2>
    %171 = buffer %170, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer169"} : <i1>
    %172 = buffer %171, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer170"} : <i1>
    %173:6 = fork [6] %172 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i1>
    %174 = buffer %155, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer163"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %173#1, %174 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink8"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %173#2, %157 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_31 {handshake.name = "sink9"} : <i32>
    %175 = constant %168#1 {handshake.bb = 5 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %trueResult_32, %falseResult_33 = cond_br %173#5, %175 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i1>
    sink %falseResult_33 {handshake.name = "sink10"} : <i1>
    %176 = extui %trueResult_32 {handshake.bb = 5 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %trueResult_34, %falseResult_35 = cond_br %173#0, %162#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i2>
    sink %falseResult_35 {handshake.name = "sink11"} : <i2>
    %trueResult_36, %falseResult_37 = cond_br %173#3, %168#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <>
    %177 = buffer %153, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer162"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %173#4, %177 {handshake.bb = 5 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink12"} : <i32>
    %178 = buffer %trueResult_42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer125"} : <i32>
    %179 = buffer %178, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer126"} : <i32>
    %180 = mux %202#1 [%trueResult_28, %179] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %181 = buffer %180, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer112"} : <i32>
    %182 = buffer %181, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer113"} : <i32>
    %183:2 = fork [2] %182 {handshake.bb = 6 : ui32, handshake.name = "fork27"} : <i32>
    %184 = buffer %trueResult_44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer127"} : <i32>
    %185 = buffer %184, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer128"} : <i32>
    %186 = mux %202#2 [%trueResult_30, %185] {handshake.bb = 6 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %187 = buffer %186, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer114"} : <i32>
    %188 = buffer %187, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer115"} : <i32>
    %189:2 = fork [2] %188 {handshake.bb = 6 : ui32, handshake.name = "fork28"} : <i32>
    %190 = buffer %trueResult_46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer129"} : <i32>
    %191 = buffer %190, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer130"} : <i32>
    %192 = mux %202#3 [%176, %191] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %193 = buffer %trueResult_48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer131"} : <i2>
    %194 = buffer %193, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer132"} : <i2>
    %195 = mux %202#0 [%trueResult_34, %194] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i2>, <i2>] to <i2>
    %196 = buffer %195, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer117"} : <i2>
    %197 = buffer %196, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer118"} : <i2>
    %198:2 = fork [2] %197 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <i2>
    %199 = extui %198#1 {handshake.bb = 6 : ui32, handshake.name = "extui4"} : <i2> to <i32>
    %200 = buffer %trueResult_50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer133"} : <>
    %201 = buffer %200, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer134"} : <>
    %result_40, %index_41 = control_merge [%trueResult_36, %201]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %202:4 = fork [4] %index_41 {handshake.bb = 6 : ui32, handshake.name = "fork30"} : <i1>
    %203 = source {handshake.bb = 6 : ui32, handshake.name = "source11"} : <>
    %204 = constant %203 {handshake.bb = 6 : ui32, handshake.name = "constant23", value = 1 : i32} : <>, <i32>
    %205:2 = fork [2] %204 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i32>
    %206 = source {handshake.bb = 6 : ui32, handshake.name = "source12"} : <>
    %207 = constant %206 {handshake.bb = 6 : ui32, handshake.name = "constant24", value = 7 : i32} : <>, <i32>
    %208 = shli %183#1, %207 {handshake.bb = 6 : ui32, handshake.name = "shli5"} : <i32>
    %209 = xori %183#0, %208 {handshake.bb = 6 : ui32, handshake.name = "xori4"} : <i32>
    %210 = buffer %209, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer121"} : <i32>
    %211 = buffer %210, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer122"} : <i32>
    %212 = addi %211, %189#1 {handshake.bb = 6 : ui32, handshake.name = "addi11"} : <i32>
    %213 = buffer %205#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer120"} : <i32>
    %214 = addi %189#0, %213 {handshake.bb = 6 : ui32, handshake.name = "addi12"} : <i32>
    %215 = buffer %192, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer116"} : <i32>
    %216 = addi %215, %205#0 {handshake.bb = 6 : ui32, handshake.name = "addi13"} : <i32>
    %217 = buffer %216, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer123"} : <i32>
    %218 = buffer %217, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer124"} : <i32>
    %219:2 = fork [2] %218 {handshake.bb = 6 : ui32, handshake.name = "fork32"} : <i32>
    %220 = cmpi ne, %219#1, %199 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %221:5 = fork [5] %220 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i1>
    %trueResult_42, %falseResult_43 = cond_br %221#4, %212 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_44, %falseResult_45 = cond_br %221#3, %214 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_45 {handshake.name = "sink13"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %221#2, %219#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %falseResult_47 {handshake.name = "sink14"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %221#0, %198#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i2>
    sink %falseResult_49 {handshake.name = "sink15"} : <i2>
    %222 = buffer %result_40, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer119"} : <>
    %trueResult_50, %falseResult_51 = cond_br %221#1, %222 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %223 = buffer %falseResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer137"} : <i32>
    %224 = buffer %falseResult_39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer171"} : <i32>
    %225 = buffer %index_53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer175"} : <i2>
    %226 = mux %225 [%223, %224, %falseResult_43] {handshake.bb = 7 : ui32, handshake.name = "mux13"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %227 = buffer %226, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer172"} : <i32>
    %228:2 = fork [2] %227 {handshake.bb = 7 : ui32, handshake.name = "fork34"} : <i32>
    %229 = trunci %228#0 {handshake.bb = 7 : ui32, handshake.name = "trunci1"} : <i32> to <i8>
    %230 = constant %231 {handshake.bb = 7 : ui32, handshake.name = "constant6", value = -1 : i8} : <>, <i8>
    %result_52, %index_53 = control_merge [%falseResult_3, %falseResult_37, %falseResult_51]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    %231 = source {handshake.bb = 7 : ui32, handshake.name = "source13"} : <>
    %232 = source {handshake.bb = 7 : ui32, handshake.name = "source14"} : <>
    %233 = andi %229, %230 {handshake.bb = 7 : ui32, handshake.name = "andi1"} : <i8>
    %234 = buffer %233, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer176"} : <i8>
    %235 = buffer %234, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer177"} : <i8>
    %236:2 = fork [2] %235 {handshake.bb = 7 : ui32, handshake.name = "fork35"} : <i8>
    %237 = constant %232 {handshake.bb = 7 : ui32, handshake.name = "constant7", value = 0 : i8} : <>, <i8>
    %238 = cmpi ugt, %236#1, %237 {handshake.bb = 7 : ui32, handshake.name = "cmpi5"} : <i8>
    %239 = buffer %238, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer178"} : <i1>
    %240 = buffer %239, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer179"} : <i1>
    %241:3 = fork [3] %240 {handshake.bb = 7 : ui32, handshake.name = "fork36"} : <i1>
    %trueResult_54, %falseResult_55 = cond_br %241#1, %228#1 {handshake.bb = 7 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    %trueResult_56, %falseResult_57 = cond_br %241#0, %236#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br36"} : <i1>, <i8>
    sink %falseResult_57 {handshake.name = "sink16"} : <i8>
    %242 = buffer %result_52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer173"} : <>
    %243 = buffer %242, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer174"} : <>
    %trueResult_58, %falseResult_59 = cond_br %241#2, %243 {handshake.bb = 7 : ui32, handshake.name = "cond_br37"} : <i1>, <>
    %244 = buffer %trueResult_54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer180"} : <i32>
    %245 = buffer %trueResult_56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer183"} : <i8>
    %246 = buffer %245, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer184"} : <i8>
    %247:3 = fork [3] %246 {handshake.bb = 8 : ui32, handshake.name = "fork37"} : <i8>
    %248 = extui %247#2 {handshake.bb = 8 : ui32, handshake.name = "extui5"} : <i8> to <i10>
    %249 = constant %256 {handshake.bb = 8 : ui32, handshake.name = "constant8", value = -1 : i10} : <>, <i10>
    %250 = trunci %247#0 {handshake.bb = 8 : ui32, handshake.name = "trunci2"} : <i8> to <i2>
    %251 = constant %255#1 {handshake.bb = 8 : ui32, handshake.name = "constant9", value = -1 : i2} : <>, <i2>
    %252 = buffer %trueResult_58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer185"} : <>
    %253:2 = fork [2] %252 {handshake.bb = 8 : ui32, handshake.name = "fork38"} : <>
    %254 = source {handshake.bb = 8 : ui32, handshake.name = "source15"} : <>
    %255:2 = fork [2] %254 {handshake.bb = 8 : ui32, handshake.name = "fork39"} : <>
    %256 = source {handshake.bb = 8 : ui32, handshake.name = "source16"} : <>
    %257 = addi %248, %249 {handshake.bb = 8 : ui32, handshake.name = "addi14"} : <i10>
    %258 = andi %250, %251 {handshake.bb = 8 : ui32, handshake.name = "andi2"} : <i2>
    %259 = constant %255#0 {handshake.bb = 8 : ui32, handshake.name = "constant38", value = 3 : i10} : <>, <i10>
    %260 = buffer %257, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer186"} : <i10>
    %261 = cmpi ult, %260, %259 {handshake.bb = 8 : ui32, handshake.name = "cmpi6"} : <i10>
    %262 = buffer %261, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer187"} : <i1>
    %263 = buffer %262, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer188"} : <i1>
    %264:5 = fork [5] %263 {handshake.bb = 8 : ui32, handshake.name = "fork40"} : <i1>
    %265 = constant %253#0 {handshake.bb = 8 : ui32, handshake.name = "constant39", value = false} : <>, <i1>
    %trueResult_60, %falseResult_61 = cond_br %264#3, %265 {handshake.bb = 8 : ui32, handshake.name = "cond_br38"} : <i1>, <i1>
    sink %falseResult_61 {handshake.name = "sink18"} : <i1>
    %266 = extui %trueResult_60 {handshake.bb = 8 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %267 = buffer %244, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer182"} : <i32>
    %trueResult_62, %falseResult_63 = cond_br %264#1, %267 {handshake.bb = 8 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %trueResult_64, %falseResult_65 = cond_br %264#4, %258 {handshake.bb = 8 : ui32, handshake.name = "cond_br40"} : <i1>, <i2>
    %trueResult_66, %falseResult_67 = cond_br %264#2, %253#1 {handshake.bb = 8 : ui32, handshake.name = "cond_br41"} : <i1>, <>
    %trueResult_68, %falseResult_69 = cond_br %264#0, %247#1 {handshake.bb = 8 : ui32, handshake.name = "cond_br42"} : <i1>, <i8>
    sink %trueResult_68 {handshake.name = "sink19"} : <i8>
    %268 = buffer %falseResult_63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer191"} : <i32>
    %269 = buffer %falseResult_69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer197"} : <i8>
    %270 = buffer %269, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer198"} : <i8>
    %271 = extui %270 {handshake.bb = 9 : ui32, handshake.name = "extui7"} : <i8> to <i9>
    %272 = buffer %falseResult_65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer194"} : <i2>
    %273 = buffer %272, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer195"} : <i2>
    %274:2 = fork [2] %273 {handshake.bb = 9 : ui32, handshake.name = "fork41"} : <i2>
    %275 = extui %274#0 {handshake.bb = 9 : ui32, handshake.name = "extui8"} : <i2> to <i9>
    %276:2 = fork [2] %falseResult_67 {handshake.bb = 9 : ui32, handshake.name = "fork42"} : <>
    %277 = subi %271, %275 {handshake.bb = 9 : ui32, handshake.name = "subi1"} : <i9>
    %278 = constant %276#0 {handshake.bb = 9 : ui32, handshake.name = "constant40", value = false} : <>, <i1>
    %279 = extui %278 {handshake.bb = 9 : ui32, handshake.name = "extui9"} : <i1> to <i32>
    %280 = buffer %trueResult_72, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer39"} : <i32>
    %281 = buffer %280, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer40"} : <i32>
    %282 = mux %298#2 [%279, %281] {handshake.bb = 10 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %283 = mux %298#3 [%268, %trueResult_74] {handshake.bb = 10 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %284 = buffer %283, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer2"} : <i32>
    %285 = buffer %284, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer3"} : <i32>
    %286:2 = fork [2] %285 {handshake.bb = 10 : ui32, handshake.name = "fork43"} : <i32>
    %287 = buffer %298#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer7"} : <i1>
    %288 = buffer %trueResult_76, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer41"} : <i2>
    %289 = buffer %288, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer42"} : <i2>
    %290 = mux %287 [%274#1, %289] {handshake.bb = 10 : ui32, handshake.name = "mux16"} : <i1>, [<i2>, <i2>] to <i2>
    %291 = buffer %trueResult_78, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer43"} : <i9>
    %292 = mux %298#0 [%277, %291] {handshake.bb = 10 : ui32, handshake.name = "mux17"} : <i1>, [<i9>, <i9>] to <i9>
    %293 = buffer %292, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer4"} : <i9>
    %294:2 = fork [2] %293 {handshake.bb = 10 : ui32, handshake.name = "fork44"} : <i9>
    %295 = extsi %294#1 {handshake.bb = 10 : ui32, handshake.name = "extsi0"} : <i9> to <i32>
    %296 = buffer %trueResult_80, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer44"} : <>
    %297 = buffer %296, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer45"} : <>
    %result_70, %index_71 = control_merge [%276#1, %297]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %298:4 = fork [4] %index_71 {handshake.bb = 10 : ui32, handshake.name = "fork45"} : <i1>
    %299 = source {handshake.bb = 10 : ui32, handshake.name = "source17"} : <>
    %300 = constant %299 {handshake.bb = 10 : ui32, handshake.name = "constant31", value = 40503 : i32} : <>, <i32>
    %301:4 = fork [4] %300 {handshake.bb = 10 : ui32, handshake.name = "fork46"} : <i32>
    %302 = source {handshake.bb = 10 : ui32, handshake.name = "source18"} : <>
    %303 = constant %302 {handshake.bb = 10 : ui32, handshake.name = "constant32", value = 4 : i32} : <>, <i32>
    %304 = source {handshake.bb = 10 : ui32, handshake.name = "source19"} : <>
    %305 = constant %304 {handshake.bb = 10 : ui32, handshake.name = "constant33", value = 3 : i32} : <>, <i32>
    %306:4 = fork [4] %305 {handshake.bb = 10 : ui32, handshake.name = "fork47"} : <i32>
    %307 = shrui %286#1, %306#3 {handshake.bb = 10 : ui32, handshake.name = "shrui1"} : <i32>
    %308 = xori %286#0, %307 {handshake.bb = 10 : ui32, handshake.name = "xori5"} : <i32>
    %309 = buffer %308, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer14"} : <i32>
    %310 = buffer %309, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer15"} : <i32>
    %311 = addi %310, %301#3 {handshake.bb = 10 : ui32, handshake.name = "addi15"} : <i32>
    %312:2 = fork [2] %311 {handshake.bb = 10 : ui32, handshake.name = "fork48"} : <i32>
    %313 = buffer %306#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer13"} : <i32>
    %314 = shrui %312#1, %313 {handshake.bb = 10 : ui32, handshake.name = "shrui2"} : <i32>
    %315 = buffer %312#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer16"} : <i32>
    %316 = buffer %315, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer17"} : <i32>
    %317 = buffer %314, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer18"} : <i32>
    %318 = buffer %317, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer19"} : <i32>
    %319 = xori %316, %318 {handshake.bb = 10 : ui32, handshake.name = "xori6"} : <i32>
    %320 = buffer %301#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer10"} : <i32>
    %321 = buffer %319, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer20"} : <i32>
    %322 = addi %321, %320 {handshake.bb = 10 : ui32, handshake.name = "addi16"} : <i32>
    %323 = buffer %322, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer21"} : <i32>
    %324 = buffer %323, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer22"} : <i32>
    %325:2 = fork [2] %324 {handshake.bb = 10 : ui32, handshake.name = "fork49"} : <i32>
    %326 = buffer %306#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer12"} : <i32>
    %327 = shrui %325#1, %326 {handshake.bb = 10 : ui32, handshake.name = "shrui3"} : <i32>
    %328 = buffer %325#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer23"} : <i32>
    %329 = buffer %328, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer24"} : <i32>
    %330 = xori %329, %327 {handshake.bb = 10 : ui32, handshake.name = "xori7"} : <i32>
    %331 = buffer %301#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer9"} : <i32>
    %332 = buffer %330, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer25"} : <i32>
    %333 = buffer %332, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer26"} : <i32>
    %334 = addi %333, %331 {handshake.bb = 10 : ui32, handshake.name = "addi17"} : <i32>
    %335:2 = fork [2] %334 {handshake.bb = 10 : ui32, handshake.name = "fork50"} : <i32>
    %336 = buffer %306#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer11"} : <i32>
    %337 = shrui %335#1, %336 {handshake.bb = 10 : ui32, handshake.name = "shrui4"} : <i32>
    %338 = buffer %335#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer27"} : <i32>
    %339 = buffer %337, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer28"} : <i32>
    %340 = buffer %339, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer29"} : <i32>
    %341 = xori %338, %340 {handshake.bb = 10 : ui32, handshake.name = "xori8"} : <i32>
    %342 = buffer %301#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer8"} : <i32>
    %343 = buffer %341, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer30"} : <i32>
    %344 = buffer %343, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer31"} : <i32>
    %345 = addi %344, %342 {handshake.bb = 10 : ui32, handshake.name = "addi18"} : <i32>
    %346 = buffer %282, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer0"} : <i32>
    %347 = buffer %346, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer1"} : <i32>
    %348 = addi %347, %303 {handshake.bb = 10 : ui32, handshake.name = "addi19"} : <i32>
    %349 = buffer %348, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer34"} : <i32>
    %350:2 = fork [2] %349 {handshake.bb = 10 : ui32, handshake.name = "fork51"} : <i32>
    %351 = cmpi ne, %350#1, %295 {handshake.bb = 10 : ui32, handshake.name = "cmpi7"} : <i32>
    %352 = buffer %351, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer36"} : <i1>
    %353 = buffer %352, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer37"} : <i1>
    %354:5 = fork [5] %353 {handshake.bb = 10 : ui32, handshake.name = "fork52"} : <i1>
    %355 = buffer %350#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer35"} : <i32>
    %trueResult_72, %falseResult_73 = cond_br %354#4, %355 {handshake.bb = 10 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    sink %falseResult_73 {handshake.name = "sink21"} : <i32>
    %356 = buffer %345, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer32"} : <i32>
    %357 = buffer %356, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer33"} : <i32>
    %358 = buffer %354#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer38"} : <i1>
    %trueResult_74, %falseResult_75 = cond_br %358, %357 {handshake.bb = 10 : ui32, handshake.name = "cond_br44"} : <i1>, <i32>
    %359:2 = fork [2] %falseResult_75 {handshake.bb = 10 : ui32, handshake.name = "fork53"} : <i32>
    %trueResult_76, %falseResult_77 = cond_br %354#1, %290 {handshake.bb = 10 : ui32, handshake.name = "cond_br45"} : <i1>, <i2>
    %360 = buffer %294#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer5"} : <i9>
    %trueResult_78, %falseResult_79 = cond_br %354#0, %360 {handshake.bb = 10 : ui32, handshake.name = "cond_br46"} : <i1>, <i9>
    sink %falseResult_79 {handshake.name = "sink22"} : <i9>
    %361 = buffer %result_70, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer6"} : <>
    %trueResult_80, %falseResult_81 = cond_br %354#2, %361 {handshake.bb = 10 : ui32, handshake.name = "cond_br47"} : <i1>, <>
    %362 = buffer %266, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer189"} : <i32>
    %363 = mux %372#1 [%362, %359#1] {handshake.bb = 11 : ui32, handshake.name = "mux18"} : <i1>, [<i32>, <i32>] to <i32>
    %364 = buffer %trueResult_62, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer190"} : <i32>
    %365 = mux %372#2 [%364, %359#0] {handshake.bb = 11 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %366 = buffer %trueResult_64, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer192"} : <i2>
    %367 = buffer %366, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer193"} : <i2>
    %368 = mux %372#0 [%367, %falseResult_77] {handshake.bb = 11 : ui32, handshake.name = "mux20"} : <i1>, [<i2>, <i2>] to <i2>
    %369:2 = fork [2] %368 {handshake.bb = 11 : ui32, handshake.name = "fork54"} : <i2>
    %370 = buffer %trueResult_66, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer196"} : <>
    %result_82, %index_83 = control_merge [%370, %falseResult_81]  {handshake.bb = 11 : ui32, handshake.name = "control_merge10"} : [<>, <>] to <>, <i1>
    %371 = buffer %index_83, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer203"} : <i1>
    %372:3 = fork [3] %371 {handshake.bb = 11 : ui32, handshake.name = "fork55"} : <i1>
    %373 = buffer %result_82, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer202"} : <>
    %374:3 = fork [3] %373 {handshake.bb = 11 : ui32, handshake.name = "fork56"} : <>
    %375 = constant %374#0 {handshake.bb = 11 : ui32, handshake.name = "constant41", value = 0 : i2} : <>, <i2>
    %376 = cmpi ne, %369#1, %375 {handshake.bb = 11 : ui32, handshake.name = "cmpi8"} : <i2>
    %377 = buffer %376, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer204"} : <i1>
    %378 = buffer %377, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer205"} : <i1>
    %379:5 = fork [5] %378 {handshake.bb = 11 : ui32, handshake.name = "fork57"} : <i1>
    %380 = buffer %365, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer201"} : <i32>
    %trueResult_84, %falseResult_85 = cond_br %379#1, %380 {handshake.bb = 11 : ui32, handshake.name = "cond_br48"} : <i1>, <i32>
    sink %falseResult_85 {handshake.name = "sink23"} : <i32>
    %381 = constant %374#1 {handshake.bb = 11 : ui32, handshake.name = "constant42", value = false} : <>, <i1>
    %trueResult_86, %falseResult_87 = cond_br %379#4, %381 {handshake.bb = 11 : ui32, handshake.name = "cond_br49"} : <i1>, <i1>
    sink %falseResult_87 {handshake.name = "sink24"} : <i1>
    %382 = extui %trueResult_86 {handshake.bb = 11 : ui32, handshake.name = "extui10"} : <i1> to <i32>
    %trueResult_88, %falseResult_89 = cond_br %379#0, %369#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br50"} : <i1>, <i2>
    sink %falseResult_89 {handshake.name = "sink25"} : <i2>
    %trueResult_90, %falseResult_91 = cond_br %379#2, %374#2 {handshake.bb = 11 : ui32, handshake.name = "cond_br51"} : <i1>, <>
    %383 = buffer %363, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer199"} : <i32>
    %384 = buffer %383, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer200"} : <i32>
    %trueResult_92, %falseResult_93 = cond_br %379#3, %384 {handshake.bb = 11 : ui32, handshake.name = "cond_br52"} : <i1>, <i32>
    sink %trueResult_92 {handshake.name = "sink26"} : <i32>
    %385 = buffer %trueResult_96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer104"} : <i32>
    %386 = buffer %385, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer105"} : <i32>
    %387 = mux %404#1 [%trueResult_84, %386] {handshake.bb = 12 : ui32, handshake.name = "mux21"} : <i1>, [<i32>, <i32>] to <i32>
    %388 = buffer %387, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer94"} : <i32>
    %389 = buffer %388, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer95"} : <i32>
    %390:2 = fork [2] %389 {handshake.bb = 12 : ui32, handshake.name = "fork58"} : <i32>
    %391 = buffer %404#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer99"} : <i1>
    %392 = buffer %trueResult_98, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer106"} : <i32>
    %393 = buffer %392, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer107"} : <i32>
    %394 = mux %391 [%382, %393] {handshake.bb = 12 : ui32, handshake.name = "mux22"} : <i1>, [<i32>, <i32>] to <i32>
    %395 = buffer %trueResult_100, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer108"} : <i2>
    %396 = buffer %395, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer109"} : <i2>
    %397 = mux %404#0 [%trueResult_88, %396] {handshake.bb = 12 : ui32, handshake.name = "mux23"} : <i1>, [<i2>, <i2>] to <i2>
    %398 = buffer %397, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer96"} : <i2>
    %399 = buffer %398, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer97"} : <i2>
    %400:2 = fork [2] %399 {handshake.bb = 12 : ui32, handshake.name = "fork59"} : <i2>
    %401 = extui %400#1 {handshake.bb = 12 : ui32, handshake.name = "extui11"} : <i2> to <i32>
    %402 = buffer %trueResult_102, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer110"} : <>
    %403 = buffer %402, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer111"} : <>
    %result_94, %index_95 = control_merge [%trueResult_90, %403]  {handshake.bb = 12 : ui32, handshake.name = "control_merge11"} : [<>, <>] to <>, <i1>
    %404:3 = fork [3] %index_95 {handshake.bb = 12 : ui32, handshake.name = "fork60"} : <i1>
    %405 = source {handshake.bb = 12 : ui32, handshake.name = "source20"} : <>
    %406 = constant %405 {handshake.bb = 12 : ui32, handshake.name = "constant35", value = 40503 : i32} : <>, <i32>
    %407 = source {handshake.bb = 12 : ui32, handshake.name = "source21"} : <>
    %408 = constant %407 {handshake.bb = 12 : ui32, handshake.name = "constant36", value = 1 : i32} : <>, <i32>
    %409 = source {handshake.bb = 12 : ui32, handshake.name = "source22"} : <>
    %410 = constant %409 {handshake.bb = 12 : ui32, handshake.name = "constant37", value = 3 : i32} : <>, <i32>
    %411 = shrui %390#1, %410 {handshake.bb = 12 : ui32, handshake.name = "shrui5"} : <i32>
    %412 = xori %390#0, %411 {handshake.bb = 12 : ui32, handshake.name = "xori9"} : <i32>
    %413 = buffer %412, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer100"} : <i32>
    %414 = buffer %413, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer101"} : <i32>
    %415 = addi %414, %406 {handshake.bb = 12 : ui32, handshake.name = "addi20"} : <i32>
    %416 = addi %394, %408 {handshake.bb = 12 : ui32, handshake.name = "addi21"} : <i32>
    %417 = buffer %416, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer102"} : <i32>
    %418 = buffer %417, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer103"} : <i32>
    %419:2 = fork [2] %418 {handshake.bb = 12 : ui32, handshake.name = "fork61"} : <i32>
    %420 = cmpi ne, %419#1, %401 {handshake.bb = 12 : ui32, handshake.name = "cmpi9"} : <i32>
    %421:4 = fork [4] %420 {handshake.bb = 12 : ui32, handshake.name = "fork62"} : <i1>
    %trueResult_96, %falseResult_97 = cond_br %421#3, %415 {handshake.bb = 12 : ui32, handshake.name = "cond_br53"} : <i1>, <i32>
    %trueResult_98, %falseResult_99 = cond_br %421#2, %419#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br54"} : <i1>, <i32>
    sink %falseResult_99 {handshake.name = "sink27"} : <i32>
    %trueResult_100, %falseResult_101 = cond_br %421#0, %400#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br55"} : <i1>, <i2>
    sink %falseResult_101 {handshake.name = "sink28"} : <i2>
    %422 = buffer %result_94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer98"} : <>
    %trueResult_102, %falseResult_103 = cond_br %421#1, %422 {handshake.bb = 12 : ui32, handshake.name = "cond_br56"} : <i1>, <>
    %423 = buffer %falseResult_55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer181"} : <i32>
    %424 = buffer %falseResult_93, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer206"} : <i32>
    %425 = buffer %index_105, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer207"} : <i2>
    %426 = mux %425 [%423, %424, %falseResult_97] {handshake.bb = 13 : ui32, handshake.name = "mux24"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_104, %index_105 = control_merge [%falseResult_59, %falseResult_91, %falseResult_103]  {handshake.bb = 13 : ui32, handshake.name = "control_merge12"} : [<>, <>, <>] to <>, <i2>
    sink %result_104 {handshake.name = "sink29"} : <>
    end {handshake.bb = 13 : ui32, handshake.name = "end0"} %426, %0#0 : <i32>, <>
  }
}

