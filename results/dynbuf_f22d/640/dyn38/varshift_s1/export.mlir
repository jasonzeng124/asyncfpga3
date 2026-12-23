module {
  handshake.func @varshift(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [6 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:4 = fork [4] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %5#3, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink1"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %5#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = -607000171 : i31} : <>, <i31>
    %trueResult_4, %falseResult_5 = cond_br %5#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <i31>
    sink %trueResult_4 {handshake.name = "sink2"} : <i31>
    %7 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer121"} : <i31>
    %8 = extui %7 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i31> to <i32>
    %9 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer124"} : <i32>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer125"} : <i32>
    %11:3 = fork [3] %10 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %12 = trunci %11#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i2>
    %13 = constant %18#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = -1 : i2} : <>, <i2>
    %14 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer126"} : <>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer127"} : <>
    %16:3 = fork [3] %15 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %18:2 = fork [2] %17 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %19 = constant %18#1 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 3 : i32} : <>, <i32>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %21 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = -1 : i32} : <>, <i32>
    %22 = addi %11#2, %21 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %23 = andi %12, %13 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %24 = cmpi ult, %22, %19 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %25 = buffer %24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer129"} : <i1>
    %26 = buffer %25, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer130"} : <i1>
    %27:6 = fork [6] %26 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %28 = constant %16#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %27#1, %28 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %29 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %30:2 = fork [2] %29 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %31 = constant %16#1 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = -607000171 : i31} : <>, <i31>
    %trueResult_8, %falseResult_9 = cond_br %27#2, %31 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i31>
    sink %falseResult_9 {handshake.name = "sink5"} : <i31>
    %32 = extui %trueResult_8 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i31> to <i32>
    %33 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer122"} : <i32>
    %34 = buffer %33, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer123"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %27#5, %34 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %35 = buffer %23, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer128"} : <i2>
    %trueResult_12, %falseResult_13 = cond_br %27#0, %35 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i2>
    %trueResult_14, %falseResult_15 = cond_br %27#4, %16#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %trueResult_16, %falseResult_17 = cond_br %27#3, %11#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %trueResult_16 {handshake.name = "sink6"} : <i32>
    %36:2 = fork [2] %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i2>
    %37 = buffer %36#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer133"} : <i2>
    %38 = extui %37 {handshake.bb = 2 : ui32, handshake.name = "extui3"} : <i2> to <i32>
    %39:3 = fork [3] %falseResult_15 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %40 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %41 = constant %40 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 2 : i32} : <>, <i32>
    %42:2 = fork [2] %41 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %43 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %44 = constant %43 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = -4 : i32} : <>, <i32>
    %45 = buffer %falseResult_17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer132"} : <i32>
    %46 = subi %45, %38 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer134"} : <i32>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer135"} : <i32>
    %49:2 = fork [2] %48 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %50 = addi %49#1, %44 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %51 = shrui %50, %42#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %52 = shli %51, %42#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %53 = constant %39#0 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %54 = extui %53 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %55 = constant %39#1 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = -607000171 : i31} : <>, <i31>
    %56 = extui %55 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i31> to <i32>
    %57 = buffer %trueResult_18, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer80"} : <i32>
    %58 = mux %79#1 [%54, %57] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i32>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i32>
    %61:5 = fork [5] %60 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %62 = buffer %trueResult_20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer81"} : <i32>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer82"} : <i32>
    %64 = mux %79#2 [%56, %63] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %65:3 = fork [3] %64 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %66 = buffer %trueResult_22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer83"} : <i32>
    %67 = mux %79#3 [%falseResult_11, %66] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %68:5 = fork [5] %67 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %69 = buffer %trueResult_24, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer84"} : <i2>
    %70 = mux %79#0 [%36#0, %69] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i2>, <i2>] to <i2>
    %71 = buffer %trueResult_26, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer85"} : <i32>
    %72 = mux %79#4 [%49#0, %71] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %73 = buffer %72, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %74:2 = fork [2] %73 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %75 = buffer %trueResult_28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer86"} : <i32>
    %76 = mux %79#5 [%52, %75] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%39#2, %trueResult_30]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %77 = buffer %index, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i1>
    %78 = buffer %77, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i1>
    %79:6 = fork [6] %78 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %80 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %81 = constant %80 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 4 : i32} : <>, <i32>
    %82 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %83 = constant %82 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %84 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %85 = constant %84 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 31 : i32} : <>, <i32>
    %86:4 = fork [4] %85 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %87 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %88:4 = fork [4] %87 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <>
    %89 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %90 = constant %89 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = 27 : i32} : <>, <i32>
    %91:4 = fork [4] %90 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %92 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %93 = constant %92 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 2 : i32} : <>, <i32>
    %94 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %95 = constant %94 {handshake.bb = 3 : ui32, handshake.name = "constant25", value = 3 : i32} : <>, <i32>
    %96 = shrui %65#2, %91#3 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %97:3 = fork [3] %96 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %98 = trunci %97#0 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i3>
    %99 = constant %88#0 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = -1 : i3} : <>, <i3>
    %100 = andi %98, %99 {handshake.bb = 3 : ui32, handshake.name = "andi1"} : <i3>
    %101 = buffer %100, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i3>
    %102 = buffer %101, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i3>
    %103 = extui %102 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i3> to <i32>
    %104 = buffer %65#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %105 = shli %104, %103 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %106 = buffer %68#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %107 = buffer %97#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %108 = shrui %106, %107 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %109 = buffer %105, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i32>
    %110 = buffer %109, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i32>
    %111 = buffer %108, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i32>
    %112 = buffer %111, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i32>
    %113 = xori %110, %112 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %114 = xori %97#1, %86#3 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %115 = buffer %65#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i32>
    %116 = buffer %114, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i32>
    %117 = buffer %116, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i32>
    %118 = shrsi %115, %117 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %119 = buffer %118, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i32>
    %120 = buffer %119, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i32>
    %121 = xori %113, %120 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %122 = xori %121, %61#4 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %123 = buffer %122, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i32>
    %124 = buffer %123, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i32>
    %125:3 = fork [3] %124 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %126 = buffer %61#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i32>
    %127 = addi %126, %83 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %128 = buffer %91#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %129 = shrui %125#2, %128 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %130:3 = fork [3] %129 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %131 = trunci %130#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i3>
    %132 = constant %88#1 {handshake.bb = 3 : ui32, handshake.name = "constant9", value = -1 : i3} : <>, <i3>
    %133 = buffer %132, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i3>
    %134 = andi %131, %133 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i3>
    %135 = buffer %134, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <i3>
    %136 = buffer %135, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <i3>
    %137 = extui %136 {handshake.bb = 3 : ui32, handshake.name = "extui7"} : <i3> to <i32>
    %138 = buffer %125#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i32>
    %139 = shli %138, %137 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %140 = buffer %68#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %141 = shrui %140, %130#2 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i32>
    %142 = buffer %141, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <i32>
    %143 = buffer %142, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer45"} : <i32>
    %144 = xori %139, %143 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %145 = buffer %86#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %146 = xori %130#1, %145 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %147 = buffer %125#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i32>
    %148 = buffer %146, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer48"} : <i32>
    %149 = shrsi %147, %148 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %150 = buffer %144, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer46"} : <i32>
    %151 = buffer %150, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer47"} : <i32>
    %152 = buffer %149, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer49"} : <i32>
    %153 = buffer %152, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer50"} : <i32>
    %154 = xori %151, %153 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %155 = xori %154, %127 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %156:3 = fork [3] %155 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %157 = addi %61#2, %93 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %158 = buffer %91#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %159 = buffer %156#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer55"} : <i32>
    %160 = buffer %159, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer56"} : <i32>
    %161 = shrui %160, %158 {handshake.bb = 3 : ui32, handshake.name = "shrui5"} : <i32>
    %162:3 = fork [3] %161 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %163 = trunci %162#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i3>
    %164 = buffer %88#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <>
    %165 = constant %164 {handshake.bb = 3 : ui32, handshake.name = "constant10", value = -1 : i3} : <>, <i3>
    %166 = andi %163, %165 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i3>
    %167 = buffer %166, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer58"} : <i3>
    %168 = buffer %167, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer59"} : <i3>
    %169 = extui %168 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i3> to <i32>
    %170 = buffer %156#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer53"} : <i32>
    %171 = buffer %170, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer54"} : <i32>
    %172 = shli %171, %169 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %173 = buffer %68#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %174 = shrui %173, %162#2 {handshake.bb = 3 : ui32, handshake.name = "shrui6"} : <i32>
    %175 = buffer %174, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer60"} : <i32>
    %176 = buffer %175, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer61"} : <i32>
    %177 = xori %172, %176 {handshake.bb = 3 : ui32, handshake.name = "xori8"} : <i32>
    %178 = buffer %86#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %179 = xori %162#1, %178 {handshake.bb = 3 : ui32, handshake.name = "xori9"} : <i32>
    %180 = buffer %156#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer51"} : <i32>
    %181 = buffer %180, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer52"} : <i32>
    %182 = buffer %179, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer64"} : <i32>
    %183 = buffer %182, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer65"} : <i32>
    %184 = shrsi %181, %183 {handshake.bb = 3 : ui32, handshake.name = "shrsi2"} : <i32>
    %185 = buffer %177, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer62"} : <i32>
    %186 = buffer %185, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer63"} : <i32>
    %187 = buffer %184, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer66"} : <i32>
    %188 = xori %186, %187 {handshake.bb = 3 : ui32, handshake.name = "xori10"} : <i32>
    %189 = buffer %157, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer57"} : <i32>
    %190 = xori %188, %189 {handshake.bb = 3 : ui32, handshake.name = "xori11"} : <i32>
    %191 = buffer %190, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer67"} : <i32>
    %192 = buffer %191, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer68"} : <i32>
    %193:3 = fork [3] %192 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %194 = buffer %61#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i32>
    %195 = addi %194, %95 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %196 = buffer %91#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %197 = shrui %193#2, %196 {handshake.bb = 3 : ui32, handshake.name = "shrui7"} : <i32>
    %198:3 = fork [3] %197 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i32>
    %199 = trunci %198#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i3>
    %200 = buffer %88#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <>
    %201 = constant %200 {handshake.bb = 3 : ui32, handshake.name = "constant32", value = -1 : i3} : <>, <i3>
    %202 = andi %199, %201 {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i3>
    %203 = extui %202 {handshake.bb = 3 : ui32, handshake.name = "extui9"} : <i3> to <i32>
    %204 = shli %193#1, %203 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %205 = buffer %68#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %206 = shrui %205, %198#2 {handshake.bb = 3 : ui32, handshake.name = "shrui8"} : <i32>
    %207 = buffer %204, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer70"} : <i32>
    %208 = buffer %207, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer71"} : <i32>
    %209 = buffer %206, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer72"} : <i32>
    %210 = xori %208, %209 {handshake.bb = 3 : ui32, handshake.name = "xori12"} : <i32>
    %211 = buffer %86#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %212 = xori %198#1, %211 {handshake.bb = 3 : ui32, handshake.name = "xori13"} : <i32>
    %213 = buffer %193#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer69"} : <i32>
    %214 = buffer %212, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer75"} : <i32>
    %215 = shrsi %213, %214 {handshake.bb = 3 : ui32, handshake.name = "shrsi3"} : <i32>
    %216 = buffer %210, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer73"} : <i32>
    %217 = buffer %216, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer74"} : <i32>
    %218 = buffer %215, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer76"} : <i32>
    %219 = buffer %218, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer77"} : <i32>
    %220 = xori %217, %219 {handshake.bb = 3 : ui32, handshake.name = "xori14"} : <i32>
    %221 = xori %220, %195 {handshake.bb = 3 : ui32, handshake.name = "xori15"} : <i32>
    %222 = addi %61#0, %81 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %223 = buffer %222, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer78"} : <i32>
    %224:2 = fork [2] %223 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %225 = cmpi ne, %224#1, %74#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %226 = buffer %225, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer79"} : <i1>
    %227:7 = fork [7] %226 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %227#6, %224#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %227#5, %221 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %228 = buffer %68#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %227#4, %228 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %229 = buffer %70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i2>
    %trueResult_24, %falseResult_25 = cond_br %227#0, %229 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i2>
    %trueResult_26, %falseResult_27 = cond_br %227#3, %74#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_27 {handshake.name = "sink9"} : <i32>
    %230 = buffer %76, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %227#2, %230 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %231 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <>
    %232 = buffer %231, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <>
    %trueResult_30, %falseResult_31 = cond_br %227#1, %232 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %233 = source {handshake.bb = 4 : ui32, handshake.name = "source12"} : <>
    %234 = constant %233 {handshake.bb = 4 : ui32, handshake.name = "constant26", value = 4 : i32} : <>, <i32>
    %235 = addi %falseResult_29, %234 {handshake.bb = 4 : ui32, handshake.name = "addi6"} : <i32>
    %236:2 = fork [2] %falseResult_21 {handshake.bb = 4 : ui32, handshake.name = "fork29"} : <i32>
    %237 = mux %247#1 [%30#0, %236#1] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %238 = buffer %235, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer136"} : <i32>
    %239 = buffer %238, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer137"} : <i32>
    %240 = mux %247#2 [%30#1, %239] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %241 = mux %247#3 [%32, %236#0] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %242 = mux %247#4 [%trueResult_10, %falseResult_23] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %243 = buffer %trueResult_12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer131"} : <i2>
    %244 = mux %247#0 [%243, %falseResult_25] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i2>, <i2>] to <i2>
    %245:2 = fork [2] %244 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i2>
    %result_32, %index_33 = control_merge [%trueResult_14, %falseResult_31]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %246 = buffer %index_33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer140"} : <i1>
    %247:5 = fork [5] %246 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i1>
    %248 = buffer %result_32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer139"} : <>
    %249:3 = fork [3] %248 {handshake.bb = 5 : ui32, handshake.name = "fork32"} : <>
    %250 = constant %249#0 {handshake.bb = 5 : ui32, handshake.name = "constant33", value = 0 : i2} : <>, <i2>
    %251 = buffer %250, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer141"} : <i2>
    %252 = cmpi ne, %245#1, %251 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i2>
    %253 = buffer %252, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer142"} : <i1>
    %254 = buffer %253, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer143"} : <i1>
    %255:7 = fork [7] %254 {handshake.bb = 5 : ui32, handshake.name = "fork33"} : <i1>
    %trueResult_34, %falseResult_35 = cond_br %255#1, %240 {handshake.bb = 5 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink11"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %255#2, %241 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %falseResult_37 {handshake.name = "sink12"} : <i32>
    %256 = constant %249#1 {handshake.bb = 5 : ui32, handshake.name = "constant34", value = false} : <>, <i1>
    %trueResult_38, %falseResult_39 = cond_br %255#6, %256 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i1>
    sink %falseResult_39 {handshake.name = "sink13"} : <i1>
    %257 = extui %trueResult_38 {handshake.bb = 5 : ui32, handshake.name = "extui10"} : <i1> to <i32>
    %trueResult_40, %falseResult_41 = cond_br %255#3, %242 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink14"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %255#0, %245#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i2>
    sink %falseResult_43 {handshake.name = "sink15"} : <i2>
    %trueResult_44, %falseResult_45 = cond_br %255#4, %249#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <>
    %258 = buffer %237, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer138"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %255#5, %258 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %trueResult_46 {handshake.name = "sink16"} : <i32>
    %259 = mux %279#1 [%trueResult_34, %trueResult_50] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %260 = buffer %259, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer87"} : <i32>
    %261 = buffer %260, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer88"} : <i32>
    %262:2 = fork [2] %261 {handshake.bb = 6 : ui32, handshake.name = "fork34"} : <i32>
    %263 = buffer %279#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer103"} : <i1>
    %264 = buffer %263, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer104"} : <i1>
    %265 = buffer %trueResult_52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer119"} : <i32>
    %266 = buffer %265, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer120"} : <i32>
    %267 = mux %264 [%trueResult_36, %266] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %268:3 = fork [3] %267 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i32>
    %269 = mux %279#3 [%257, %trueResult_54] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %270 = mux %279#4 [%trueResult_40, %trueResult_56] {handshake.bb = 6 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %271 = buffer %270, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer94"} : <i32>
    %272 = buffer %271, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer95"} : <i32>
    %273:2 = fork [2] %272 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i32>
    %274 = mux %279#0 [%trueResult_42, %trueResult_58] {handshake.bb = 6 : ui32, handshake.name = "mux15"} : <i1>, [<i2>, <i2>] to <i2>
    %275:2 = fork [2] %274 {handshake.bb = 6 : ui32, handshake.name = "fork37"} : <i2>
    %276 = buffer %275#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer99"} : <i2>
    %277 = buffer %276, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer100"} : <i2>
    %278 = extui %277 {handshake.bb = 6 : ui32, handshake.name = "extui11"} : <i2> to <i32>
    %result_48, %index_49 = control_merge [%trueResult_44, %trueResult_60]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %279:5 = fork [5] %index_49 {handshake.bb = 6 : ui32, handshake.name = "fork38"} : <i1>
    %280 = source {handshake.bb = 6 : ui32, handshake.name = "source13"} : <>
    %281 = constant %280 {handshake.bb = 6 : ui32, handshake.name = "constant28", value = 1 : i32} : <>, <i32>
    %282:2 = fork [2] %281 {handshake.bb = 6 : ui32, handshake.name = "fork39"} : <i32>
    %283 = source {handshake.bb = 6 : ui32, handshake.name = "source14"} : <>
    %284 = constant %283 {handshake.bb = 6 : ui32, handshake.name = "constant29", value = 31 : i32} : <>, <i32>
    %285 = source {handshake.bb = 6 : ui32, handshake.name = "source15"} : <>
    %286 = source {handshake.bb = 6 : ui32, handshake.name = "source16"} : <>
    %287 = constant %286 {handshake.bb = 6 : ui32, handshake.name = "constant31", value = 27 : i32} : <>, <i32>
    %288 = shrui %268#2, %287 {handshake.bb = 6 : ui32, handshake.name = "shrui9"} : <i32>
    %289:3 = fork [3] %288 {handshake.bb = 6 : ui32, handshake.name = "fork40"} : <i32>
    %290 = trunci %289#0 {handshake.bb = 6 : ui32, handshake.name = "trunci5"} : <i32> to <i3>
    %291 = constant %285 {handshake.bb = 6 : ui32, handshake.name = "constant35", value = -1 : i3} : <>, <i3>
    %292 = andi %290, %291 {handshake.bb = 6 : ui32, handshake.name = "andi5"} : <i3>
    %293 = buffer %292, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer108"} : <i3>
    %294 = buffer %293, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer109"} : <i3>
    %295 = extui %294 {handshake.bb = 6 : ui32, handshake.name = "extui12"} : <i3> to <i32>
    %296 = buffer %268#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer90"} : <i32>
    %297 = buffer %296, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer91"} : <i32>
    %298 = shli %297, %295 {handshake.bb = 6 : ui32, handshake.name = "shli5"} : <i32>
    %299 = buffer %289#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer106"} : <i32>
    %300 = buffer %299, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer107"} : <i32>
    %301 = shrui %273#1, %300 {handshake.bb = 6 : ui32, handshake.name = "shrui10"} : <i32>
    %302 = xori %298, %301 {handshake.bb = 6 : ui32, handshake.name = "xori16"} : <i32>
    %303 = xori %289#1, %284 {handshake.bb = 6 : ui32, handshake.name = "xori17"} : <i32>
    %304 = buffer %268#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer89"} : <i32>
    %305 = buffer %303, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer112"} : <i32>
    %306 = buffer %305, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer113"} : <i32>
    %307 = shrsi %304, %306 {handshake.bb = 6 : ui32, handshake.name = "shrsi4"} : <i32>
    %308 = buffer %302, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer110"} : <i32>
    %309 = buffer %308, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer111"} : <i32>
    %310 = buffer %307, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer114"} : <i32>
    %311 = buffer %310, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer115"} : <i32>
    %312 = xori %309, %311 {handshake.bb = 6 : ui32, handshake.name = "xori18"} : <i32>
    %313 = xori %312, %262#1 {handshake.bb = 6 : ui32, handshake.name = "xori19"} : <i32>
    %314 = buffer %282#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer105"} : <i32>
    %315 = addi %262#0, %314 {handshake.bb = 6 : ui32, handshake.name = "addi7"} : <i32>
    %316 = buffer %269, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer92"} : <i32>
    %317 = buffer %316, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer93"} : <i32>
    %318 = addi %317, %282#0 {handshake.bb = 6 : ui32, handshake.name = "addi8"} : <i32>
    %319:2 = fork [2] %318 {handshake.bb = 6 : ui32, handshake.name = "fork41"} : <i32>
    %320 = cmpi ne, %319#1, %278 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %321 = buffer %320, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer117"} : <i1>
    %322 = buffer %321, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer118"} : <i1>
    %323:6 = fork [6] %322 {handshake.bb = 6 : ui32, handshake.name = "fork42"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %323#5, %315 {handshake.bb = 6 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink17"} : <i32>
    %trueResult_52, %falseResult_53 = cond_br %323#4, %313 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %324 = buffer %319#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer116"} : <i32>
    %trueResult_54, %falseResult_55 = cond_br %323#3, %324 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_55 {handshake.name = "sink18"} : <i32>
    %325 = buffer %273#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer96"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %323#2, %325 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %falseResult_57 {handshake.name = "sink19"} : <i32>
    %326 = buffer %275#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer97"} : <i2>
    %327 = buffer %326, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer98"} : <i2>
    %trueResult_58, %falseResult_59 = cond_br %323#0, %327 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i2>
    sink %falseResult_59 {handshake.name = "sink20"} : <i2>
    %328 = buffer %result_48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer101"} : <>
    %329 = buffer %328, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer102"} : <>
    %trueResult_60, %falseResult_61 = cond_br %323#1, %329 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %330 = buffer %falseResult_47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer144"} : <i32>
    %331 = buffer %index_63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer145"} : <i2>
    %332 = mux %331 [%8, %330, %falseResult_53] {handshake.bb = 7 : ui32, handshake.name = "mux16"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_62, %index_63 = control_merge [%falseResult_3, %falseResult_45, %falseResult_61]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    sink %result_62 {handshake.name = "sink21"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %332, %0#1 : <i32>, <>
  }
}

