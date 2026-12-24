module {
  handshake.func @twoloops(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [10 : ui32], "1" = [12 : ui32], "2" = [3 : ui32], "3" = [6 : ui32]}>, resNames = ["out0", "end"]} {
    %0:2 = fork [2] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer197"} : <i1>
    %6 = buffer %5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 0 : ui32, handshake.name = "buffer198"} : <i1>
    %7:3 = fork [3] %6 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %7#2, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %7#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink0"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %7#0, %0#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %8 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer202"} : <i32>
    %9 = buffer %8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer203"} : <i32>
    %10:3 = fork [3] %9 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %11 = trunci %10#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i3>
    %12 = constant %16#0 {handshake.bb = 1 : ui32, handshake.name = "constant1", value = -1 : i3} : <>, <i3>
    %13 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer204"} : <>
    %14:2 = fork [2] %13 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %15 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %16:2 = fork [2] %15 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %17 = constant %16#1 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = 7 : i32} : <>, <i32>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %19 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = -1 : i32} : <>, <i32>
    %20 = addi %10#2, %19 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %21 = andi %11, %12 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i3>
    %22 = buffer %20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer205"} : <i32>
    %23 = cmpi ult, %22, %17 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %24 = buffer %23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer207"} : <i1>
    %25 = buffer %24, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer208"} : <i1>
    %26:5 = fork [5] %25 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %27 = constant %14#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %26#1, %27 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i1>
    sink %falseResult_5 {handshake.name = "sink2"} : <i1>
    %28 = buffer %trueResult_4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer209"} : <i1>
    %29 = extui %28 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer210"} : <i32>
    %31:2 = fork [2] %30 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %32 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer200"} : <i32>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer201"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %26#4, %33 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %34 = buffer %21, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer206"} : <i3>
    %trueResult_8, %falseResult_9 = cond_br %26#0, %34 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <i3>
    %trueResult_10, %falseResult_11 = cond_br %26#3, %14#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %trueResult_12, %falseResult_13 = cond_br %26#2, %10#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %35 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer215"} : <i32>
    %36 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer213"} : <i3>
    %37 = buffer %36, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer217"} : <i3>
    %38:2 = fork [2] %37 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i3>
    %39 = extui %38#1 {handshake.bb = 2 : ui32, handshake.name = "extui1"} : <i3> to <i32>
    %40:2 = fork [2] %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %41 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %42 = constant %41 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 3 : i32} : <>, <i32>
    %43:2 = fork [2] %42 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %44 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %45 = constant %44 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = -8 : i32} : <>, <i32>
    %46 = buffer %35, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer216"} : <i32>
    %47 = subi %46, %39 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer218"} : <i32>
    %49:2 = fork [2] %48 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %50 = addi %49#1, %45 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer219"} : <i32>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer220"} : <i32>
    %53 = shrui %52, %43#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %54 = shli %53, %43#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %55 = constant %40#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %56 = extui %55 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %57 = mux %81#1 [%falseResult_7, %trueResult_14] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer96"} : <i32>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer97"} : <i32>
    %60:2 = fork [2] %59 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %61 = buffer %trueResult_16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer166"} : <i32>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer167"} : <i32>
    %63 = mux %81#2 [%56, %62] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %64 = buffer %63, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer98"} : <i32>
    %65:9 = fork [9] %64 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %66 = buffer %trueResult_18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer168"} : <i3>
    %67 = mux %81#0 [%38#0, %66] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %68 = buffer %trueResult_20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer169"} : <i32>
    %69 = buffer %68, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer170"} : <i32>
    %70 = mux %81#3 [%49#0, %69] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %71 = buffer %70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer100"} : <i32>
    %72:2 = fork [2] %71 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %73 = buffer %81#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer104"} : <i1>
    %74 = buffer %73, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer105"} : <i1>
    %75 = buffer %trueResult_22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer171"} : <i32>
    %76 = buffer %75, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer172"} : <i32>
    %77 = mux %74 [%54, %76] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %78 = buffer %trueResult_24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer173"} : <>
    %result, %index = control_merge [%40#1, %78]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %79 = buffer %index, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer102"} : <i1>
    %80 = buffer %79, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer103"} : <i1>
    %81:5 = fork [5] %80 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i1>
    %82 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %83 = constant %82 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 8 : i32} : <>, <i32>
    %84 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %85 = constant %84 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 6 : i32} : <>, <i32>
    %86 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %87 = constant %86 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 5 : i32} : <>, <i32>
    %88 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %89 = constant %88 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 4 : i32} : <>, <i32>
    %90 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %91 = constant %90 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = 2 : i32} : <>, <i32>
    %92 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %93 = constant %92 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 1 : i32} : <>, <i32>
    %94 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %95 = constant %94 {handshake.bb = 3 : ui32, handshake.name = "constant25", value = 3 : i32} : <>, <i32>
    %96 = source {handshake.bb = 3 : ui32, handshake.name = "source12"} : <>
    %97 = constant %96 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 7 : i32} : <>, <i32>
    %98:9 = fork [9] %97 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %99 = shli %60#1, %98#8 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %100 = xori %60#0, %99 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %101 = buffer %100, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer114"} : <i32>
    %102 = buffer %101, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer115"} : <i32>
    %103 = addi %102, %65#8 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %104 = buffer %103, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer116"} : <i32>
    %105 = buffer %104, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer117"} : <i32>
    %106:2 = fork [2] %105 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %107 = addi %65#7, %93 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %108 = buffer %98#7, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer113"} : <i32>
    %109 = shli %106#1, %108 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %110 = xori %106#0, %109 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %111 = buffer %107, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer118"} : <i32>
    %112 = buffer %111, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer119"} : <i32>
    %113 = buffer %110, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer120"} : <i32>
    %114 = buffer %113, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer121"} : <i32>
    %115 = addi %114, %112 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %116:2 = fork [2] %115 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %117 = addi %65#6, %91 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %118 = buffer %98#6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer112"} : <i32>
    %119 = shli %116#1, %118 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %120 = buffer %116#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer122"} : <i32>
    %121 = buffer %120, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer123"} : <i32>
    %122 = buffer %119, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer126"} : <i32>
    %123 = buffer %122, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer127"} : <i32>
    %124 = xori %121, %123 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %125 = buffer %117, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer124"} : <i32>
    %126 = buffer %125, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer125"} : <i32>
    %127 = addi %124, %126 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %128 = buffer %127, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer128"} : <i32>
    %129 = buffer %128, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer129"} : <i32>
    %130:2 = fork [2] %129 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %131 = addi %65#5, %95 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %132 = buffer %98#5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer111"} : <i32>
    %133 = shli %130#1, %132 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %134 = xori %130#0, %133 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %135 = buffer %131, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer130"} : <i32>
    %136 = buffer %134, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer131"} : <i32>
    %137 = buffer %136, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer132"} : <i32>
    %138 = addi %137, %135 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %139:2 = fork [2] %138 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %140 = addi %65#4, %89 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %141 = buffer %98#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer110"} : <i32>
    %142 = buffer %139#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer135"} : <i32>
    %143 = shli %142, %141 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i32>
    %144 = buffer %139#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer133"} : <i32>
    %145 = buffer %144, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer134"} : <i32>
    %146 = buffer %143, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer138"} : <i32>
    %147 = buffer %146, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer139"} : <i32>
    %148 = xori %145, %147 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %149 = buffer %140, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer136"} : <i32>
    %150 = buffer %149, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer137"} : <i32>
    %151 = addi %148, %150 {handshake.bb = 3 : ui32, handshake.name = "addi10"} : <i32>
    %152:2 = fork [2] %151 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %153 = addi %65#3, %87 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i32>
    %154 = buffer %98#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer109"} : <i32>
    %155 = buffer %152#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer142"} : <i32>
    %156 = buffer %155, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer143"} : <i32>
    %157 = shli %156, %154 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i32>
    %158 = buffer %152#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer140"} : <i32>
    %159 = buffer %158, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer141"} : <i32>
    %160 = xori %159, %157 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %161 = buffer %153, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer144"} : <i32>
    %162 = buffer %161, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer145"} : <i32>
    %163 = buffer %160, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer146"} : <i32>
    %164 = buffer %163, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer147"} : <i32>
    %165 = addi %164, %162 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i32>
    %166:2 = fork [2] %165 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %167 = addi %65#2, %85 {handshake.bb = 3 : ui32, handshake.name = "addi13"} : <i32>
    %168 = buffer %98#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer108"} : <i32>
    %169 = shli %166#1, %168 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i32>
    %170 = buffer %166#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer148"} : <i32>
    %171 = buffer %169, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer151"} : <i32>
    %172 = buffer %171, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer152"} : <i32>
    %173 = xori %170, %172 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %174 = buffer %167, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer149"} : <i32>
    %175 = buffer %174, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer150"} : <i32>
    %176 = buffer %173, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer153"} : <i32>
    %177 = buffer %176, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer154"} : <i32>
    %178 = addi %177, %175 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i32>
    %179:2 = fork [2] %178 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %180 = buffer %98#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer107"} : <i32>
    %181 = addi %65#1, %180 {handshake.bb = 3 : ui32, handshake.name = "addi15"} : <i32>
    %182 = buffer %98#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer106"} : <i32>
    %183 = shli %179#1, %182 {handshake.bb = 3 : ui32, handshake.name = "shli8"} : <i32>
    %184 = buffer %179#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer155"} : <i32>
    %185 = buffer %183, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer158"} : <i32>
    %186 = buffer %185, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer159"} : <i32>
    %187 = xori %184, %186 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %188 = buffer %181, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer156"} : <i32>
    %189 = buffer %188, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer157"} : <i32>
    %190 = buffer %187, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer160"} : <i32>
    %191 = addi %190, %189 {handshake.bb = 3 : ui32, handshake.name = "addi16"} : <i32>
    %192 = addi %65#0, %83 {handshake.bb = 3 : ui32, handshake.name = "addi17"} : <i32>
    %193 = buffer %192, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer163"} : <i32>
    %194:2 = fork [2] %193 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %195 = cmpi ne, %194#1, %72#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %196 = buffer %195, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer164"} : <i1>
    %197:6 = fork [6] %196 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i1>
    %198 = buffer %191, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer161"} : <i32>
    %199 = buffer %198, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer162"} : <i32>
    %200 = buffer %197#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer165"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %200, %199 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %trueResult_16, %falseResult_17 = cond_br %197#4, %194#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_17 {handshake.name = "sink5"} : <i32>
    %201 = buffer %67, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer99"} : <i3>
    %trueResult_18, %falseResult_19 = cond_br %197#0, %201 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i3>
    %trueResult_20, %falseResult_21 = cond_br %197#3, %72#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink6"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %197#2, %77 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %202 = buffer %result, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer101"} : <>
    %trueResult_24, %falseResult_25 = cond_br %197#1, %202 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <>
    %203 = source {handshake.bb = 4 : ui32, handshake.name = "source13"} : <>
    %204 = constant %203 {handshake.bb = 4 : ui32, handshake.name = "constant27", value = 8 : i32} : <>, <i32>
    %205 = addi %falseResult_23, %204 {handshake.bb = 4 : ui32, handshake.name = "addi18"} : <i32>
    %206 = buffer %falseResult_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer222"} : <i32>
    %207:2 = fork [2] %206 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i32>
    %208 = buffer %205, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer221"} : <i32>
    %209 = mux %221#1 [%31#0, %207#1] {handshake.bb = 5 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %210 = buffer %trueResult_6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer211"} : <i32>
    %211 = mux %221#2 [%210, %207#0] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %212 = buffer %208, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer223"} : <i32>
    %213 = mux %221#3 [%31#1, %212] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %214 = buffer %trueResult_8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer212"} : <i3>
    %215 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer224"} : <i3>
    %216 = mux %221#0 [%214, %215] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i3>, <i3>] to <i3>
    %217 = buffer %216, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer227"} : <i3>
    %218:2 = fork [2] %217 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i3>
    %219 = buffer %trueResult_10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer214"} : <>
    %result_26, %index_27 = control_merge [%219, %falseResult_25]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %220 = buffer %index_27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer229"} : <i1>
    %221:4 = fork [4] %220 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i1>
    %222 = buffer %result_26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer228"} : <>
    %223:3 = fork [3] %222 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <>
    %224 = constant %223#0 {handshake.bb = 5 : ui32, handshake.name = "constant4", value = 0 : i3} : <>, <i3>
    %225 = cmpi ne, %218#1, %224 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i3>
    %226 = buffer %225, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer230"} : <i1>
    %227 = buffer %226, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer231"} : <i1>
    %228:6 = fork [6] %227 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i1>
    %229 = buffer %211, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer226"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %228#1, %229 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink8"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %228#2, %213 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_31 {handshake.name = "sink9"} : <i32>
    %230 = constant %223#1 {handshake.bb = 5 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %trueResult_32, %falseResult_33 = cond_br %228#5, %230 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i1>
    sink %falseResult_33 {handshake.name = "sink10"} : <i1>
    %231 = extui %trueResult_32 {handshake.bb = 5 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %trueResult_34, %falseResult_35 = cond_br %228#0, %218#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i3>
    sink %falseResult_35 {handshake.name = "sink11"} : <i3>
    %trueResult_36, %falseResult_37 = cond_br %228#3, %223#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <>
    %232 = buffer %209, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer225"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %228#4, %232 {handshake.bb = 5 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink12"} : <i32>
    %233 = buffer %trueResult_42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer187"} : <i32>
    %234 = buffer %233, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer188"} : <i32>
    %235 = mux %258#1 [%trueResult_28, %234] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %236 = buffer %235, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer174"} : <i32>
    %237 = buffer %236, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer175"} : <i32>
    %238:2 = fork [2] %237 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i32>
    %239 = buffer %trueResult_44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer189"} : <i32>
    %240 = buffer %239, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer190"} : <i32>
    %241 = mux %258#2 [%trueResult_30, %240] {handshake.bb = 6 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %242 = buffer %241, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer176"} : <i32>
    %243 = buffer %242, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer177"} : <i32>
    %244:2 = fork [2] %243 {handshake.bb = 6 : ui32, handshake.name = "fork32"} : <i32>
    %245 = buffer %258#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer181"} : <i1>
    %246 = buffer %trueResult_46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer191"} : <i32>
    %247 = buffer %246, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer192"} : <i32>
    %248 = mux %245 [%231, %247] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %249 = buffer %trueResult_48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer193"} : <i3>
    %250 = buffer %249, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer194"} : <i3>
    %251 = mux %258#0 [%trueResult_34, %250] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i3>, <i3>] to <i3>
    %252 = buffer %251, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer178"} : <i3>
    %253 = buffer %252, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer179"} : <i3>
    %254:2 = fork [2] %253 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i3>
    %255 = extui %254#1 {handshake.bb = 6 : ui32, handshake.name = "extui4"} : <i3> to <i32>
    %256 = buffer %trueResult_50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer195"} : <>
    %257 = buffer %256, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer196"} : <>
    %result_40, %index_41 = control_merge [%trueResult_36, %257]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %258:4 = fork [4] %index_41 {handshake.bb = 6 : ui32, handshake.name = "fork34"} : <i1>
    %259 = source {handshake.bb = 6 : ui32, handshake.name = "source14"} : <>
    %260 = constant %259 {handshake.bb = 6 : ui32, handshake.name = "constant29", value = 1 : i32} : <>, <i32>
    %261:2 = fork [2] %260 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i32>
    %262 = source {handshake.bb = 6 : ui32, handshake.name = "source15"} : <>
    %263 = constant %262 {handshake.bb = 6 : ui32, handshake.name = "constant30", value = 7 : i32} : <>, <i32>
    %264 = shli %238#1, %263 {handshake.bb = 6 : ui32, handshake.name = "shli9"} : <i32>
    %265 = xori %238#0, %264 {handshake.bb = 6 : ui32, handshake.name = "xori8"} : <i32>
    %266 = buffer %265, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer183"} : <i32>
    %267 = buffer %266, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer184"} : <i32>
    %268 = addi %267, %244#1 {handshake.bb = 6 : ui32, handshake.name = "addi19"} : <i32>
    %269 = buffer %261#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer182"} : <i32>
    %270 = addi %244#0, %269 {handshake.bb = 6 : ui32, handshake.name = "addi20"} : <i32>
    %271 = addi %248, %261#0 {handshake.bb = 6 : ui32, handshake.name = "addi21"} : <i32>
    %272 = buffer %271, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer185"} : <i32>
    %273 = buffer %272, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer186"} : <i32>
    %274:2 = fork [2] %273 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i32>
    %275 = cmpi ne, %274#1, %255 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %276:5 = fork [5] %275 {handshake.bb = 6 : ui32, handshake.name = "fork37"} : <i1>
    %trueResult_42, %falseResult_43 = cond_br %276#4, %268 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_44, %falseResult_45 = cond_br %276#3, %270 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_45 {handshake.name = "sink13"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %276#2, %274#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %falseResult_47 {handshake.name = "sink14"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %276#0, %254#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i3>
    sink %falseResult_49 {handshake.name = "sink15"} : <i3>
    %277 = buffer %result_40, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer180"} : <>
    %trueResult_50, %falseResult_51 = cond_br %276#1, %277 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %278 = buffer %falseResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer199"} : <i32>
    %279 = buffer %falseResult_39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer232"} : <i32>
    %280 = buffer %index_53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer237"} : <i2>
    %281 = mux %280 [%278, %279, %falseResult_43] {handshake.bb = 7 : ui32, handshake.name = "mux13"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %282 = buffer %281, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer233"} : <i32>
    %283:2 = fork [2] %282 {handshake.bb = 7 : ui32, handshake.name = "fork38"} : <i32>
    %284 = trunci %283#0 {handshake.bb = 7 : ui32, handshake.name = "trunci1"} : <i32> to <i8>
    %285 = constant %286 {handshake.bb = 7 : ui32, handshake.name = "constant6", value = -1 : i8} : <>, <i8>
    %result_52, %index_53 = control_merge [%falseResult_3, %falseResult_37, %falseResult_51]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    %286 = source {handshake.bb = 7 : ui32, handshake.name = "source16"} : <>
    %287 = source {handshake.bb = 7 : ui32, handshake.name = "source17"} : <>
    %288 = andi %284, %285 {handshake.bb = 7 : ui32, handshake.name = "andi1"} : <i8>
    %289 = buffer %288, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer238"} : <i8>
    %290 = buffer %289, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer239"} : <i8>
    %291:2 = fork [2] %290 {handshake.bb = 7 : ui32, handshake.name = "fork39"} : <i8>
    %292 = constant %287 {handshake.bb = 7 : ui32, handshake.name = "constant7", value = 0 : i8} : <>, <i8>
    %293 = cmpi ugt, %291#1, %292 {handshake.bb = 7 : ui32, handshake.name = "cmpi5"} : <i8>
    %294 = buffer %293, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer240"} : <i1>
    %295 = buffer %294, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer241"} : <i1>
    %296:3 = fork [3] %295 {handshake.bb = 7 : ui32, handshake.name = "fork40"} : <i1>
    %297 = buffer %283#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer234"} : <i32>
    %trueResult_54, %falseResult_55 = cond_br %296#1, %297 {handshake.bb = 7 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    %trueResult_56, %falseResult_57 = cond_br %296#0, %291#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br36"} : <i1>, <i8>
    sink %falseResult_57 {handshake.name = "sink16"} : <i8>
    %298 = buffer %result_52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer235"} : <>
    %299 = buffer %298, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer236"} : <>
    %trueResult_58, %falseResult_59 = cond_br %296#2, %299 {handshake.bb = 7 : ui32, handshake.name = "cond_br37"} : <i1>, <>
    %300 = buffer %trueResult_56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer245"} : <i8>
    %301 = buffer %300, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer246"} : <i8>
    %302:3 = fork [3] %301 {handshake.bb = 8 : ui32, handshake.name = "fork41"} : <i8>
    %303 = extui %302#2 {handshake.bb = 8 : ui32, handshake.name = "extui5"} : <i8> to <i10>
    %304 = constant %311 {handshake.bb = 8 : ui32, handshake.name = "constant8", value = -1 : i10} : <>, <i10>
    %305 = trunci %302#0 {handshake.bb = 8 : ui32, handshake.name = "trunci2"} : <i8> to <i3>
    %306 = constant %310#1 {handshake.bb = 8 : ui32, handshake.name = "constant9", value = -1 : i3} : <>, <i3>
    %307 = buffer %trueResult_58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer247"} : <>
    %308:2 = fork [2] %307 {handshake.bb = 8 : ui32, handshake.name = "fork42"} : <>
    %309 = source {handshake.bb = 8 : ui32, handshake.name = "source18"} : <>
    %310:2 = fork [2] %309 {handshake.bb = 8 : ui32, handshake.name = "fork43"} : <>
    %311 = source {handshake.bb = 8 : ui32, handshake.name = "source19"} : <>
    %312 = addi %303, %304 {handshake.bb = 8 : ui32, handshake.name = "addi22"} : <i10>
    %313 = andi %305, %306 {handshake.bb = 8 : ui32, handshake.name = "andi2"} : <i3>
    %314 = constant %310#0 {handshake.bb = 8 : ui32, handshake.name = "constant10", value = 7 : i10} : <>, <i10>
    %315 = buffer %312, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer248"} : <i10>
    %316 = cmpi ult, %315, %314 {handshake.bb = 8 : ui32, handshake.name = "cmpi6"} : <i10>
    %317 = buffer %316, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer249"} : <i1>
    %318 = buffer %317, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer250"} : <i1>
    %319:5 = fork [5] %318 {handshake.bb = 8 : ui32, handshake.name = "fork44"} : <i1>
    %320 = constant %308#0 {handshake.bb = 8 : ui32, handshake.name = "constant11", value = false} : <>, <i1>
    %trueResult_60, %falseResult_61 = cond_br %319#3, %320 {handshake.bb = 8 : ui32, handshake.name = "cond_br38"} : <i1>, <i1>
    sink %falseResult_61 {handshake.name = "sink18"} : <i1>
    %321 = extui %trueResult_60 {handshake.bb = 8 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %322 = buffer %trueResult_54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer243"} : <i32>
    %323 = buffer %322, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer244"} : <i32>
    %trueResult_62, %falseResult_63 = cond_br %319#1, %323 {handshake.bb = 8 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %trueResult_64, %falseResult_65 = cond_br %319#4, %313 {handshake.bb = 8 : ui32, handshake.name = "cond_br40"} : <i1>, <i3>
    %trueResult_66, %falseResult_67 = cond_br %319#2, %308#1 {handshake.bb = 8 : ui32, handshake.name = "cond_br41"} : <i1>, <>
    %trueResult_68, %falseResult_69 = cond_br %319#0, %302#1 {handshake.bb = 8 : ui32, handshake.name = "cond_br42"} : <i1>, <i8>
    sink %trueResult_68 {handshake.name = "sink19"} : <i8>
    %324 = buffer %falseResult_69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer257"} : <i8>
    %325 = extui %324 {handshake.bb = 9 : ui32, handshake.name = "extui7"} : <i8> to <i9>
    %326 = buffer %falseResult_65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer255"} : <i3>
    %327 = buffer %326, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer256"} : <i3>
    %328:2 = fork [2] %327 {handshake.bb = 9 : ui32, handshake.name = "fork45"} : <i3>
    %329 = extui %328#0 {handshake.bb = 9 : ui32, handshake.name = "extui8"} : <i3> to <i9>
    %330:2 = fork [2] %falseResult_67 {handshake.bb = 9 : ui32, handshake.name = "fork46"} : <>
    %331 = buffer %325, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer258"} : <i9>
    %332 = subi %331, %329 {handshake.bb = 9 : ui32, handshake.name = "subi1"} : <i9>
    %333 = constant %330#0 {handshake.bb = 9 : ui32, handshake.name = "constant12", value = false} : <>, <i1>
    %334 = extui %333 {handshake.bb = 9 : ui32, handshake.name = "extui9"} : <i1> to <i32>
    %335 = buffer %trueResult_72, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer67"} : <i32>
    %336 = buffer %335, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer68"} : <i32>
    %337 = mux %356#2 [%334, %336] {handshake.bb = 10 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %338 = buffer %356#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer7"} : <i1>
    %339 = buffer %trueResult_74, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer69"} : <i32>
    %340 = buffer %339, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer70"} : <i32>
    %341 = mux %338 [%falseResult_63, %340] {handshake.bb = 10 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %342:2 = fork [2] %341 {handshake.bb = 10 : ui32, handshake.name = "fork47"} : <i32>
    %343 = buffer %356#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer6"} : <i1>
    %344 = buffer %trueResult_76, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer71"} : <i3>
    %345 = buffer %344, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer72"} : <i3>
    %346 = mux %343 [%328#1, %345] {handshake.bb = 10 : ui32, handshake.name = "mux16"} : <i1>, [<i3>, <i3>] to <i3>
    %347 = buffer %trueResult_78, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer73"} : <i9>
    %348 = buffer %347, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer74"} : <i9>
    %349 = mux %356#0 [%332, %348] {handshake.bb = 10 : ui32, handshake.name = "mux17"} : <i1>, [<i9>, <i9>] to <i9>
    %350 = buffer %349, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer3"} : <i9>
    %351 = buffer %350, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer4"} : <i9>
    %352:2 = fork [2] %351 {handshake.bb = 10 : ui32, handshake.name = "fork48"} : <i9>
    %353 = extsi %352#1 {handshake.bb = 10 : ui32, handshake.name = "extsi0"} : <i9> to <i32>
    %354 = buffer %trueResult_80, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer75"} : <>
    %355 = buffer %354, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer76"} : <>
    %result_70, %index_71 = control_merge [%330#1, %355]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %356:4 = fork [4] %index_71 {handshake.bb = 10 : ui32, handshake.name = "fork49"} : <i1>
    %357 = source {handshake.bb = 10 : ui32, handshake.name = "source20"} : <>
    %358 = constant %357 {handshake.bb = 10 : ui32, handshake.name = "constant37", value = 40503 : i32} : <>, <i32>
    %359:8 = fork [8] %358 {handshake.bb = 10 : ui32, handshake.name = "fork50"} : <i32>
    %360 = source {handshake.bb = 10 : ui32, handshake.name = "source21"} : <>
    %361 = constant %360 {handshake.bb = 10 : ui32, handshake.name = "constant38", value = 8 : i32} : <>, <i32>
    %362 = source {handshake.bb = 10 : ui32, handshake.name = "source22"} : <>
    %363 = constant %362 {handshake.bb = 10 : ui32, handshake.name = "constant39", value = 3 : i32} : <>, <i32>
    %364:8 = fork [8] %363 {handshake.bb = 10 : ui32, handshake.name = "fork51"} : <i32>
    %365 = shrui %342#1, %364#7 {handshake.bb = 10 : ui32, handshake.name = "shrui1"} : <i32>
    %366 = buffer %342#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer2"} : <i32>
    %367 = buffer %365, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer22"} : <i32>
    %368 = buffer %367, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer23"} : <i32>
    %369 = xori %366, %368 {handshake.bb = 10 : ui32, handshake.name = "xori9"} : <i32>
    %370 = buffer %369, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer24"} : <i32>
    %371 = addi %370, %359#7 {handshake.bb = 10 : ui32, handshake.name = "addi23"} : <i32>
    %372 = buffer %371, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer25"} : <i32>
    %373:2 = fork [2] %372 {handshake.bb = 10 : ui32, handshake.name = "fork52"} : <i32>
    %374 = buffer %364#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer21"} : <i32>
    %375 = shrui %373#1, %374 {handshake.bb = 10 : ui32, handshake.name = "shrui2"} : <i32>
    %376 = buffer %373#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer26"} : <i32>
    %377 = buffer %375, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer27"} : <i32>
    %378 = buffer %377, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer28"} : <i32>
    %379 = xori %376, %378 {handshake.bb = 10 : ui32, handshake.name = "xori10"} : <i32>
    %380 = buffer %359#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer14"} : <i32>
    %381 = addi %379, %380 {handshake.bb = 10 : ui32, handshake.name = "addi24"} : <i32>
    %382 = buffer %381, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer29"} : <i32>
    %383 = buffer %382, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer30"} : <i32>
    %384:2 = fork [2] %383 {handshake.bb = 10 : ui32, handshake.name = "fork53"} : <i32>
    %385 = buffer %364#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer20"} : <i32>
    %386 = shrui %384#1, %385 {handshake.bb = 10 : ui32, handshake.name = "shrui3"} : <i32>
    %387 = buffer %384#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer31"} : <i32>
    %388 = buffer %386, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer32"} : <i32>
    %389 = buffer %388, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer33"} : <i32>
    %390 = xori %387, %389 {handshake.bb = 10 : ui32, handshake.name = "xori11"} : <i32>
    %391 = buffer %359#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer13"} : <i32>
    %392 = addi %390, %391 {handshake.bb = 10 : ui32, handshake.name = "addi25"} : <i32>
    %393 = buffer %392, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer34"} : <i32>
    %394:2 = fork [2] %393 {handshake.bb = 10 : ui32, handshake.name = "fork54"} : <i32>
    %395 = buffer %364#4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer19"} : <i32>
    %396 = buffer %394#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer37"} : <i32>
    %397 = shrui %396, %395 {handshake.bb = 10 : ui32, handshake.name = "shrui4"} : <i32>
    %398 = buffer %394#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer35"} : <i32>
    %399 = buffer %398, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer36"} : <i32>
    %400 = xori %399, %397 {handshake.bb = 10 : ui32, handshake.name = "xori12"} : <i32>
    %401 = buffer %359#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer12"} : <i32>
    %402 = buffer %400, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer38"} : <i32>
    %403 = buffer %402, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer39"} : <i32>
    %404 = addi %403, %401 {handshake.bb = 10 : ui32, handshake.name = "addi26"} : <i32>
    %405:2 = fork [2] %404 {handshake.bb = 10 : ui32, handshake.name = "fork55"} : <i32>
    %406 = buffer %364#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer18"} : <i32>
    %407 = buffer %405#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer41"} : <i32>
    %408 = shrui %407, %406 {handshake.bb = 10 : ui32, handshake.name = "shrui5"} : <i32>
    %409 = buffer %405#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer40"} : <i32>
    %410 = buffer %408, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer42"} : <i32>
    %411 = xori %409, %410 {handshake.bb = 10 : ui32, handshake.name = "xori13"} : <i32>
    %412 = buffer %359#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer11"} : <i32>
    %413 = buffer %411, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer43"} : <i32>
    %414 = addi %413, %412 {handshake.bb = 10 : ui32, handshake.name = "addi27"} : <i32>
    %415 = buffer %414, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer44"} : <i32>
    %416:2 = fork [2] %415 {handshake.bb = 10 : ui32, handshake.name = "fork56"} : <i32>
    %417 = buffer %364#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer17"} : <i32>
    %418 = buffer %416#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer46"} : <i32>
    %419 = shrui %418, %417 {handshake.bb = 10 : ui32, handshake.name = "shrui6"} : <i32>
    %420 = buffer %416#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer45"} : <i32>
    %421 = xori %420, %419 {handshake.bb = 10 : ui32, handshake.name = "xori14"} : <i32>
    %422 = buffer %359#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer10"} : <i32>
    %423 = buffer %421, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer47"} : <i32>
    %424 = buffer %423, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer48"} : <i32>
    %425 = addi %424, %422 {handshake.bb = 10 : ui32, handshake.name = "addi28"} : <i32>
    %426 = buffer %425, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer49"} : <i32>
    %427 = buffer %426, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer50"} : <i32>
    %428:2 = fork [2] %427 {handshake.bb = 10 : ui32, handshake.name = "fork57"} : <i32>
    %429 = buffer %364#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer16"} : <i32>
    %430 = shrui %428#1, %429 {handshake.bb = 10 : ui32, handshake.name = "shrui7"} : <i32>
    %431 = buffer %428#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer51"} : <i32>
    %432 = buffer %430, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer52"} : <i32>
    %433 = buffer %432, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer53"} : <i32>
    %434 = xori %431, %433 {handshake.bb = 10 : ui32, handshake.name = "xori15"} : <i32>
    %435 = buffer %359#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer9"} : <i32>
    %436 = buffer %434, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer54"} : <i32>
    %437 = addi %436, %435 {handshake.bb = 10 : ui32, handshake.name = "addi29"} : <i32>
    %438:2 = fork [2] %437 {handshake.bb = 10 : ui32, handshake.name = "fork58"} : <i32>
    %439 = buffer %364#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer15"} : <i32>
    %440 = buffer %438#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer57"} : <i32>
    %441 = buffer %440, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer58"} : <i32>
    %442 = shrui %441, %439 {handshake.bb = 10 : ui32, handshake.name = "shrui8"} : <i32>
    %443 = buffer %438#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer55"} : <i32>
    %444 = buffer %443, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer56"} : <i32>
    %445 = buffer %442, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer59"} : <i32>
    %446 = buffer %445, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer60"} : <i32>
    %447 = xori %444, %446 {handshake.bb = 10 : ui32, handshake.name = "xori16"} : <i32>
    %448 = buffer %359#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer8"} : <i32>
    %449 = addi %447, %448 {handshake.bb = 10 : ui32, handshake.name = "addi30"} : <i32>
    %450 = buffer %337, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer0"} : <i32>
    %451 = buffer %450, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer1"} : <i32>
    %452 = addi %451, %361 {handshake.bb = 10 : ui32, handshake.name = "addi31"} : <i32>
    %453 = buffer %452, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer63"} : <i32>
    %454 = buffer %453, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer64"} : <i32>
    %455:2 = fork [2] %454 {handshake.bb = 10 : ui32, handshake.name = "fork59"} : <i32>
    %456 = cmpi ne, %455#1, %353 {handshake.bb = 10 : ui32, handshake.name = "cmpi7"} : <i32>
    %457:5 = fork [5] %456 {handshake.bb = 10 : ui32, handshake.name = "fork60"} : <i1>
    %458 = buffer %455#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer65"} : <i32>
    %trueResult_72, %falseResult_73 = cond_br %457#4, %458 {handshake.bb = 10 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    sink %falseResult_73 {handshake.name = "sink21"} : <i32>
    %459 = buffer %449, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer61"} : <i32>
    %460 = buffer %459, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer62"} : <i32>
    %461 = buffer %457#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer66"} : <i1>
    %trueResult_74, %falseResult_75 = cond_br %461, %460 {handshake.bb = 10 : ui32, handshake.name = "cond_br44"} : <i1>, <i32>
    %462:2 = fork [2] %falseResult_75 {handshake.bb = 10 : ui32, handshake.name = "fork61"} : <i32>
    %trueResult_76, %falseResult_77 = cond_br %457#1, %346 {handshake.bb = 10 : ui32, handshake.name = "cond_br45"} : <i1>, <i3>
    %trueResult_78, %falseResult_79 = cond_br %457#0, %352#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br46"} : <i1>, <i9>
    sink %falseResult_79 {handshake.name = "sink22"} : <i9>
    %463 = buffer %result_70, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer5"} : <>
    %trueResult_80, %falseResult_81 = cond_br %457#2, %463 {handshake.bb = 10 : ui32, handshake.name = "cond_br47"} : <i1>, <>
    %464 = buffer %321, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer251"} : <i32>
    %465 = mux %474#1 [%464, %462#1] {handshake.bb = 11 : ui32, handshake.name = "mux18"} : <i1>, [<i32>, <i32>] to <i32>
    %466 = buffer %trueResult_62, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer252"} : <i32>
    %467 = mux %474#2 [%466, %462#0] {handshake.bb = 11 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %468 = buffer %trueResult_64, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer253"} : <i3>
    %469 = buffer %468, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer254"} : <i3>
    %470 = mux %474#0 [%469, %falseResult_77] {handshake.bb = 11 : ui32, handshake.name = "mux20"} : <i1>, [<i3>, <i3>] to <i3>
    %471:2 = fork [2] %470 {handshake.bb = 11 : ui32, handshake.name = "fork62"} : <i3>
    %result_82, %index_83 = control_merge [%trueResult_66, %falseResult_81]  {handshake.bb = 11 : ui32, handshake.name = "control_merge10"} : [<>, <>] to <>, <i1>
    %472 = buffer %index_83, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer264"} : <i1>
    %473 = buffer %472, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer265"} : <i1>
    %474:3 = fork [3] %473 {handshake.bb = 11 : ui32, handshake.name = "fork63"} : <i1>
    %475 = buffer %result_82, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer262"} : <>
    %476 = buffer %475, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer263"} : <>
    %477:3 = fork [3] %476 {handshake.bb = 11 : ui32, handshake.name = "fork64"} : <>
    %478 = constant %477#0 {handshake.bb = 11 : ui32, handshake.name = "constant44", value = 0 : i3} : <>, <i3>
    %479 = cmpi ne, %471#1, %478 {handshake.bb = 11 : ui32, handshake.name = "cmpi8"} : <i3>
    %480 = buffer %479, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer266"} : <i1>
    %481 = buffer %480, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer267"} : <i1>
    %482:5 = fork [5] %481 {handshake.bb = 11 : ui32, handshake.name = "fork65"} : <i1>
    %483 = buffer %467, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer261"} : <i32>
    %trueResult_84, %falseResult_85 = cond_br %482#1, %483 {handshake.bb = 11 : ui32, handshake.name = "cond_br48"} : <i1>, <i32>
    sink %falseResult_85 {handshake.name = "sink23"} : <i32>
    %484 = constant %477#1 {handshake.bb = 11 : ui32, handshake.name = "constant45", value = false} : <>, <i1>
    %trueResult_86, %falseResult_87 = cond_br %482#4, %484 {handshake.bb = 11 : ui32, handshake.name = "cond_br49"} : <i1>, <i1>
    sink %falseResult_87 {handshake.name = "sink24"} : <i1>
    %485 = extui %trueResult_86 {handshake.bb = 11 : ui32, handshake.name = "extui10"} : <i1> to <i32>
    %trueResult_88, %falseResult_89 = cond_br %482#0, %471#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br50"} : <i1>, <i3>
    sink %falseResult_89 {handshake.name = "sink25"} : <i3>
    %trueResult_90, %falseResult_91 = cond_br %482#2, %477#2 {handshake.bb = 11 : ui32, handshake.name = "cond_br51"} : <i1>, <>
    %486 = buffer %465, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer259"} : <i32>
    %487 = buffer %486, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer260"} : <i32>
    %trueResult_92, %falseResult_93 = cond_br %482#3, %487 {handshake.bb = 11 : ui32, handshake.name = "cond_br52"} : <i1>, <i32>
    sink %trueResult_92 {handshake.name = "sink26"} : <i32>
    %488 = buffer %trueResult_96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer88"} : <i32>
    %489 = buffer %488, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer89"} : <i32>
    %490 = mux %507#1 [%trueResult_84, %489] {handshake.bb = 12 : ui32, handshake.name = "mux21"} : <i1>, [<i32>, <i32>] to <i32>
    %491 = buffer %490, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer77"} : <i32>
    %492 = buffer %491, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer78"} : <i32>
    %493:2 = fork [2] %492 {handshake.bb = 12 : ui32, handshake.name = "fork66"} : <i32>
    %494 = buffer %507#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer83"} : <i1>
    %495 = buffer %trueResult_98, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer90"} : <i32>
    %496 = buffer %495, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer91"} : <i32>
    %497 = mux %494 [%485, %496] {handshake.bb = 12 : ui32, handshake.name = "mux22"} : <i1>, [<i32>, <i32>] to <i32>
    %498 = buffer %trueResult_100, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer92"} : <i3>
    %499 = buffer %498, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer93"} : <i3>
    %500 = mux %507#0 [%trueResult_88, %499] {handshake.bb = 12 : ui32, handshake.name = "mux23"} : <i1>, [<i3>, <i3>] to <i3>
    %501 = buffer %500, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer79"} : <i3>
    %502 = buffer %501, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer80"} : <i3>
    %503:2 = fork [2] %502 {handshake.bb = 12 : ui32, handshake.name = "fork67"} : <i3>
    %504 = extui %503#1 {handshake.bb = 12 : ui32, handshake.name = "extui11"} : <i3> to <i32>
    %505 = buffer %trueResult_102, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer94"} : <>
    %506 = buffer %505, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer95"} : <>
    %result_94, %index_95 = control_merge [%trueResult_90, %506]  {handshake.bb = 12 : ui32, handshake.name = "control_merge11"} : [<>, <>] to <>, <i1>
    %507:3 = fork [3] %index_95 {handshake.bb = 12 : ui32, handshake.name = "fork68"} : <i1>
    %508 = source {handshake.bb = 12 : ui32, handshake.name = "source23"} : <>
    %509 = constant %508 {handshake.bb = 12 : ui32, handshake.name = "constant41", value = 40503 : i32} : <>, <i32>
    %510 = source {handshake.bb = 12 : ui32, handshake.name = "source24"} : <>
    %511 = constant %510 {handshake.bb = 12 : ui32, handshake.name = "constant42", value = 1 : i32} : <>, <i32>
    %512 = source {handshake.bb = 12 : ui32, handshake.name = "source25"} : <>
    %513 = constant %512 {handshake.bb = 12 : ui32, handshake.name = "constant43", value = 3 : i32} : <>, <i32>
    %514 = shrui %493#1, %513 {handshake.bb = 12 : ui32, handshake.name = "shrui9"} : <i32>
    %515 = xori %493#0, %514 {handshake.bb = 12 : ui32, handshake.name = "xori17"} : <i32>
    %516 = buffer %515, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer84"} : <i32>
    %517 = buffer %516, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer85"} : <i32>
    %518 = addi %517, %509 {handshake.bb = 12 : ui32, handshake.name = "addi32"} : <i32>
    %519 = addi %497, %511 {handshake.bb = 12 : ui32, handshake.name = "addi33"} : <i32>
    %520 = buffer %519, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer86"} : <i32>
    %521 = buffer %520, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer87"} : <i32>
    %522:2 = fork [2] %521 {handshake.bb = 12 : ui32, handshake.name = "fork69"} : <i32>
    %523 = cmpi ne, %522#1, %504 {handshake.bb = 12 : ui32, handshake.name = "cmpi9"} : <i32>
    %524:4 = fork [4] %523 {handshake.bb = 12 : ui32, handshake.name = "fork70"} : <i1>
    %trueResult_96, %falseResult_97 = cond_br %524#3, %518 {handshake.bb = 12 : ui32, handshake.name = "cond_br53"} : <i1>, <i32>
    %trueResult_98, %falseResult_99 = cond_br %524#2, %522#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br54"} : <i1>, <i32>
    sink %falseResult_99 {handshake.name = "sink27"} : <i32>
    %trueResult_100, %falseResult_101 = cond_br %524#0, %503#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br55"} : <i1>, <i3>
    sink %falseResult_101 {handshake.name = "sink28"} : <i3>
    %525 = buffer %result_94, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer81"} : <>
    %526 = buffer %525, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer82"} : <>
    %trueResult_102, %falseResult_103 = cond_br %524#1, %526 {handshake.bb = 12 : ui32, handshake.name = "cond_br56"} : <i1>, <>
    %527 = buffer %falseResult_55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer242"} : <i32>
    %528 = buffer %falseResult_93, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer268"} : <i32>
    %529 = buffer %index_105, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer269"} : <i2>
    %530 = mux %529 [%527, %528, %falseResult_97] {handshake.bb = 13 : ui32, handshake.name = "mux24"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_104, %index_105 = control_merge [%falseResult_59, %falseResult_91, %falseResult_103]  {handshake.bb = 13 : ui32, handshake.name = "control_merge12"} : [<>, <>, <>] to <>, <i2>
    sink %result_104 {handshake.name = "sink29"} : <>
    end {handshake.bb = 13 : ui32, handshake.name = "end0"} %530, %0#0 : <i32>, <>
  }
}

