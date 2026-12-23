module {
  handshake.func @twoloops(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [10 : ui32], "1" = [12 : ui32], "2" = [3 : ui32], "3" = [6 : ui32]}>, resNames = ["out0", "end"]} {
    %0:2 = fork [2] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer121"} : <i1>
    %6 = buffer %5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 0 : ui32, handshake.name = "buffer122"} : <i1>
    %7:3 = fork [3] %6 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %7#2, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %7#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink0"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %7#0, %0#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %8 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer123"} : <i32>
    %9 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer124"} : <i32>
    %10:3 = fork [3] %9 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %11 = trunci %10#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i3>
    %12 = constant %15#0 {handshake.bb = 1 : ui32, handshake.name = "constant1", value = -1 : i3} : <>, <i3>
    %13:2 = fork [2] %trueResult_2 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %14 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %15:2 = fork [2] %14 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %16 = constant %15#1 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = 7 : i32} : <>, <i32>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %18 = constant %17 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = -1 : i32} : <>, <i32>
    %19 = addi %10#2, %18 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %20 = andi %11, %12 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i3>
    %21 = cmpi ult, %19, %16 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %22 = buffer %21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer126"} : <i1>
    %23 = buffer %22, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer127"} : <i1>
    %24:5 = fork [5] %23 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %25 = constant %13#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %24#1, %25 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i1>
    sink %falseResult_5 {handshake.name = "sink2"} : <i1>
    %26 = buffer %trueResult_4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer128"} : <i1>
    %27 = extui %26 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %28:2 = fork [2] %27 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %24#4, %8 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %29 = buffer %20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer125"} : <i3>
    %trueResult_8, %falseResult_9 = cond_br %24#0, %29 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <i3>
    %trueResult_10, %falseResult_11 = cond_br %24#3, %13#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %trueResult_12, %falseResult_13 = cond_br %24#2, %10#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %30 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer132"} : <i3>
    %31:2 = fork [2] %30 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i3>
    %32 = extui %31#1 {handshake.bb = 2 : ui32, handshake.name = "extui1"} : <i3> to <i32>
    %33:2 = fork [2] %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %34 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %35 = constant %34 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 3 : i32} : <>, <i32>
    %36:2 = fork [2] %35 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %37 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %38 = constant %37 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = -8 : i32} : <>, <i32>
    %39 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer131"} : <i32>
    %40 = subi %39, %32 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer133"} : <i32>
    %42:2 = fork [2] %41 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %43 = addi %42#1, %38 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %44 = shrui %43, %36#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %45 = shli %44, %36#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %46 = constant %33#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %47 = extui %46 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %48 = buffer %63#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer66"} : <i1>
    %49 = mux %48 [%falseResult_7, %trueResult_14] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer55"} : <i32>
    %51:2 = fork [2] %50 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %52 = mux %63#2 [%47, %trueResult_16] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer56"} : <i32>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer57"} : <i32>
    %55:9 = fork [9] %54 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %56 = buffer %trueResult_18, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer104"} : <i3>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer105"} : <i3>
    %58 = mux %63#0 [%31#0, %57] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %59 = mux %63#3 [%42#0, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer60"} : <i32>
    %61:2 = fork [2] %60 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %62 = mux %63#4 [%45, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%33#1, %trueResult_24]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %63:5 = fork [5] %index {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i1>
    %64 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %65 = constant %64 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 8 : i32} : <>, <i32>
    %66 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %67 = constant %66 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 6 : i32} : <>, <i32>
    %68 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %69 = constant %68 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 5 : i32} : <>, <i32>
    %70 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %71 = constant %70 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 4 : i32} : <>, <i32>
    %72 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %73 = constant %72 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = 2 : i32} : <>, <i32>
    %74 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %75 = constant %74 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 1 : i32} : <>, <i32>
    %76 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %77 = constant %76 {handshake.bb = 3 : ui32, handshake.name = "constant25", value = 3 : i32} : <>, <i32>
    %78 = source {handshake.bb = 3 : ui32, handshake.name = "source12"} : <>
    %79 = constant %78 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 7 : i32} : <>, <i32>
    %80:9 = fork [9] %79 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %81 = shli %51#1, %80#8 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %82 = xori %51#0, %81 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %83 = buffer %55#8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer58"} : <i32>
    %84 = buffer %82, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer74"} : <i32>
    %85 = buffer %84, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer75"} : <i32>
    %86 = addi %85, %83 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %87:2 = fork [2] %86 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %88 = addi %55#7, %75 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %89 = buffer %80#7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer73"} : <i32>
    %90 = shli %87#1, %89 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %91 = buffer %87#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer76"} : <i32>
    %92 = xori %91, %90 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %93 = buffer %88, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer77"} : <i32>
    %94 = buffer %92, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer78"} : <i32>
    %95 = addi %94, %93 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %96 = buffer %95, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer79"} : <i32>
    %97:2 = fork [2] %96 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %98 = addi %55#6, %73 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %99 = buffer %80#6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer72"} : <i32>
    %100 = shli %97#1, %99 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %101 = xori %97#0, %100 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %102 = buffer %98, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer80"} : <i32>
    %103 = addi %101, %102 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %104 = buffer %103, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer81"} : <i32>
    %105 = buffer %104, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer82"} : <i32>
    %106:2 = fork [2] %105 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %107 = addi %55#5, %77 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %108 = buffer %80#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer71"} : <i32>
    %109 = shli %106#1, %108 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %110 = xori %106#0, %109 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %111 = buffer %107, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer83"} : <i32>
    %112 = buffer %111, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer84"} : <i32>
    %113 = buffer %110, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer85"} : <i32>
    %114 = buffer %113, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer86"} : <i32>
    %115 = addi %114, %112 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %116:2 = fork [2] %115 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %117 = addi %55#4, %71 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %118 = buffer %80#4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer70"} : <i32>
    %119 = shli %116#1, %118 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i32>
    %120 = buffer %116#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer87"} : <i32>
    %121 = buffer %119, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer89"} : <i32>
    %122 = xori %120, %121 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %123 = buffer %117, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer88"} : <i32>
    %124 = addi %122, %123 {handshake.bb = 3 : ui32, handshake.name = "addi10"} : <i32>
    %125 = buffer %124, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer90"} : <i32>
    %126:2 = fork [2] %125 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %127 = addi %55#3, %69 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i32>
    %128 = buffer %80#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer69"} : <i32>
    %129 = shli %126#1, %128 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i32>
    %130 = xori %126#0, %129 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %131 = buffer %127, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer91"} : <i32>
    %132 = buffer %130, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer92"} : <i32>
    %133 = addi %132, %131 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i32>
    %134 = buffer %133, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer93"} : <i32>
    %135:2 = fork [2] %134 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %136 = addi %55#2, %67 {handshake.bb = 3 : ui32, handshake.name = "addi13"} : <i32>
    %137 = buffer %80#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer68"} : <i32>
    %138 = shli %135#1, %137 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i32>
    %139 = xori %135#0, %138 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %140 = buffer %136, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer94"} : <i32>
    %141 = addi %139, %140 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i32>
    %142 = buffer %141, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer95"} : <i32>
    %143 = buffer %142, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer96"} : <i32>
    %144:2 = fork [2] %143 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %145 = addi %55#1, %80#1 {handshake.bb = 3 : ui32, handshake.name = "addi15"} : <i32>
    %146 = buffer %80#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer67"} : <i32>
    %147 = shli %144#1, %146 {handshake.bb = 3 : ui32, handshake.name = "shli8"} : <i32>
    %148 = xori %144#0, %147 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %149 = buffer %145, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer97"} : <i32>
    %150 = addi %148, %149 {handshake.bb = 3 : ui32, handshake.name = "addi16"} : <i32>
    %151 = addi %55#0, %65 {handshake.bb = 3 : ui32, handshake.name = "addi17"} : <i32>
    %152:2 = fork [2] %151 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %153 = cmpi ne, %152#1, %61#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %154 = buffer %153, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer101"} : <i1>
    %155 = buffer %154, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer102"} : <i1>
    %156:6 = fork [6] %155 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i1>
    %157 = buffer %150, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer98"} : <i32>
    %158 = buffer %157, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer99"} : <i32>
    %159 = buffer %156#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer103"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %159, %158 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %160 = buffer %152#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer100"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %156#4, %160 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_17 {handshake.name = "sink5"} : <i32>
    %161 = buffer %58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer59"} : <i3>
    %trueResult_18, %falseResult_19 = cond_br %156#0, %161 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i3>
    %162 = buffer %61#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer61"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %156#3, %162 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink6"} : <i32>
    %163 = buffer %62, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer62"} : <i32>
    %164 = buffer %163, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer63"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %156#2, %164 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %165 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer64"} : <>
    %166 = buffer %165, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer65"} : <>
    %trueResult_24, %falseResult_25 = cond_br %156#1, %166 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <>
    %167 = source {handshake.bb = 4 : ui32, handshake.name = "source13"} : <>
    %168 = constant %167 {handshake.bb = 4 : ui32, handshake.name = "constant27", value = 8 : i32} : <>, <i32>
    %169 = addi %falseResult_23, %168 {handshake.bb = 4 : ui32, handshake.name = "addi18"} : <i32>
    %170:2 = fork [2] %falseResult_15 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i32>
    %171 = mux %180#1 [%28#0, %170#1] {handshake.bb = 5 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %172 = buffer %trueResult_6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer129"} : <i32>
    %173 = mux %180#2 [%172, %170#0] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %174 = buffer %169, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer134"} : <i32>
    %175 = mux %180#3 [%28#1, %174] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %176 = mux %180#0 [%trueResult_8, %falseResult_19] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i3>, <i3>] to <i3>
    %177:2 = fork [2] %176 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i3>
    %178 = buffer %trueResult_10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer130"} : <>
    %result_26, %index_27 = control_merge [%178, %falseResult_25]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %179 = buffer %index_27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer137"} : <i1>
    %180:4 = fork [4] %179 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i1>
    %181 = buffer %result_26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer136"} : <>
    %182:3 = fork [3] %181 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <>
    %183 = constant %182#0 {handshake.bb = 5 : ui32, handshake.name = "constant4", value = 0 : i3} : <>, <i3>
    %184 = cmpi ne, %177#1, %183 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i3>
    %185 = buffer %184, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer138"} : <i1>
    %186 = buffer %185, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer139"} : <i1>
    %187:6 = fork [6] %186 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %187#1, %173 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink8"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %187#2, %175 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_31 {handshake.name = "sink9"} : <i32>
    %188 = constant %182#1 {handshake.bb = 5 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %trueResult_32, %falseResult_33 = cond_br %187#5, %188 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i1>
    sink %falseResult_33 {handshake.name = "sink10"} : <i1>
    %189 = extui %trueResult_32 {handshake.bb = 5 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %trueResult_34, %falseResult_35 = cond_br %187#0, %177#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i3>
    sink %falseResult_35 {handshake.name = "sink11"} : <i3>
    %trueResult_36, %falseResult_37 = cond_br %187#3, %182#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <>
    %190 = buffer %171, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer135"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %187#4, %190 {handshake.bb = 5 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink12"} : <i32>
    %191 = buffer %trueResult_42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer113"} : <i32>
    %192 = buffer %191, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer114"} : <i32>
    %193 = mux %211#1 [%trueResult_28, %192] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %194 = buffer %193, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer106"} : <i32>
    %195 = buffer %194, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer107"} : <i32>
    %196:2 = fork [2] %195 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i32>
    %197 = buffer %trueResult_44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer115"} : <i32>
    %198 = buffer %197, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer116"} : <i32>
    %199 = mux %211#2 [%trueResult_30, %198] {handshake.bb = 6 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %200 = buffer %199, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer108"} : <i32>
    %201:2 = fork [2] %200 {handshake.bb = 6 : ui32, handshake.name = "fork32"} : <i32>
    %202 = buffer %trueResult_46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer117"} : <i32>
    %203 = mux %211#3 [%189, %202] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %204 = buffer %trueResult_48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer118"} : <i3>
    %205 = mux %211#0 [%trueResult_34, %204] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i3>, <i3>] to <i3>
    %206 = buffer %205, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer111"} : <i3>
    %207:2 = fork [2] %206 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i3>
    %208 = extui %207#1 {handshake.bb = 6 : ui32, handshake.name = "extui4"} : <i3> to <i32>
    %209 = buffer %trueResult_50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer119"} : <>
    %210 = buffer %209, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer120"} : <>
    %result_40, %index_41 = control_merge [%trueResult_36, %210]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %211:4 = fork [4] %index_41 {handshake.bb = 6 : ui32, handshake.name = "fork34"} : <i1>
    %212 = source {handshake.bb = 6 : ui32, handshake.name = "source14"} : <>
    %213 = constant %212 {handshake.bb = 6 : ui32, handshake.name = "constant29", value = 1 : i32} : <>, <i32>
    %214:2 = fork [2] %213 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i32>
    %215 = source {handshake.bb = 6 : ui32, handshake.name = "source15"} : <>
    %216 = constant %215 {handshake.bb = 6 : ui32, handshake.name = "constant30", value = 7 : i32} : <>, <i32>
    %217 = shli %196#1, %216 {handshake.bb = 6 : ui32, handshake.name = "shli9"} : <i32>
    %218 = xori %196#0, %217 {handshake.bb = 6 : ui32, handshake.name = "xori8"} : <i32>
    %219 = addi %218, %201#1 {handshake.bb = 6 : ui32, handshake.name = "addi19"} : <i32>
    %220 = addi %201#0, %214#1 {handshake.bb = 6 : ui32, handshake.name = "addi20"} : <i32>
    %221 = buffer %203, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer109"} : <i32>
    %222 = buffer %221, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer110"} : <i32>
    %223 = addi %222, %214#0 {handshake.bb = 6 : ui32, handshake.name = "addi21"} : <i32>
    %224:2 = fork [2] %223 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i32>
    %225 = cmpi ne, %224#1, %208 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %226:5 = fork [5] %225 {handshake.bb = 6 : ui32, handshake.name = "fork37"} : <i1>
    %trueResult_42, %falseResult_43 = cond_br %226#4, %219 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_44, %falseResult_45 = cond_br %226#3, %220 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_45 {handshake.name = "sink13"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %226#2, %224#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %falseResult_47 {handshake.name = "sink14"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %226#0, %207#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i3>
    sink %falseResult_49 {handshake.name = "sink15"} : <i3>
    %227 = buffer %result_40, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer112"} : <>
    %trueResult_50, %falseResult_51 = cond_br %226#1, %227 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %228 = buffer %falseResult_39, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer140"} : <i32>
    %229 = mux %index_53 [%falseResult, %228, %falseResult_43] {handshake.bb = 7 : ui32, handshake.name = "mux13"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %230 = buffer %229, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer141"} : <i32>
    %231:2 = fork [2] %230 {handshake.bb = 7 : ui32, handshake.name = "fork38"} : <i32>
    %232 = trunci %231#0 {handshake.bb = 7 : ui32, handshake.name = "trunci1"} : <i32> to <i8>
    %233 = constant %234 {handshake.bb = 7 : ui32, handshake.name = "constant6", value = -1 : i8} : <>, <i8>
    %result_52, %index_53 = control_merge [%falseResult_3, %falseResult_37, %falseResult_51]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    %234 = source {handshake.bb = 7 : ui32, handshake.name = "source16"} : <>
    %235 = source {handshake.bb = 7 : ui32, handshake.name = "source17"} : <>
    %236 = andi %232, %233 {handshake.bb = 7 : ui32, handshake.name = "andi1"} : <i8>
    %237 = buffer %236, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer143"} : <i8>
    %238:2 = fork [2] %237 {handshake.bb = 7 : ui32, handshake.name = "fork39"} : <i8>
    %239 = constant %235 {handshake.bb = 7 : ui32, handshake.name = "constant7", value = 0 : i8} : <>, <i8>
    %240 = cmpi ugt, %238#1, %239 {handshake.bb = 7 : ui32, handshake.name = "cmpi5"} : <i8>
    %241 = buffer %240, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer144"} : <i1>
    %242:3 = fork [3] %241 {handshake.bb = 7 : ui32, handshake.name = "fork40"} : <i1>
    %243 = buffer %231#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer142"} : <i32>
    %trueResult_54, %falseResult_55 = cond_br %242#1, %243 {handshake.bb = 7 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    %trueResult_56, %falseResult_57 = cond_br %242#0, %238#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br36"} : <i1>, <i8>
    sink %falseResult_57 {handshake.name = "sink16"} : <i8>
    %trueResult_58, %falseResult_59 = cond_br %242#2, %result_52 {handshake.bb = 7 : ui32, handshake.name = "cond_br37"} : <i1>, <>
    %244 = buffer %trueResult_54, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer145"} : <i32>
    %245 = buffer %trueResult_56, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer146"} : <i8>
    %246 = buffer %245, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer148"} : <i8>
    %247:3 = fork [3] %246 {handshake.bb = 8 : ui32, handshake.name = "fork41"} : <i8>
    %248 = extui %247#2 {handshake.bb = 8 : ui32, handshake.name = "extui5"} : <i8> to <i10>
    %249 = constant %256 {handshake.bb = 8 : ui32, handshake.name = "constant8", value = -1 : i10} : <>, <i10>
    %250 = trunci %247#0 {handshake.bb = 8 : ui32, handshake.name = "trunci2"} : <i8> to <i3>
    %251 = constant %255#1 {handshake.bb = 8 : ui32, handshake.name = "constant9", value = -1 : i3} : <>, <i3>
    %252 = buffer %trueResult_58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer149"} : <>
    %253:2 = fork [2] %252 {handshake.bb = 8 : ui32, handshake.name = "fork42"} : <>
    %254 = source {handshake.bb = 8 : ui32, handshake.name = "source18"} : <>
    %255:2 = fork [2] %254 {handshake.bb = 8 : ui32, handshake.name = "fork43"} : <>
    %256 = source {handshake.bb = 8 : ui32, handshake.name = "source19"} : <>
    %257 = addi %248, %249 {handshake.bb = 8 : ui32, handshake.name = "addi22"} : <i10>
    %258 = andi %250, %251 {handshake.bb = 8 : ui32, handshake.name = "andi2"} : <i3>
    %259 = constant %255#0 {handshake.bb = 8 : ui32, handshake.name = "constant10", value = 7 : i10} : <>, <i10>
    %260 = buffer %257, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer150"} : <i10>
    %261 = cmpi ult, %260, %259 {handshake.bb = 8 : ui32, handshake.name = "cmpi6"} : <i10>
    %262 = buffer %261, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer151"} : <i1>
    %263:5 = fork [5] %262 {handshake.bb = 8 : ui32, handshake.name = "fork44"} : <i1>
    %264 = constant %253#0 {handshake.bb = 8 : ui32, handshake.name = "constant11", value = false} : <>, <i1>
    %trueResult_60, %falseResult_61 = cond_br %263#3, %264 {handshake.bb = 8 : ui32, handshake.name = "cond_br38"} : <i1>, <i1>
    sink %falseResult_61 {handshake.name = "sink18"} : <i1>
    %265 = buffer %trueResult_60, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer152"} : <i1>
    %266 = extui %265 {handshake.bb = 8 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %267 = buffer %244, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer147"} : <i32>
    %trueResult_62, %falseResult_63 = cond_br %263#1, %267 {handshake.bb = 8 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %trueResult_64, %falseResult_65 = cond_br %263#4, %258 {handshake.bb = 8 : ui32, handshake.name = "cond_br40"} : <i1>, <i3>
    %trueResult_66, %falseResult_67 = cond_br %263#2, %253#1 {handshake.bb = 8 : ui32, handshake.name = "cond_br41"} : <i1>, <>
    %trueResult_68, %falseResult_69 = cond_br %263#0, %247#1 {handshake.bb = 8 : ui32, handshake.name = "cond_br42"} : <i1>, <i8>
    sink %trueResult_68 {handshake.name = "sink19"} : <i8>
    %268 = buffer %falseResult_69, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer155"} : <i8>
    %269 = extui %268 {handshake.bb = 9 : ui32, handshake.name = "extui7"} : <i8> to <i9>
    %270:2 = fork [2] %falseResult_65 {handshake.bb = 9 : ui32, handshake.name = "fork45"} : <i3>
    %271 = buffer %270#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer156"} : <i3>
    %272 = extui %271 {handshake.bb = 9 : ui32, handshake.name = "extui8"} : <i3> to <i9>
    %273:2 = fork [2] %falseResult_67 {handshake.bb = 9 : ui32, handshake.name = "fork46"} : <>
    %274 = subi %269, %272 {handshake.bb = 9 : ui32, handshake.name = "subi1"} : <i9>
    %275 = constant %273#0 {handshake.bb = 9 : ui32, handshake.name = "constant12", value = false} : <>, <i1>
    %276 = extui %275 {handshake.bb = 9 : ui32, handshake.name = "extui9"} : <i1> to <i32>
    %277 = buffer %trueResult_72, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer40"} : <i32>
    %278 = mux %290#2 [%276, %277] {handshake.bb = 10 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %279 = mux %290#3 [%falseResult_63, %trueResult_74] {handshake.bb = 10 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %280 = buffer %279, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer0"} : <i32>
    %281:2 = fork [2] %280 {handshake.bb = 10 : ui32, handshake.name = "fork47"} : <i32>
    %282 = buffer %trueResult_76, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer41"} : <i3>
    %283 = mux %290#1 [%270#1, %282] {handshake.bb = 10 : ui32, handshake.name = "mux16"} : <i1>, [<i3>, <i3>] to <i3>
    %284 = buffer %trueResult_78, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer42"} : <i9>
    %285 = mux %290#0 [%274, %284] {handshake.bb = 10 : ui32, handshake.name = "mux17"} : <i1>, [<i9>, <i9>] to <i9>
    %286 = buffer %285, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer2"} : <i9>
    %287:2 = fork [2] %286 {handshake.bb = 10 : ui32, handshake.name = "fork48"} : <i9>
    %288 = extsi %287#1 {handshake.bb = 10 : ui32, handshake.name = "extsi0"} : <i9> to <i32>
    %result_70, %index_71 = control_merge [%273#1, %trueResult_80]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %289 = buffer %index_71, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer5"} : <i1>
    %290:4 = fork [4] %289 {handshake.bb = 10 : ui32, handshake.name = "fork49"} : <i1>
    %291 = source {handshake.bb = 10 : ui32, handshake.name = "source20"} : <>
    %292 = constant %291 {handshake.bb = 10 : ui32, handshake.name = "constant37", value = 40503 : i32} : <>, <i32>
    %293:8 = fork [8] %292 {handshake.bb = 10 : ui32, handshake.name = "fork50"} : <i32>
    %294 = source {handshake.bb = 10 : ui32, handshake.name = "source21"} : <>
    %295 = constant %294 {handshake.bb = 10 : ui32, handshake.name = "constant38", value = 8 : i32} : <>, <i32>
    %296 = source {handshake.bb = 10 : ui32, handshake.name = "source22"} : <>
    %297 = constant %296 {handshake.bb = 10 : ui32, handshake.name = "constant39", value = 3 : i32} : <>, <i32>
    %298:8 = fork [8] %297 {handshake.bb = 10 : ui32, handshake.name = "fork51"} : <i32>
    %299 = shrui %281#1, %298#7 {handshake.bb = 10 : ui32, handshake.name = "shrui1"} : <i32>
    %300 = xori %281#0, %299 {handshake.bb = 10 : ui32, handshake.name = "xori9"} : <i32>
    %301 = buffer %300, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer19"} : <i32>
    %302 = buffer %301, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer20"} : <i32>
    %303 = addi %302, %293#7 {handshake.bb = 10 : ui32, handshake.name = "addi23"} : <i32>
    %304:2 = fork [2] %303 {handshake.bb = 10 : ui32, handshake.name = "fork52"} : <i32>
    %305 = buffer %298#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer18"} : <i32>
    %306 = shrui %304#1, %305 {handshake.bb = 10 : ui32, handshake.name = "shrui2"} : <i32>
    %307 = xori %304#0, %306 {handshake.bb = 10 : ui32, handshake.name = "xori10"} : <i32>
    %308 = addi %307, %293#6 {handshake.bb = 10 : ui32, handshake.name = "addi24"} : <i32>
    %309 = buffer %308, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer21"} : <i32>
    %310 = buffer %309, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer22"} : <i32>
    %311:2 = fork [2] %310 {handshake.bb = 10 : ui32, handshake.name = "fork53"} : <i32>
    %312 = buffer %298#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer17"} : <i32>
    %313 = shrui %311#1, %312 {handshake.bb = 10 : ui32, handshake.name = "shrui3"} : <i32>
    %314 = xori %311#0, %313 {handshake.bb = 10 : ui32, handshake.name = "xori11"} : <i32>
    %315 = buffer %293#5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer11"} : <i32>
    %316 = buffer %314, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer23"} : <i32>
    %317 = buffer %316, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer24"} : <i32>
    %318 = addi %317, %315 {handshake.bb = 10 : ui32, handshake.name = "addi25"} : <i32>
    %319:2 = fork [2] %318 {handshake.bb = 10 : ui32, handshake.name = "fork54"} : <i32>
    %320 = buffer %298#4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer16"} : <i32>
    %321 = shrui %319#1, %320 {handshake.bb = 10 : ui32, handshake.name = "shrui4"} : <i32>
    %322 = xori %319#0, %321 {handshake.bb = 10 : ui32, handshake.name = "xori12"} : <i32>
    %323 = buffer %293#4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer10"} : <i32>
    %324 = addi %322, %323 {handshake.bb = 10 : ui32, handshake.name = "addi26"} : <i32>
    %325 = buffer %324, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer25"} : <i32>
    %326 = buffer %325, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer26"} : <i32>
    %327:2 = fork [2] %326 {handshake.bb = 10 : ui32, handshake.name = "fork55"} : <i32>
    %328 = buffer %298#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer15"} : <i32>
    %329 = shrui %327#1, %328 {handshake.bb = 10 : ui32, handshake.name = "shrui5"} : <i32>
    %330 = xori %327#0, %329 {handshake.bb = 10 : ui32, handshake.name = "xori13"} : <i32>
    %331 = buffer %293#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer9"} : <i32>
    %332 = addi %330, %331 {handshake.bb = 10 : ui32, handshake.name = "addi27"} : <i32>
    %333:2 = fork [2] %332 {handshake.bb = 10 : ui32, handshake.name = "fork56"} : <i32>
    %334 = buffer %298#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer14"} : <i32>
    %335 = shrui %333#1, %334 {handshake.bb = 10 : ui32, handshake.name = "shrui6"} : <i32>
    %336 = buffer %333#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer27"} : <i32>
    %337 = buffer %336, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer28"} : <i32>
    %338 = buffer %335, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer29"} : <i32>
    %339 = buffer %338, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer30"} : <i32>
    %340 = xori %337, %339 {handshake.bb = 10 : ui32, handshake.name = "xori14"} : <i32>
    %341 = buffer %293#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer8"} : <i32>
    %342 = addi %340, %341 {handshake.bb = 10 : ui32, handshake.name = "addi28"} : <i32>
    %343:2 = fork [2] %342 {handshake.bb = 10 : ui32, handshake.name = "fork57"} : <i32>
    %344 = buffer %298#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer13"} : <i32>
    %345 = buffer %343#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer32"} : <i32>
    %346 = shrui %345, %344 {handshake.bb = 10 : ui32, handshake.name = "shrui7"} : <i32>
    %347 = buffer %343#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer31"} : <i32>
    %348 = xori %347, %346 {handshake.bb = 10 : ui32, handshake.name = "xori15"} : <i32>
    %349 = buffer %293#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer7"} : <i32>
    %350 = buffer %348, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer33"} : <i32>
    %351 = buffer %350, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer34"} : <i32>
    %352 = addi %351, %349 {handshake.bb = 10 : ui32, handshake.name = "addi29"} : <i32>
    %353:2 = fork [2] %352 {handshake.bb = 10 : ui32, handshake.name = "fork58"} : <i32>
    %354 = buffer %298#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer12"} : <i32>
    %355 = shrui %353#1, %354 {handshake.bb = 10 : ui32, handshake.name = "shrui8"} : <i32>
    %356 = xori %353#0, %355 {handshake.bb = 10 : ui32, handshake.name = "xori16"} : <i32>
    %357 = buffer %293#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer6"} : <i32>
    %358 = addi %356, %357 {handshake.bb = 10 : ui32, handshake.name = "addi30"} : <i32>
    %359 = addi %278, %295 {handshake.bb = 10 : ui32, handshake.name = "addi31"} : <i32>
    %360 = buffer %359, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer37"} : <i32>
    %361 = buffer %360, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer38"} : <i32>
    %362:2 = fork [2] %361 {handshake.bb = 10 : ui32, handshake.name = "fork59"} : <i32>
    %363 = cmpi ne, %362#1, %288 {handshake.bb = 10 : ui32, handshake.name = "cmpi7"} : <i32>
    %364:5 = fork [5] %363 {handshake.bb = 10 : ui32, handshake.name = "fork60"} : <i1>
    %trueResult_72, %falseResult_73 = cond_br %364#4, %362#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    sink %falseResult_73 {handshake.name = "sink21"} : <i32>
    %365 = buffer %358, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer35"} : <i32>
    %366 = buffer %365, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer36"} : <i32>
    %367 = buffer %364#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer39"} : <i1>
    %trueResult_74, %falseResult_75 = cond_br %367, %366 {handshake.bb = 10 : ui32, handshake.name = "cond_br44"} : <i1>, <i32>
    %368:2 = fork [2] %falseResult_75 {handshake.bb = 10 : ui32, handshake.name = "fork61"} : <i32>
    %369 = buffer %283, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer1"} : <i3>
    %trueResult_76, %falseResult_77 = cond_br %364#1, %369 {handshake.bb = 10 : ui32, handshake.name = "cond_br45"} : <i1>, <i3>
    %trueResult_78, %falseResult_79 = cond_br %364#0, %287#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br46"} : <i1>, <i9>
    sink %falseResult_79 {handshake.name = "sink22"} : <i9>
    %370 = buffer %result_70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer3"} : <>
    %371 = buffer %370, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer4"} : <>
    %trueResult_80, %falseResult_81 = cond_br %364#2, %371 {handshake.bb = 10 : ui32, handshake.name = "cond_br47"} : <i1>, <>
    %372 = mux %379#1 [%266, %368#1] {handshake.bb = 11 : ui32, handshake.name = "mux18"} : <i1>, [<i32>, <i32>] to <i32>
    %373 = mux %379#2 [%trueResult_62, %368#0] {handshake.bb = 11 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %374 = buffer %trueResult_64, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer153"} : <i3>
    %375 = mux %379#0 [%374, %falseResult_77] {handshake.bb = 11 : ui32, handshake.name = "mux20"} : <i1>, [<i3>, <i3>] to <i3>
    %376:2 = fork [2] %375 {handshake.bb = 11 : ui32, handshake.name = "fork62"} : <i3>
    %377 = buffer %trueResult_66, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer154"} : <>
    %result_82, %index_83 = control_merge [%377, %falseResult_81]  {handshake.bb = 11 : ui32, handshake.name = "control_merge10"} : [<>, <>] to <>, <i1>
    %378 = buffer %index_83, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer158"} : <i1>
    %379:3 = fork [3] %378 {handshake.bb = 11 : ui32, handshake.name = "fork63"} : <i1>
    %380:3 = fork [3] %result_82 {handshake.bb = 11 : ui32, handshake.name = "fork64"} : <>
    %381 = constant %380#0 {handshake.bb = 11 : ui32, handshake.name = "constant44", value = 0 : i3} : <>, <i3>
    %382 = cmpi ne, %376#1, %381 {handshake.bb = 11 : ui32, handshake.name = "cmpi8"} : <i3>
    %383 = buffer %382, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer159"} : <i1>
    %384 = buffer %383, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer160"} : <i1>
    %385:5 = fork [5] %384 {handshake.bb = 11 : ui32, handshake.name = "fork65"} : <i1>
    %trueResult_84, %falseResult_85 = cond_br %385#1, %373 {handshake.bb = 11 : ui32, handshake.name = "cond_br48"} : <i1>, <i32>
    sink %falseResult_85 {handshake.name = "sink23"} : <i32>
    %386 = constant %380#1 {handshake.bb = 11 : ui32, handshake.name = "constant45", value = false} : <>, <i1>
    %trueResult_86, %falseResult_87 = cond_br %385#4, %386 {handshake.bb = 11 : ui32, handshake.name = "cond_br49"} : <i1>, <i1>
    sink %falseResult_87 {handshake.name = "sink24"} : <i1>
    %387 = extui %trueResult_86 {handshake.bb = 11 : ui32, handshake.name = "extui10"} : <i1> to <i32>
    %trueResult_88, %falseResult_89 = cond_br %385#0, %376#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br50"} : <i1>, <i3>
    sink %falseResult_89 {handshake.name = "sink25"} : <i3>
    %trueResult_90, %falseResult_91 = cond_br %385#2, %380#2 {handshake.bb = 11 : ui32, handshake.name = "cond_br51"} : <i1>, <>
    %388 = buffer %372, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer157"} : <i32>
    %trueResult_92, %falseResult_93 = cond_br %385#3, %388 {handshake.bb = 11 : ui32, handshake.name = "cond_br52"} : <i1>, <i32>
    sink %trueResult_92 {handshake.name = "sink26"} : <i32>
    %389 = buffer %trueResult_96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer51"} : <i32>
    %390 = buffer %389, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer52"} : <i32>
    %391 = mux %402#1 [%trueResult_84, %390] {handshake.bb = 12 : ui32, handshake.name = "mux21"} : <i1>, [<i32>, <i32>] to <i32>
    %392:2 = fork [2] %391 {handshake.bb = 12 : ui32, handshake.name = "fork66"} : <i32>
    %393 = buffer %trueResult_98, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer53"} : <i32>
    %394 = mux %402#2 [%387, %393] {handshake.bb = 12 : ui32, handshake.name = "mux22"} : <i1>, [<i32>, <i32>] to <i32>
    %395 = buffer %trueResult_100, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer54"} : <i3>
    %396 = mux %402#0 [%trueResult_88, %395] {handshake.bb = 12 : ui32, handshake.name = "mux23"} : <i1>, [<i3>, <i3>] to <i3>
    %397 = buffer %396, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer43"} : <i3>
    %398:2 = fork [2] %397 {handshake.bb = 12 : ui32, handshake.name = "fork67"} : <i3>
    %399 = extui %398#1 {handshake.bb = 12 : ui32, handshake.name = "extui11"} : <i3> to <i32>
    %result_94, %index_95 = control_merge [%trueResult_90, %trueResult_102]  {handshake.bb = 12 : ui32, handshake.name = "control_merge11"} : [<>, <>] to <>, <i1>
    %400 = buffer %index_95, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer46"} : <i1>
    %401 = buffer %400, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer47"} : <i1>
    %402:3 = fork [3] %401 {handshake.bb = 12 : ui32, handshake.name = "fork68"} : <i1>
    %403 = source {handshake.bb = 12 : ui32, handshake.name = "source23"} : <>
    %404 = constant %403 {handshake.bb = 12 : ui32, handshake.name = "constant41", value = 40503 : i32} : <>, <i32>
    %405 = source {handshake.bb = 12 : ui32, handshake.name = "source24"} : <>
    %406 = constant %405 {handshake.bb = 12 : ui32, handshake.name = "constant42", value = 1 : i32} : <>, <i32>
    %407 = source {handshake.bb = 12 : ui32, handshake.name = "source25"} : <>
    %408 = constant %407 {handshake.bb = 12 : ui32, handshake.name = "constant43", value = 3 : i32} : <>, <i32>
    %409 = shrui %392#1, %408 {handshake.bb = 12 : ui32, handshake.name = "shrui9"} : <i32>
    %410 = xori %392#0, %409 {handshake.bb = 12 : ui32, handshake.name = "xori17"} : <i32>
    %411 = buffer %410, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer48"} : <i32>
    %412 = buffer %411, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer49"} : <i32>
    %413 = addi %412, %404 {handshake.bb = 12 : ui32, handshake.name = "addi32"} : <i32>
    %414 = addi %394, %406 {handshake.bb = 12 : ui32, handshake.name = "addi33"} : <i32>
    %415 = buffer %414, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer50"} : <i32>
    %416:2 = fork [2] %415 {handshake.bb = 12 : ui32, handshake.name = "fork69"} : <i32>
    %417 = cmpi ne, %416#1, %399 {handshake.bb = 12 : ui32, handshake.name = "cmpi9"} : <i32>
    %418:4 = fork [4] %417 {handshake.bb = 12 : ui32, handshake.name = "fork70"} : <i1>
    %trueResult_96, %falseResult_97 = cond_br %418#3, %413 {handshake.bb = 12 : ui32, handshake.name = "cond_br53"} : <i1>, <i32>
    %trueResult_98, %falseResult_99 = cond_br %418#2, %416#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br54"} : <i1>, <i32>
    sink %falseResult_99 {handshake.name = "sink27"} : <i32>
    %trueResult_100, %falseResult_101 = cond_br %418#0, %398#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br55"} : <i1>, <i3>
    sink %falseResult_101 {handshake.name = "sink28"} : <i3>
    %419 = buffer %result_94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer44"} : <>
    %420 = buffer %419, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer45"} : <>
    %trueResult_102, %falseResult_103 = cond_br %418#1, %420 {handshake.bb = 12 : ui32, handshake.name = "cond_br56"} : <i1>, <>
    %421 = buffer %index_105, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer161"} : <i2>
    %422 = mux %421 [%falseResult_55, %falseResult_93, %falseResult_97] {handshake.bb = 13 : ui32, handshake.name = "mux24"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_104, %index_105 = control_merge [%falseResult_59, %falseResult_91, %falseResult_103]  {handshake.bb = 13 : ui32, handshake.name = "control_merge12"} : [<>, <>, <>] to <>, <i2>
    sink %result_104 {handshake.name = "sink29"} : <>
    end {handshake.bb = 13 : ui32, handshake.name = "end0"} %422, %0#0 : <i32>, <>
  }
}

