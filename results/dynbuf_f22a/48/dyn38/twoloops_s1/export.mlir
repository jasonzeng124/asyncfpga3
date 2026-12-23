module {
  handshake.func @twoloops(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [10 : ui32], "1" = [12 : ui32], "2" = [3 : ui32], "3" = [6 : ui32]}>, resNames = ["out0", "end"]} {
    %0:2 = fork [2] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer141"} : <i1>
    %6:3 = fork [3] %5 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %6#2, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %6#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink0"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %6#0, %0#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %7 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer145"} : <i32>
    %8 = buffer %7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer146"} : <i32>
    %9:3 = fork [3] %8 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %10 = trunci %9#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i3>
    %11 = constant %16#0 {handshake.bb = 1 : ui32, handshake.name = "constant1", value = -1 : i3} : <>, <i3>
    %12 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer147"} : <>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer148"} : <>
    %14:2 = fork [2] %13 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %15 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %16:2 = fork [2] %15 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %17 = constant %16#1 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = 7 : i32} : <>, <i32>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %19 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = -1 : i32} : <>, <i32>
    %20 = addi %9#2, %19 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %21 = andi %10, %11 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i3>
    %22 = cmpi ult, %20, %17 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %23 = buffer %22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer151"} : <i1>
    %24 = buffer %23, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer152"} : <i1>
    %25:5 = fork [5] %24 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %26 = constant %14#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %25#1, %26 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i1>
    sink %falseResult_5 {handshake.name = "sink2"} : <i1>
    %27 = extui %trueResult_4 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %28:2 = fork [2] %27 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %29 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer143"} : <i32>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer144"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %25#4, %30 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %31 = buffer %21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer149"} : <i3>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer150"} : <i3>
    %trueResult_8, %falseResult_9 = cond_br %25#0, %32 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <i3>
    %trueResult_10, %falseResult_11 = cond_br %25#3, %14#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %trueResult_12, %falseResult_13 = cond_br %25#2, %9#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %33:2 = fork [2] %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i3>
    %34 = extui %33#1 {handshake.bb = 2 : ui32, handshake.name = "extui1"} : <i3> to <i32>
    %35:2 = fork [2] %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %36 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %37 = constant %36 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 3 : i32} : <>, <i32>
    %38:2 = fork [2] %37 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %39 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %40 = constant %39 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = -8 : i32} : <>, <i32>
    %41 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer153"} : <i32>
    %42 = buffer %34, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer154"} : <i32>
    %43 = subi %41, %42 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer155"} : <i32>
    %45:2 = fork [2] %44 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %46 = buffer %45#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer156"} : <i32>
    %47 = addi %46, %40 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %48 = shrui %47, %38#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %49 = shli %48, %38#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %50 = constant %35#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %51 = extui %50 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %52 = buffer %68#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer73"} : <i1>
    %53 = buffer %trueResult_14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer121"} : <i32>
    %54 = mux %52 [%falseResult_7, %53] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %55 = buffer %54, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer61"} : <i32>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer62"} : <i32>
    %57:2 = fork [2] %56 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %58 = mux %68#2 [%51, %trueResult_16] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer63"} : <i32>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer64"} : <i32>
    %61:9 = fork [9] %60 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %62 = buffer %trueResult_18, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer122"} : <i3>
    %63 = mux %68#0 [%33#0, %62] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %64 = mux %68#3 [%45#0, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %65 = buffer %64, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer66"} : <i32>
    %66:2 = fork [2] %65 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %67 = mux %68#4 [%49, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%35#1, %trueResult_24]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %68:5 = fork [5] %index {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i1>
    %69 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %70 = constant %69 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 8 : i32} : <>, <i32>
    %71 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %72 = constant %71 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 6 : i32} : <>, <i32>
    %73 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %74 = constant %73 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 5 : i32} : <>, <i32>
    %75 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %76 = constant %75 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 4 : i32} : <>, <i32>
    %77 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %78 = constant %77 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = 2 : i32} : <>, <i32>
    %79 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %80 = constant %79 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 1 : i32} : <>, <i32>
    %81 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %82 = constant %81 {handshake.bb = 3 : ui32, handshake.name = "constant25", value = 3 : i32} : <>, <i32>
    %83 = source {handshake.bb = 3 : ui32, handshake.name = "source12"} : <>
    %84 = constant %83 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 7 : i32} : <>, <i32>
    %85:9 = fork [9] %84 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %86 = shli %57#1, %85#8 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %87 = xori %57#0, %86 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %88 = buffer %87, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer83"} : <i32>
    %89 = addi %88, %61#8 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %90 = buffer %89, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer84"} : <i32>
    %91:2 = fork [2] %90 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %92 = addi %61#7, %80 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %93 = buffer %85#7, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer82"} : <i32>
    %94 = shli %91#1, %93 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %95 = xori %91#0, %94 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %96 = buffer %92, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer85"} : <i32>
    %97 = buffer %95, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer86"} : <i32>
    %98 = buffer %97, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer87"} : <i32>
    %99 = addi %98, %96 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %100:2 = fork [2] %99 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %101 = addi %61#6, %78 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %102 = buffer %85#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer81"} : <i32>
    %103 = shli %100#1, %102 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %104 = buffer %100#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer88"} : <i32>
    %105 = buffer %103, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer90"} : <i32>
    %106 = xori %104, %105 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %107 = buffer %101, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer89"} : <i32>
    %108 = buffer %106, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer91"} : <i32>
    %109 = addi %108, %107 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %110 = buffer %109, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer92"} : <i32>
    %111:2 = fork [2] %110 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %112 = addi %61#5, %82 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %113 = buffer %85#5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer80"} : <i32>
    %114 = shli %111#1, %113 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %115 = xori %111#0, %114 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %116 = buffer %112, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer93"} : <i32>
    %117 = buffer %115, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer94"} : <i32>
    %118 = addi %117, %116 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %119 = buffer %118, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer95"} : <i32>
    %120 = buffer %119, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer96"} : <i32>
    %121:2 = fork [2] %120 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %122 = addi %61#4, %76 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %123 = buffer %85#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer79"} : <i32>
    %124 = shli %121#1, %123 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i32>
    %125 = xori %121#0, %124 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %126 = buffer %122, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer97"} : <i32>
    %127 = buffer %125, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer98"} : <i32>
    %128 = addi %127, %126 {handshake.bb = 3 : ui32, handshake.name = "addi10"} : <i32>
    %129:2 = fork [2] %128 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %130 = addi %61#3, %74 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i32>
    %131 = buffer %85#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer78"} : <i32>
    %132 = buffer %129#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer100"} : <i32>
    %133 = shli %132, %131 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i32>
    %134 = buffer %129#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer99"} : <i32>
    %135 = xori %134, %133 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %136 = buffer %130, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer101"} : <i32>
    %137 = buffer %135, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer102"} : <i32>
    %138 = addi %137, %136 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i32>
    %139:2 = fork [2] %138 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %140 = addi %61#2, %72 {handshake.bb = 3 : ui32, handshake.name = "addi13"} : <i32>
    %141 = buffer %85#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer76"} : <i32>
    %142 = buffer %141, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer77"} : <i32>
    %143 = buffer %139#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer105"} : <i32>
    %144 = shli %143, %142 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i32>
    %145 = buffer %139#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer103"} : <i32>
    %146 = buffer %145, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer104"} : <i32>
    %147 = buffer %144, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer108"} : <i32>
    %148 = xori %146, %147 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %149 = buffer %140, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer106"} : <i32>
    %150 = buffer %149, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer107"} : <i32>
    %151 = addi %148, %150 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i32>
    %152 = buffer %151, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer109"} : <i32>
    %153:2 = fork [2] %152 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %154 = buffer %85#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer75"} : <i32>
    %155 = addi %61#1, %154 {handshake.bb = 3 : ui32, handshake.name = "addi15"} : <i32>
    %156 = buffer %85#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer74"} : <i32>
    %157 = shli %153#1, %156 {handshake.bb = 3 : ui32, handshake.name = "shli8"} : <i32>
    %158 = buffer %153#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer110"} : <i32>
    %159 = buffer %158, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer111"} : <i32>
    %160 = buffer %157, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer113"} : <i32>
    %161 = buffer %160, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer114"} : <i32>
    %162 = xori %159, %161 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %163 = buffer %155, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer112"} : <i32>
    %164 = addi %162, %163 {handshake.bb = 3 : ui32, handshake.name = "addi16"} : <i32>
    %165 = addi %61#0, %70 {handshake.bb = 3 : ui32, handshake.name = "addi17"} : <i32>
    %166:2 = fork [2] %165 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %167 = buffer %66#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer68"} : <i32>
    %168 = buffer %166#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer117"} : <i32>
    %169 = cmpi ne, %168, %167 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %170 = buffer %169, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer118"} : <i1>
    %171 = buffer %170, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer119"} : <i1>
    %172:6 = fork [6] %171 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i1>
    %173 = buffer %164, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer115"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %172#5, %173 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %174 = buffer %166#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer116"} : <i32>
    %175 = buffer %172#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer120"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %175, %174 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_17 {handshake.name = "sink5"} : <i32>
    %176 = buffer %63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer65"} : <i3>
    %trueResult_18, %falseResult_19 = cond_br %172#0, %176 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i3>
    %177 = buffer %66#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer67"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %172#3, %177 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink6"} : <i32>
    %178 = buffer %67, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer69"} : <i32>
    %179 = buffer %178, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer70"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %172#2, %179 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %180 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer71"} : <>
    %181 = buffer %180, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer72"} : <>
    %trueResult_24, %falseResult_25 = cond_br %172#1, %181 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <>
    %182 = source {handshake.bb = 4 : ui32, handshake.name = "source13"} : <>
    %183 = constant %182 {handshake.bb = 4 : ui32, handshake.name = "constant27", value = 8 : i32} : <>, <i32>
    %184 = addi %falseResult_23, %183 {handshake.bb = 4 : ui32, handshake.name = "addi18"} : <i32>
    %185:2 = fork [2] %falseResult_15 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i32>
    %186 = buffer %184, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer157"} : <i32>
    %187 = mux %195#1 [%28#0, %185#1] {handshake.bb = 5 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %188 = mux %195#2 [%trueResult_6, %185#0] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %189 = buffer %186, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer158"} : <i32>
    %190 = mux %195#3 [%28#1, %189] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %191 = mux %195#0 [%trueResult_8, %falseResult_19] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i3>, <i3>] to <i3>
    %192 = buffer %191, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer160"} : <i3>
    %193:2 = fork [2] %192 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i3>
    %result_26, %index_27 = control_merge [%trueResult_10, %falseResult_25]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %194 = buffer %index_27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer162"} : <i1>
    %195:4 = fork [4] %194 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i1>
    %196 = buffer %result_26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer161"} : <>
    %197:3 = fork [3] %196 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <>
    %198 = constant %197#0 {handshake.bb = 5 : ui32, handshake.name = "constant4", value = 0 : i3} : <>, <i3>
    %199 = cmpi ne, %193#1, %198 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i3>
    %200 = buffer %199, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer163"} : <i1>
    %201 = buffer %200, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer164"} : <i1>
    %202:6 = fork [6] %201 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %202#1, %188 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink8"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %202#2, %190 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_31 {handshake.name = "sink9"} : <i32>
    %203 = constant %197#1 {handshake.bb = 5 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %trueResult_32, %falseResult_33 = cond_br %202#5, %203 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i1>
    sink %falseResult_33 {handshake.name = "sink10"} : <i1>
    %204 = extui %trueResult_32 {handshake.bb = 5 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %trueResult_34, %falseResult_35 = cond_br %202#0, %193#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i3>
    sink %falseResult_35 {handshake.name = "sink11"} : <i3>
    %trueResult_36, %falseResult_37 = cond_br %202#3, %197#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <>
    %205 = buffer %187, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer159"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %202#4, %205 {handshake.bb = 5 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink12"} : <i32>
    %206 = mux %220#1 [%trueResult_28, %trueResult_42] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %207 = buffer %206, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer123"} : <i32>
    %208 = buffer %207, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer124"} : <i32>
    %209:2 = fork [2] %208 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i32>
    %210 = mux %220#2 [%trueResult_30, %trueResult_44] {handshake.bb = 6 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %211 = buffer %210, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer125"} : <i32>
    %212 = buffer %211, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer126"} : <i32>
    %213:2 = fork [2] %212 {handshake.bb = 6 : ui32, handshake.name = "fork32"} : <i32>
    %214 = mux %220#3 [%204, %trueResult_46] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %215 = mux %220#0 [%trueResult_34, %trueResult_48] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i3>, <i3>] to <i3>
    %216:2 = fork [2] %215 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i3>
    %217 = buffer %216#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer131"} : <i3>
    %218 = buffer %217, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer132"} : <i3>
    %219 = extui %218 {handshake.bb = 6 : ui32, handshake.name = "extui4"} : <i3> to <i32>
    %result_40, %index_41 = control_merge [%trueResult_36, %trueResult_50]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %220:4 = fork [4] %index_41 {handshake.bb = 6 : ui32, handshake.name = "fork34"} : <i1>
    %221 = source {handshake.bb = 6 : ui32, handshake.name = "source14"} : <>
    %222 = constant %221 {handshake.bb = 6 : ui32, handshake.name = "constant29", value = 1 : i32} : <>, <i32>
    %223:2 = fork [2] %222 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i32>
    %224 = source {handshake.bb = 6 : ui32, handshake.name = "source15"} : <>
    %225 = constant %224 {handshake.bb = 6 : ui32, handshake.name = "constant30", value = 7 : i32} : <>, <i32>
    %226 = shli %209#1, %225 {handshake.bb = 6 : ui32, handshake.name = "shli9"} : <i32>
    %227 = xori %209#0, %226 {handshake.bb = 6 : ui32, handshake.name = "xori8"} : <i32>
    %228 = addi %227, %213#1 {handshake.bb = 6 : ui32, handshake.name = "addi19"} : <i32>
    %229 = addi %213#0, %223#1 {handshake.bb = 6 : ui32, handshake.name = "addi20"} : <i32>
    %230 = buffer %214, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer127"} : <i32>
    %231 = buffer %230, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer128"} : <i32>
    %232 = addi %231, %223#0 {handshake.bb = 6 : ui32, handshake.name = "addi21"} : <i32>
    %233:2 = fork [2] %232 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i32>
    %234 = cmpi ne, %233#1, %219 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %235 = buffer %234, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer139"} : <i1>
    %236 = buffer %235, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer140"} : <i1>
    %237:5 = fork [5] %236 {handshake.bb = 6 : ui32, handshake.name = "fork37"} : <i1>
    %238 = buffer %228, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer135"} : <i32>
    %239 = buffer %238, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer136"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %237#4, %239 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %240 = buffer %229, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer137"} : <i32>
    %trueResult_44, %falseResult_45 = cond_br %237#3, %240 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_45 {handshake.name = "sink13"} : <i32>
    %241 = buffer %233#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer138"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %237#2, %241 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %falseResult_47 {handshake.name = "sink14"} : <i32>
    %242 = buffer %216#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer129"} : <i3>
    %243 = buffer %242, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer130"} : <i3>
    %trueResult_48, %falseResult_49 = cond_br %237#0, %243 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i3>
    sink %falseResult_49 {handshake.name = "sink15"} : <i3>
    %244 = buffer %result_40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer133"} : <>
    %245 = buffer %244, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer134"} : <>
    %trueResult_50, %falseResult_51 = cond_br %237#1, %245 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %246 = buffer %falseResult, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer142"} : <i32>
    %247 = buffer %falseResult_39, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer165"} : <i32>
    %248 = buffer %index_53, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer169"} : <i2>
    %249 = mux %248 [%246, %247, %falseResult_43] {handshake.bb = 7 : ui32, handshake.name = "mux13"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %250 = buffer %249, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer166"} : <i32>
    %251:2 = fork [2] %250 {handshake.bb = 7 : ui32, handshake.name = "fork38"} : <i32>
    %252 = trunci %251#0 {handshake.bb = 7 : ui32, handshake.name = "trunci1"} : <i32> to <i8>
    %253 = constant %254 {handshake.bb = 7 : ui32, handshake.name = "constant6", value = -1 : i8} : <>, <i8>
    %result_52, %index_53 = control_merge [%falseResult_3, %falseResult_37, %falseResult_51]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    %254 = source {handshake.bb = 7 : ui32, handshake.name = "source16"} : <>
    %255 = source {handshake.bb = 7 : ui32, handshake.name = "source17"} : <>
    %256 = andi %252, %253 {handshake.bb = 7 : ui32, handshake.name = "andi1"} : <i8>
    %257 = buffer %256, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer170"} : <i8>
    %258:2 = fork [2] %257 {handshake.bb = 7 : ui32, handshake.name = "fork39"} : <i8>
    %259 = constant %255 {handshake.bb = 7 : ui32, handshake.name = "constant7", value = 0 : i8} : <>, <i8>
    %260 = cmpi ugt, %258#1, %259 {handshake.bb = 7 : ui32, handshake.name = "cmpi5"} : <i8>
    %261 = buffer %260, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer171"} : <i1>
    %262:3 = fork [3] %261 {handshake.bb = 7 : ui32, handshake.name = "fork40"} : <i1>
    %trueResult_54, %falseResult_55 = cond_br %262#1, %251#1 {handshake.bb = 7 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    %trueResult_56, %falseResult_57 = cond_br %262#0, %258#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br36"} : <i1>, <i8>
    sink %falseResult_57 {handshake.name = "sink16"} : <i8>
    %263 = buffer %result_52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer167"} : <>
    %264 = buffer %263, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer168"} : <>
    %trueResult_58, %falseResult_59 = cond_br %262#2, %264 {handshake.bb = 7 : ui32, handshake.name = "cond_br37"} : <i1>, <>
    %265 = buffer %trueResult_56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer175"} : <i8>
    %266 = buffer %265, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer176"} : <i8>
    %267:3 = fork [3] %266 {handshake.bb = 8 : ui32, handshake.name = "fork41"} : <i8>
    %268 = extui %267#2 {handshake.bb = 8 : ui32, handshake.name = "extui5"} : <i8> to <i10>
    %269 = constant %276 {handshake.bb = 8 : ui32, handshake.name = "constant8", value = -1 : i10} : <>, <i10>
    %270 = trunci %267#0 {handshake.bb = 8 : ui32, handshake.name = "trunci2"} : <i8> to <i3>
    %271 = constant %275#1 {handshake.bb = 8 : ui32, handshake.name = "constant9", value = -1 : i3} : <>, <i3>
    %272 = buffer %trueResult_58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer177"} : <>
    %273:2 = fork [2] %272 {handshake.bb = 8 : ui32, handshake.name = "fork42"} : <>
    %274 = source {handshake.bb = 8 : ui32, handshake.name = "source18"} : <>
    %275:2 = fork [2] %274 {handshake.bb = 8 : ui32, handshake.name = "fork43"} : <>
    %276 = source {handshake.bb = 8 : ui32, handshake.name = "source19"} : <>
    %277 = addi %268, %269 {handshake.bb = 8 : ui32, handshake.name = "addi22"} : <i10>
    %278 = andi %270, %271 {handshake.bb = 8 : ui32, handshake.name = "andi2"} : <i3>
    %279 = constant %275#0 {handshake.bb = 8 : ui32, handshake.name = "constant10", value = 7 : i10} : <>, <i10>
    %280 = cmpi ult, %277, %279 {handshake.bb = 8 : ui32, handshake.name = "cmpi6"} : <i10>
    %281 = buffer %280, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer178"} : <i1>
    %282 = buffer %281, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer179"} : <i1>
    %283:5 = fork [5] %282 {handshake.bb = 8 : ui32, handshake.name = "fork44"} : <i1>
    %284 = constant %273#0 {handshake.bb = 8 : ui32, handshake.name = "constant11", value = false} : <>, <i1>
    %trueResult_60, %falseResult_61 = cond_br %283#3, %284 {handshake.bb = 8 : ui32, handshake.name = "cond_br38"} : <i1>, <i1>
    sink %falseResult_61 {handshake.name = "sink18"} : <i1>
    %285 = buffer %trueResult_60, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer180"} : <i1>
    %286 = extui %285 {handshake.bb = 8 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %287 = buffer %trueResult_54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer173"} : <i32>
    %288 = buffer %287, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer174"} : <i32>
    %trueResult_62, %falseResult_63 = cond_br %283#1, %288 {handshake.bb = 8 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %trueResult_64, %falseResult_65 = cond_br %283#4, %278 {handshake.bb = 8 : ui32, handshake.name = "cond_br40"} : <i1>, <i3>
    %trueResult_66, %falseResult_67 = cond_br %283#2, %273#1 {handshake.bb = 8 : ui32, handshake.name = "cond_br41"} : <i1>, <>
    %trueResult_68, %falseResult_69 = cond_br %283#0, %267#1 {handshake.bb = 8 : ui32, handshake.name = "cond_br42"} : <i1>, <i8>
    sink %trueResult_68 {handshake.name = "sink19"} : <i8>
    %289 = extui %falseResult_69 {handshake.bb = 9 : ui32, handshake.name = "extui7"} : <i8> to <i9>
    %290 = buffer %falseResult_65, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer184"} : <i3>
    %291:2 = fork [2] %290 {handshake.bb = 9 : ui32, handshake.name = "fork45"} : <i3>
    %292 = extui %291#0 {handshake.bb = 9 : ui32, handshake.name = "extui8"} : <i3> to <i9>
    %293:2 = fork [2] %falseResult_67 {handshake.bb = 9 : ui32, handshake.name = "fork46"} : <>
    %294 = buffer %292, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer185"} : <i9>
    %295 = subi %289, %294 {handshake.bb = 9 : ui32, handshake.name = "subi1"} : <i9>
    %296 = constant %293#0 {handshake.bb = 9 : ui32, handshake.name = "constant12", value = false} : <>, <i1>
    %297 = extui %296 {handshake.bb = 9 : ui32, handshake.name = "extui9"} : <i1> to <i32>
    %298 = mux %309#2 [%297, %trueResult_72] {handshake.bb = 10 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %299 = mux %309#3 [%falseResult_63, %trueResult_74] {handshake.bb = 10 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %300 = buffer %299, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer2"} : <i32>
    %301 = buffer %300, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer3"} : <i32>
    %302:2 = fork [2] %301 {handshake.bb = 10 : ui32, handshake.name = "fork47"} : <i32>
    %303 = mux %309#1 [%291#1, %trueResult_76] {handshake.bb = 10 : ui32, handshake.name = "mux16"} : <i1>, [<i3>, <i3>] to <i3>
    %304 = mux %309#0 [%295, %trueResult_78] {handshake.bb = 10 : ui32, handshake.name = "mux17"} : <i1>, [<i9>, <i9>] to <i9>
    %305 = buffer %304, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer6"} : <i9>
    %306 = buffer %305, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer7"} : <i9>
    %307:2 = fork [2] %306 {handshake.bb = 10 : ui32, handshake.name = "fork48"} : <i9>
    %308 = extsi %307#1 {handshake.bb = 10 : ui32, handshake.name = "extsi0"} : <i9> to <i32>
    %result_70, %index_71 = control_merge [%293#1, %trueResult_80]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %309:4 = fork [4] %index_71 {handshake.bb = 10 : ui32, handshake.name = "fork49"} : <i1>
    %310 = source {handshake.bb = 10 : ui32, handshake.name = "source20"} : <>
    %311 = constant %310 {handshake.bb = 10 : ui32, handshake.name = "constant37", value = 40503 : i32} : <>, <i32>
    %312:8 = fork [8] %311 {handshake.bb = 10 : ui32, handshake.name = "fork50"} : <i32>
    %313 = source {handshake.bb = 10 : ui32, handshake.name = "source21"} : <>
    %314 = constant %313 {handshake.bb = 10 : ui32, handshake.name = "constant38", value = 8 : i32} : <>, <i32>
    %315 = source {handshake.bb = 10 : ui32, handshake.name = "source22"} : <>
    %316 = constant %315 {handshake.bb = 10 : ui32, handshake.name = "constant39", value = 3 : i32} : <>, <i32>
    %317:8 = fork [8] %316 {handshake.bb = 10 : ui32, handshake.name = "fork51"} : <i32>
    %318 = shrui %302#1, %317#7 {handshake.bb = 10 : ui32, handshake.name = "shrui1"} : <i32>
    %319 = xori %302#0, %318 {handshake.bb = 10 : ui32, handshake.name = "xori9"} : <i32>
    %320 = addi %319, %312#7 {handshake.bb = 10 : ui32, handshake.name = "addi23"} : <i32>
    %321:2 = fork [2] %320 {handshake.bb = 10 : ui32, handshake.name = "fork52"} : <i32>
    %322 = buffer %317#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer25"} : <i32>
    %323 = buffer %321#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer28"} : <i32>
    %324 = buffer %323, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer29"} : <i32>
    %325 = shrui %324, %322 {handshake.bb = 10 : ui32, handshake.name = "shrui2"} : <i32>
    %326 = buffer %321#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer26"} : <i32>
    %327 = buffer %326, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer27"} : <i32>
    %328 = xori %327, %325 {handshake.bb = 10 : ui32, handshake.name = "xori10"} : <i32>
    %329 = buffer %312#6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer18"} : <i32>
    %330 = addi %328, %329 {handshake.bb = 10 : ui32, handshake.name = "addi24"} : <i32>
    %331 = buffer %330, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer30"} : <i32>
    %332 = buffer %331, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer31"} : <i32>
    %333:2 = fork [2] %332 {handshake.bb = 10 : ui32, handshake.name = "fork53"} : <i32>
    %334 = buffer %317#5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer24"} : <i32>
    %335 = shrui %333#1, %334 {handshake.bb = 10 : ui32, handshake.name = "shrui3"} : <i32>
    %336 = xori %333#0, %335 {handshake.bb = 10 : ui32, handshake.name = "xori11"} : <i32>
    %337 = buffer %312#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer17"} : <i32>
    %338 = addi %336, %337 {handshake.bb = 10 : ui32, handshake.name = "addi25"} : <i32>
    %339 = buffer %338, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer32"} : <i32>
    %340 = buffer %339, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer33"} : <i32>
    %341:2 = fork [2] %340 {handshake.bb = 10 : ui32, handshake.name = "fork54"} : <i32>
    %342 = buffer %317#4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer23"} : <i32>
    %343 = shrui %341#1, %342 {handshake.bb = 10 : ui32, handshake.name = "shrui4"} : <i32>
    %344 = xori %341#0, %343 {handshake.bb = 10 : ui32, handshake.name = "xori12"} : <i32>
    %345 = buffer %312#4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer16"} : <i32>
    %346 = addi %344, %345 {handshake.bb = 10 : ui32, handshake.name = "addi26"} : <i32>
    %347 = buffer %346, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer34"} : <i32>
    %348 = buffer %347, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer35"} : <i32>
    %349:2 = fork [2] %348 {handshake.bb = 10 : ui32, handshake.name = "fork55"} : <i32>
    %350 = buffer %317#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer22"} : <i32>
    %351 = shrui %349#1, %350 {handshake.bb = 10 : ui32, handshake.name = "shrui5"} : <i32>
    %352 = xori %349#0, %351 {handshake.bb = 10 : ui32, handshake.name = "xori13"} : <i32>
    %353 = buffer %312#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer14"} : <i32>
    %354 = buffer %353, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer15"} : <i32>
    %355 = addi %352, %354 {handshake.bb = 10 : ui32, handshake.name = "addi27"} : <i32>
    %356 = buffer %355, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer36"} : <i32>
    %357 = buffer %356, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer37"} : <i32>
    %358:2 = fork [2] %357 {handshake.bb = 10 : ui32, handshake.name = "fork56"} : <i32>
    %359 = buffer %317#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer21"} : <i32>
    %360 = shrui %358#1, %359 {handshake.bb = 10 : ui32, handshake.name = "shrui6"} : <i32>
    %361 = xori %358#0, %360 {handshake.bb = 10 : ui32, handshake.name = "xori14"} : <i32>
    %362 = buffer %312#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer13"} : <i32>
    %363 = addi %361, %362 {handshake.bb = 10 : ui32, handshake.name = "addi28"} : <i32>
    %364 = buffer %363, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer38"} : <i32>
    %365 = buffer %364, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer39"} : <i32>
    %366:2 = fork [2] %365 {handshake.bb = 10 : ui32, handshake.name = "fork57"} : <i32>
    %367 = buffer %317#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer20"} : <i32>
    %368 = shrui %366#1, %367 {handshake.bb = 10 : ui32, handshake.name = "shrui7"} : <i32>
    %369 = xori %366#0, %368 {handshake.bb = 10 : ui32, handshake.name = "xori15"} : <i32>
    %370 = buffer %312#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer12"} : <i32>
    %371 = addi %369, %370 {handshake.bb = 10 : ui32, handshake.name = "addi29"} : <i32>
    %372 = buffer %371, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer40"} : <i32>
    %373 = buffer %372, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer41"} : <i32>
    %374:2 = fork [2] %373 {handshake.bb = 10 : ui32, handshake.name = "fork58"} : <i32>
    %375 = buffer %317#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer19"} : <i32>
    %376 = shrui %374#1, %375 {handshake.bb = 10 : ui32, handshake.name = "shrui8"} : <i32>
    %377 = xori %374#0, %376 {handshake.bb = 10 : ui32, handshake.name = "xori16"} : <i32>
    %378 = buffer %312#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer11"} : <i32>
    %379 = buffer %377, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer42"} : <i32>
    %380 = buffer %379, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer43"} : <i32>
    %381 = addi %380, %378 {handshake.bb = 10 : ui32, handshake.name = "addi30"} : <i32>
    %382 = buffer %298, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer0"} : <i32>
    %383 = buffer %382, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer1"} : <i32>
    %384 = addi %383, %314 {handshake.bb = 10 : ui32, handshake.name = "addi31"} : <i32>
    %385:2 = fork [2] %384 {handshake.bb = 10 : ui32, handshake.name = "fork59"} : <i32>
    %386 = cmpi ne, %385#1, %308 {handshake.bb = 10 : ui32, handshake.name = "cmpi7"} : <i32>
    %387 = buffer %386, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer45"} : <i1>
    %388 = buffer %387, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer46"} : <i1>
    %389:5 = fork [5] %388 {handshake.bb = 10 : ui32, handshake.name = "fork60"} : <i1>
    %390 = buffer %385#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer44"} : <i32>
    %trueResult_72, %falseResult_73 = cond_br %389#4, %390 {handshake.bb = 10 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    sink %falseResult_73 {handshake.name = "sink21"} : <i32>
    %trueResult_74, %falseResult_75 = cond_br %389#3, %381 {handshake.bb = 10 : ui32, handshake.name = "cond_br44"} : <i1>, <i32>
    %391:2 = fork [2] %falseResult_75 {handshake.bb = 10 : ui32, handshake.name = "fork61"} : <i32>
    %392 = buffer %303, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer4"} : <i3>
    %393 = buffer %392, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer5"} : <i3>
    %trueResult_76, %falseResult_77 = cond_br %389#1, %393 {handshake.bb = 10 : ui32, handshake.name = "cond_br45"} : <i1>, <i3>
    %394 = buffer %307#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer8"} : <i9>
    %trueResult_78, %falseResult_79 = cond_br %389#0, %394 {handshake.bb = 10 : ui32, handshake.name = "cond_br46"} : <i1>, <i9>
    sink %falseResult_79 {handshake.name = "sink22"} : <i9>
    %395 = buffer %result_70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer9"} : <>
    %396 = buffer %395, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer10"} : <>
    %trueResult_80, %falseResult_81 = cond_br %389#2, %396 {handshake.bb = 10 : ui32, handshake.name = "cond_br47"} : <i1>, <>
    %397 = mux %405#1 [%286, %391#1] {handshake.bb = 11 : ui32, handshake.name = "mux18"} : <i1>, [<i32>, <i32>] to <i32>
    %398 = mux %405#2 [%trueResult_62, %391#0] {handshake.bb = 11 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %399 = buffer %trueResult_64, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer181"} : <i3>
    %400 = mux %405#0 [%399, %falseResult_77] {handshake.bb = 11 : ui32, handshake.name = "mux20"} : <i1>, [<i3>, <i3>] to <i3>
    %401 = buffer %400, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer186"} : <i3>
    %402:2 = fork [2] %401 {handshake.bb = 11 : ui32, handshake.name = "fork62"} : <i3>
    %403 = buffer %trueResult_66, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer182"} : <>
    %404 = buffer %403, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer183"} : <>
    %result_82, %index_83 = control_merge [%404, %falseResult_81]  {handshake.bb = 11 : ui32, handshake.name = "control_merge10"} : [<>, <>] to <>, <i1>
    %405:3 = fork [3] %index_83 {handshake.bb = 11 : ui32, handshake.name = "fork63"} : <i1>
    %406:3 = fork [3] %result_82 {handshake.bb = 11 : ui32, handshake.name = "fork64"} : <>
    %407 = constant %406#0 {handshake.bb = 11 : ui32, handshake.name = "constant44", value = 0 : i3} : <>, <i3>
    %408 = cmpi ne, %402#1, %407 {handshake.bb = 11 : ui32, handshake.name = "cmpi8"} : <i3>
    %409 = buffer %408, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer187"} : <i1>
    %410 = buffer %409, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer188"} : <i1>
    %411:5 = fork [5] %410 {handshake.bb = 11 : ui32, handshake.name = "fork65"} : <i1>
    %trueResult_84, %falseResult_85 = cond_br %411#1, %398 {handshake.bb = 11 : ui32, handshake.name = "cond_br48"} : <i1>, <i32>
    sink %falseResult_85 {handshake.name = "sink23"} : <i32>
    %412 = constant %406#1 {handshake.bb = 11 : ui32, handshake.name = "constant45", value = false} : <>, <i1>
    %trueResult_86, %falseResult_87 = cond_br %411#4, %412 {handshake.bb = 11 : ui32, handshake.name = "cond_br49"} : <i1>, <i1>
    sink %falseResult_87 {handshake.name = "sink24"} : <i1>
    %413 = extui %trueResult_86 {handshake.bb = 11 : ui32, handshake.name = "extui10"} : <i1> to <i32>
    %trueResult_88, %falseResult_89 = cond_br %411#0, %402#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br50"} : <i1>, <i3>
    sink %falseResult_89 {handshake.name = "sink25"} : <i3>
    %trueResult_90, %falseResult_91 = cond_br %411#2, %406#2 {handshake.bb = 11 : ui32, handshake.name = "cond_br51"} : <i1>, <>
    %trueResult_92, %falseResult_93 = cond_br %411#3, %397 {handshake.bb = 11 : ui32, handshake.name = "cond_br52"} : <i1>, <i32>
    sink %trueResult_92 {handshake.name = "sink26"} : <i32>
    %414 = mux %424#1 [%trueResult_84, %trueResult_96] {handshake.bb = 12 : ui32, handshake.name = "mux21"} : <i1>, [<i32>, <i32>] to <i32>
    %415 = buffer %414, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer47"} : <i32>
    %416 = buffer %415, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer48"} : <i32>
    %417:2 = fork [2] %416 {handshake.bb = 12 : ui32, handshake.name = "fork66"} : <i32>
    %418 = mux %424#2 [%413, %trueResult_98] {handshake.bb = 12 : ui32, handshake.name = "mux22"} : <i1>, [<i32>, <i32>] to <i32>
    %419 = mux %424#0 [%trueResult_88, %trueResult_100] {handshake.bb = 12 : ui32, handshake.name = "mux23"} : <i1>, [<i3>, <i3>] to <i3>
    %420 = buffer %419, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer51"} : <i3>
    %421 = buffer %420, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer52"} : <i3>
    %422:2 = fork [2] %421 {handshake.bb = 12 : ui32, handshake.name = "fork67"} : <i3>
    %423 = extui %422#1 {handshake.bb = 12 : ui32, handshake.name = "extui11"} : <i3> to <i32>
    %result_94, %index_95 = control_merge [%trueResult_90, %trueResult_102]  {handshake.bb = 12 : ui32, handshake.name = "control_merge11"} : [<>, <>] to <>, <i1>
    %424:3 = fork [3] %index_95 {handshake.bb = 12 : ui32, handshake.name = "fork68"} : <i1>
    %425 = source {handshake.bb = 12 : ui32, handshake.name = "source23"} : <>
    %426 = constant %425 {handshake.bb = 12 : ui32, handshake.name = "constant41", value = 40503 : i32} : <>, <i32>
    %427 = source {handshake.bb = 12 : ui32, handshake.name = "source24"} : <>
    %428 = constant %427 {handshake.bb = 12 : ui32, handshake.name = "constant42", value = 1 : i32} : <>, <i32>
    %429 = source {handshake.bb = 12 : ui32, handshake.name = "source25"} : <>
    %430 = constant %429 {handshake.bb = 12 : ui32, handshake.name = "constant43", value = 3 : i32} : <>, <i32>
    %431 = shrui %417#1, %430 {handshake.bb = 12 : ui32, handshake.name = "shrui9"} : <i32>
    %432 = xori %417#0, %431 {handshake.bb = 12 : ui32, handshake.name = "xori17"} : <i32>
    %433 = addi %432, %426 {handshake.bb = 12 : ui32, handshake.name = "addi32"} : <i32>
    %434 = buffer %418, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer49"} : <i32>
    %435 = buffer %434, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer50"} : <i32>
    %436 = addi %435, %428 {handshake.bb = 12 : ui32, handshake.name = "addi33"} : <i32>
    %437:2 = fork [2] %436 {handshake.bb = 12 : ui32, handshake.name = "fork69"} : <i32>
    %438 = cmpi ne, %437#1, %423 {handshake.bb = 12 : ui32, handshake.name = "cmpi9"} : <i32>
    %439 = buffer %438, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer59"} : <i1>
    %440 = buffer %439, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer60"} : <i1>
    %441:4 = fork [4] %440 {handshake.bb = 12 : ui32, handshake.name = "fork70"} : <i1>
    %442 = buffer %433, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer56"} : <i32>
    %443 = buffer %442, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer57"} : <i32>
    %trueResult_96, %falseResult_97 = cond_br %441#3, %443 {handshake.bb = 12 : ui32, handshake.name = "cond_br53"} : <i1>, <i32>
    %444 = buffer %437#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer58"} : <i32>
    %trueResult_98, %falseResult_99 = cond_br %441#2, %444 {handshake.bb = 12 : ui32, handshake.name = "cond_br54"} : <i1>, <i32>
    sink %falseResult_99 {handshake.name = "sink27"} : <i32>
    %445 = buffer %422#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer53"} : <i3>
    %trueResult_100, %falseResult_101 = cond_br %441#0, %445 {handshake.bb = 12 : ui32, handshake.name = "cond_br55"} : <i1>, <i3>
    sink %falseResult_101 {handshake.name = "sink28"} : <i3>
    %446 = buffer %result_94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer54"} : <>
    %447 = buffer %446, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer55"} : <>
    %trueResult_102, %falseResult_103 = cond_br %441#1, %447 {handshake.bb = 12 : ui32, handshake.name = "cond_br56"} : <i1>, <>
    %448 = buffer %falseResult_55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer172"} : <i32>
    %449 = buffer %falseResult_93, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer189"} : <i32>
    %450 = buffer %index_105, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer190"} : <i2>
    %451 = mux %450 [%448, %449, %falseResult_97] {handshake.bb = 13 : ui32, handshake.name = "mux24"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_104, %index_105 = control_merge [%falseResult_59, %falseResult_91, %falseResult_103]  {handshake.bb = 13 : ui32, handshake.name = "control_merge12"} : [<>, <>, <>] to <>, <i2>
    sink %result_104 {handshake.name = "sink29"} : <>
    end {handshake.bb = 13 : ui32, handshake.name = "end0"} %451, %0#0 : <i32>, <>
  }
}

