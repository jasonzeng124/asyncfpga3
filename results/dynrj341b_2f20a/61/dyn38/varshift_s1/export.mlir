module {
  handshake.func @varshift(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.083333332999999996 : f64, "1" = 5.000000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [6 : ui32]}>, resNames = ["out0", "end"]} {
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
    %7 = extui %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i31> to <i32>
    %8:3 = fork [3] %trueResult_0 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %9 = trunci %8#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i3>
    %10 = constant %13#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = -1 : i3} : <>, <i3>
    %11:3 = fork [3] %trueResult_2 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %12 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %13:2 = fork [2] %12 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %14 = constant %13#1 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = 7 : i32} : <>, <i32>
    %15 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %16 = constant %15 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = -1 : i32} : <>, <i32>
    %17 = buffer %8#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %18 = addi %17, %16 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %19 = andi %9, %10 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i3>
    %20 = cmpi ult, %18, %14 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %21:6 = fork [6] %20 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %22 = constant %11#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %21#1, %22 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %23 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %24:2 = fork [2] %23 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %25 = constant %11#1 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = -607000171 : i31} : <>, <i31>
    %trueResult_8, %falseResult_9 = cond_br %21#2, %25 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i31>
    sink %falseResult_9 {handshake.name = "sink5"} : <i31>
    %26 = extui %trueResult_8 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i31> to <i32>
    %trueResult_10, %falseResult_11 = cond_br %21#5, %trueResult {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %21#0, %19 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i3>
    %trueResult_14, %falseResult_15 = cond_br %21#4, %11#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %27 = buffer %21#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %27, %8#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %trueResult_16 {handshake.name = "sink6"} : <i32>
    %28:2 = fork [2] %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i3>
    %29 = extui %28#1 {handshake.bb = 2 : ui32, handshake.name = "extui3"} : <i3> to <i32>
    %30 = buffer %falseResult_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <>
    %31:3 = fork [3] %30 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %32 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %33 = constant %32 {handshake.bb = 2 : ui32, handshake.name = "constant19", value = 3 : i32} : <>, <i32>
    %34:2 = fork [2] %33 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %35 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %36 = constant %35 {handshake.bb = 2 : ui32, handshake.name = "constant20", value = -8 : i32} : <>, <i32>
    %37 = buffer %29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i32>
    %38 = subi %falseResult_17, %37 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %39:2 = fork [2] %38 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %40 = addi %39#1, %36 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %41 = shrui %40, %34#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %42 = shli %41, %34#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %43 = constant %31#0 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %44 = extui %43 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %45 = constant %31#1 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = -607000171 : i31} : <>, <i31>
    %46 = extui %45 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i31> to <i32>
    %47 = mux %71#1 [%44, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %49:9 = fork [9] %48 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %50 = mux %71#2 [%46, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %53:3 = fork [3] %52 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %54 = buffer %trueResult_22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer92"} : <i32>
    %55 = mux %71#3 [%falseResult_11, %54] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %58:9 = fork [9] %57 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %59 = buffer %71#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i1>
    %60 = buffer %trueResult_24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer93"} : <i3>
    %61 = mux %59 [%28#0, %60] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i3>, <i3>] to <i3>
    %62 = mux %71#4 [%39#0, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %64 = buffer %63, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i32>
    %65:2 = fork [2] %64 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %66 = buffer %42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i32>
    %67 = buffer %71#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i1>
    %68 = buffer %trueResult_28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer94"} : <i32>
    %69 = mux %67 [%66, %68] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %70 = buffer %trueResult_30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer95"} : <>
    %result, %index = control_merge [%31#2, %70]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %71:6 = fork [6] %index {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %72 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %73 = constant %72 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 8 : i32} : <>, <i32>
    %74 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %75 = constant %74 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = 6 : i32} : <>, <i32>
    %76 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %77 = constant %76 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 5 : i32} : <>, <i32>
    %78 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %79 = constant %78 {handshake.bb = 3 : ui32, handshake.name = "constant25", value = 4 : i32} : <>, <i32>
    %80 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %81 = constant %80 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 2 : i32} : <>, <i32>
    %82 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %83 = constant %82 {handshake.bb = 3 : ui32, handshake.name = "constant27", value = 1 : i32} : <>, <i32>
    %84 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %85 = constant %84 {handshake.bb = 3 : ui32, handshake.name = "constant28", value = 31 : i32} : <>, <i32>
    %86:8 = fork [8] %85 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %87 = source {handshake.bb = 3 : ui32, handshake.name = "source12"} : <>
    %88 = constant %87 {handshake.bb = 3 : ui32, handshake.name = "constant29", value = 27 : i32} : <>, <i32>
    %89:8 = fork [8] %88 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %90 = source {handshake.bb = 3 : ui32, handshake.name = "source13"} : <>
    %91 = constant %90 {handshake.bb = 3 : ui32, handshake.name = "constant30", value = 3 : i32} : <>, <i32>
    %92 = source {handshake.bb = 3 : ui32, handshake.name = "source14"} : <>
    %93:9 = fork [9] %92 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <>
    %94 = constant %93#8 {handshake.bb = 3 : ui32, handshake.name = "constant31", value = 7 : i32} : <>, <i32>
    %95 = shrui %53#2, %89#7 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %96:3 = fork [3] %95 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %97 = trunci %96#0 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i3>
    %98 = constant %93#0 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = -1 : i3} : <>, <i3>
    %99 = buffer %98, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer50"} : <i3>
    %100 = andi %97, %99 {handshake.bb = 3 : ui32, handshake.name = "andi1"} : <i3>
    %101 = extui %100 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i3> to <i32>
    %102 = buffer %53#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %103 = shli %102, %101 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %104 = shrui %58#8, %96#2 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %105 = xori %103, %104 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %106 = xori %96#1, %86#7 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %107 = shrsi %53#0, %106 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %108 = xori %105, %107 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %109 = buffer %49#8, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %110 = xori %108, %109 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %111:3 = fork [3] %110 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %112 = buffer %49#7, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %113 = addi %112, %83 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %114 = buffer %89#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer46"} : <i32>
    %115 = buffer %111#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer53"} : <i32>
    %116 = shrui %115, %114 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %117:3 = fork [3] %116 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %118 = trunci %117#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i3>
    %119 = buffer %93#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer47"} : <>
    %120 = constant %119 {handshake.bb = 3 : ui32, handshake.name = "constant9", value = -1 : i3} : <>, <i3>
    %121 = andi %118, %120 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i3>
    %122 = extui %121 {handshake.bb = 3 : ui32, handshake.name = "extui7"} : <i3> to <i32>
    %123 = buffer %111#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer52"} : <i32>
    %124 = shli %123, %122 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %125 = buffer %58#7, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %126 = shrui %125, %117#2 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i32>
    %127 = xori %124, %126 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %128 = buffer %86#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i32>
    %129 = xori %117#1, %128 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %130 = buffer %111#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer51"} : <i32>
    %131 = shrsi %130, %129 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %132 = xori %127, %131 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %133 = xori %132, %113 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %134:3 = fork [3] %133 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %135 = buffer %49#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %136 = addi %135, %81 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %137 = buffer %89#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer45"} : <i32>
    %138 = shrui %134#2, %137 {handshake.bb = 3 : ui32, handshake.name = "shrui5"} : <i32>
    %139 = buffer %138, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer56"} : <i32>
    %140:3 = fork [3] %139 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %141 = trunci %140#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i3>
    %142 = buffer %93#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer48"} : <>
    %143 = constant %142 {handshake.bb = 3 : ui32, handshake.name = "constant10", value = -1 : i3} : <>, <i3>
    %144 = andi %141, %143 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i3>
    %145 = extui %144 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i3> to <i32>
    %146 = buffer %134#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer55"} : <i32>
    %147 = shli %146, %145 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %148 = buffer %58#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %149 = shrui %148, %140#2 {handshake.bb = 3 : ui32, handshake.name = "shrui6"} : <i32>
    %150 = xori %147, %149 {handshake.bb = 3 : ui32, handshake.name = "xori8"} : <i32>
    %151 = buffer %86#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i32>
    %152 = xori %140#1, %151 {handshake.bb = 3 : ui32, handshake.name = "xori9"} : <i32>
    %153 = buffer %134#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer54"} : <i32>
    %154 = shrsi %153, %152 {handshake.bb = 3 : ui32, handshake.name = "shrsi2"} : <i32>
    %155 = xori %150, %154 {handshake.bb = 3 : ui32, handshake.name = "xori10"} : <i32>
    %156 = xori %155, %136 {handshake.bb = 3 : ui32, handshake.name = "xori11"} : <i32>
    %157 = buffer %156, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer57"} : <i32>
    %158:3 = fork [3] %157 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %159 = buffer %49#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %160 = addi %159, %91 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %161 = buffer %89#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <i32>
    %162 = shrui %158#2, %161 {handshake.bb = 3 : ui32, handshake.name = "shrui7"} : <i32>
    %163:3 = fork [3] %162 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i32>
    %164 = trunci %163#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i3>
    %165 = buffer %93#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer49"} : <>
    %166 = constant %165 {handshake.bb = 3 : ui32, handshake.name = "constant11", value = -1 : i3} : <>, <i3>
    %167 = andi %164, %166 {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i3>
    %168 = extui %167 {handshake.bb = 3 : ui32, handshake.name = "extui9"} : <i3> to <i32>
    %169 = shli %158#1, %168 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %170 = buffer %58#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %171 = shrui %170, %163#2 {handshake.bb = 3 : ui32, handshake.name = "shrui8"} : <i32>
    %172 = buffer %169, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer58"} : <i32>
    %173 = buffer %171, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer59"} : <i32>
    %174 = xori %172, %173 {handshake.bb = 3 : ui32, handshake.name = "xori12"} : <i32>
    %175 = buffer %86#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i32>
    %176 = xori %163#1, %175 {handshake.bb = 3 : ui32, handshake.name = "xori13"} : <i32>
    %177 = shrsi %158#0, %176 {handshake.bb = 3 : ui32, handshake.name = "shrsi3"} : <i32>
    %178 = buffer %177, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer60"} : <i32>
    %179 = xori %174, %178 {handshake.bb = 3 : ui32, handshake.name = "xori14"} : <i32>
    %180 = xori %179, %160 {handshake.bb = 3 : ui32, handshake.name = "xori15"} : <i32>
    %181:3 = fork [3] %180 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %182 = addi %49#4, %79 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %183 = buffer %89#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <i32>
    %184 = shrui %181#2, %183 {handshake.bb = 3 : ui32, handshake.name = "shrui9"} : <i32>
    %185 = buffer %184, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer64"} : <i32>
    %186:3 = fork [3] %185 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i32>
    %187 = trunci %186#0 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i32> to <i3>
    %188 = constant %93#4 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = -1 : i3} : <>, <i3>
    %189 = buffer %188, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer65"} : <i3>
    %190 = andi %187, %189 {handshake.bb = 3 : ui32, handshake.name = "andi5"} : <i3>
    %191 = extui %190 {handshake.bb = 3 : ui32, handshake.name = "extui10"} : <i3> to <i32>
    %192 = buffer %181#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer62"} : <i32>
    %193 = shli %192, %191 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i32>
    %194 = buffer %58#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %195 = shrui %194, %186#2 {handshake.bb = 3 : ui32, handshake.name = "shrui10"} : <i32>
    %196 = buffer %193, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer66"} : <i32>
    %197 = buffer %195, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer67"} : <i32>
    %198 = xori %196, %197 {handshake.bb = 3 : ui32, handshake.name = "xori16"} : <i32>
    %199 = buffer %86#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i32>
    %200 = xori %186#1, %199 {handshake.bb = 3 : ui32, handshake.name = "xori17"} : <i32>
    %201 = buffer %181#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer61"} : <i32>
    %202 = shrsi %201, %200 {handshake.bb = 3 : ui32, handshake.name = "shrsi4"} : <i32>
    %203 = buffer %198, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer68"} : <i32>
    %204 = buffer %202, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer69"} : <i32>
    %205 = xori %203, %204 {handshake.bb = 3 : ui32, handshake.name = "xori18"} : <i32>
    %206 = buffer %182, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer63"} : <i32>
    %207 = xori %205, %206 {handshake.bb = 3 : ui32, handshake.name = "xori19"} : <i32>
    %208:3 = fork [3] %207 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i32>
    %209 = buffer %49#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %210 = addi %209, %77 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %211 = buffer %89#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <i32>
    %212 = shrui %208#2, %211 {handshake.bb = 3 : ui32, handshake.name = "shrui11"} : <i32>
    %213 = buffer %212, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer72"} : <i32>
    %214:3 = fork [3] %213 {handshake.bb = 3 : ui32, handshake.name = "fork30"} : <i32>
    %215 = trunci %214#0 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i32> to <i3>
    %216 = constant %93#5 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = -1 : i3} : <>, <i3>
    %217 = buffer %216, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer73"} : <i3>
    %218 = andi %215, %217 {handshake.bb = 3 : ui32, handshake.name = "andi6"} : <i3>
    %219 = extui %218 {handshake.bb = 3 : ui32, handshake.name = "extui11"} : <i3> to <i32>
    %220 = buffer %208#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer71"} : <i32>
    %221 = shli %220, %219 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i32>
    %222 = buffer %58#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %223 = shrui %222, %214#2 {handshake.bb = 3 : ui32, handshake.name = "shrui12"} : <i32>
    %224 = xori %221, %223 {handshake.bb = 3 : ui32, handshake.name = "xori20"} : <i32>
    %225 = buffer %86#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i32>
    %226 = xori %214#1, %225 {handshake.bb = 3 : ui32, handshake.name = "xori21"} : <i32>
    %227 = buffer %208#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer70"} : <i32>
    %228 = shrsi %227, %226 {handshake.bb = 3 : ui32, handshake.name = "shrsi5"} : <i32>
    %229 = xori %224, %228 {handshake.bb = 3 : ui32, handshake.name = "xori22"} : <i32>
    %230 = xori %229, %210 {handshake.bb = 3 : ui32, handshake.name = "xori23"} : <i32>
    %231:3 = fork [3] %230 {handshake.bb = 3 : ui32, handshake.name = "fork31"} : <i32>
    %232 = buffer %49#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %233 = addi %232, %75 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %234 = buffer %89#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i32>
    %235 = shrui %231#2, %234 {handshake.bb = 3 : ui32, handshake.name = "shrui13"} : <i32>
    %236:3 = fork [3] %235 {handshake.bb = 3 : ui32, handshake.name = "fork32"} : <i32>
    %237 = buffer %236#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer76"} : <i32>
    %238 = trunci %237 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i32> to <i3>
    %239 = constant %93#6 {handshake.bb = 3 : ui32, handshake.name = "constant38", value = -1 : i3} : <>, <i3>
    %240 = buffer %239, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer79"} : <i3>
    %241 = andi %238, %240 {handshake.bb = 3 : ui32, handshake.name = "andi7"} : <i3>
    %242 = extui %241 {handshake.bb = 3 : ui32, handshake.name = "extui12"} : <i3> to <i32>
    %243 = buffer %231#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer75"} : <i32>
    %244 = shli %243, %242 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i32>
    %245 = buffer %58#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %246 = buffer %236#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer78"} : <i32>
    %247 = shrui %245, %246 {handshake.bb = 3 : ui32, handshake.name = "shrui14"} : <i32>
    %248 = xori %244, %247 {handshake.bb = 3 : ui32, handshake.name = "xori24"} : <i32>
    %249 = buffer %86#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i32>
    %250 = buffer %236#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer77"} : <i32>
    %251 = xori %250, %249 {handshake.bb = 3 : ui32, handshake.name = "xori25"} : <i32>
    %252 = buffer %231#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer74"} : <i32>
    %253 = shrsi %252, %251 {handshake.bb = 3 : ui32, handshake.name = "shrsi6"} : <i32>
    %254 = xori %248, %253 {handshake.bb = 3 : ui32, handshake.name = "xori26"} : <i32>
    %255 = xori %254, %233 {handshake.bb = 3 : ui32, handshake.name = "xori27"} : <i32>
    %256 = buffer %255, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer80"} : <i32>
    %257:3 = fork [3] %256 {handshake.bb = 3 : ui32, handshake.name = "fork33"} : <i32>
    %258 = addi %49#1, %94 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %259 = buffer %89#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i32>
    %260 = shrui %257#2, %259 {handshake.bb = 3 : ui32, handshake.name = "shrui15"} : <i32>
    %261:3 = fork [3] %260 {handshake.bb = 3 : ui32, handshake.name = "fork34"} : <i32>
    %262 = trunci %261#0 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i32> to <i3>
    %263 = constant %93#7 {handshake.bb = 3 : ui32, handshake.name = "constant39", value = -1 : i3} : <>, <i3>
    %264 = buffer %263, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer83"} : <i3>
    %265 = andi %262, %264 {handshake.bb = 3 : ui32, handshake.name = "andi8"} : <i3>
    %266 = extui %265 {handshake.bb = 3 : ui32, handshake.name = "extui13"} : <i3> to <i32>
    %267 = shli %257#1, %266 {handshake.bb = 3 : ui32, handshake.name = "shli8"} : <i32>
    %268 = buffer %58#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %269 = shrui %268, %261#2 {handshake.bb = 3 : ui32, handshake.name = "shrui16"} : <i32>
    %270 = buffer %267, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer84"} : <i32>
    %271 = buffer %269, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer85"} : <i32>
    %272 = xori %270, %271 {handshake.bb = 3 : ui32, handshake.name = "xori28"} : <i32>
    %273 = buffer %86#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i32>
    %274 = xori %261#1, %273 {handshake.bb = 3 : ui32, handshake.name = "xori29"} : <i32>
    %275 = buffer %257#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer81"} : <i32>
    %276 = buffer %274, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer86"} : <i32>
    %277 = shrsi %275, %276 {handshake.bb = 3 : ui32, handshake.name = "shrsi7"} : <i32>
    %278 = xori %272, %277 {handshake.bb = 3 : ui32, handshake.name = "xori30"} : <i32>
    %279 = buffer %258, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer82"} : <i32>
    %280 = xori %278, %279 {handshake.bb = 3 : ui32, handshake.name = "xori31"} : <i32>
    %281 = buffer %49#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %282 = addi %281, %73 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %283:2 = fork [2] %282 {handshake.bb = 3 : ui32, handshake.name = "fork35"} : <i32>
    %284 = cmpi ne, %283#1, %65#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %285:7 = fork [7] %284 {handshake.bb = 3 : ui32, handshake.name = "fork36"} : <i1>
    %286 = buffer %283#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer87"} : <i32>
    %287 = buffer %285#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer91"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %287, %286 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %288 = buffer %285#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer90"} : <i1>
    %trueResult_20, %falseResult_21 = cond_br %288, %280 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %trueResult_22, %falseResult_23 = cond_br %285#4, %58#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %289 = buffer %61, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i3>
    %trueResult_24, %falseResult_25 = cond_br %285#0, %289 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i3>
    %290 = buffer %65#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %291 = buffer %285#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer89"} : <i1>
    %trueResult_26, %falseResult_27 = cond_br %291, %290 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_27 {handshake.name = "sink9"} : <i32>
    %292 = buffer %69, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %285#2, %292 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %293 = buffer %result, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <>
    %294 = buffer %285#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer88"} : <i1>
    %trueResult_30, %falseResult_31 = cond_br %294, %293 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %295 = source {handshake.bb = 4 : ui32, handshake.name = "source15"} : <>
    %296 = constant %295 {handshake.bb = 4 : ui32, handshake.name = "constant32", value = 8 : i32} : <>, <i32>
    %297 = addi %falseResult_29, %296 {handshake.bb = 4 : ui32, handshake.name = "addi10"} : <i32>
    %298:2 = fork [2] %falseResult_21 {handshake.bb = 4 : ui32, handshake.name = "fork37"} : <i32>
    %299 = buffer %298#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer97"} : <i32>
    %300 = mux %310#1 [%24#0, %299] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %301 = buffer %297, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer98"} : <i32>
    %302 = mux %310#2 [%24#1, %301] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %303 = buffer %298#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer96"} : <i32>
    %304 = mux %310#3 [%26, %303] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %305 = mux %310#4 [%trueResult_10, %falseResult_23] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %306 = buffer %falseResult_25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer99"} : <i3>
    %307 = mux %310#0 [%trueResult_12, %306] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i3>, <i3>] to <i3>
    %308 = buffer %307, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer100"} : <i3>
    %309:2 = fork [2] %308 {handshake.bb = 5 : ui32, handshake.name = "fork38"} : <i3>
    %result_32, %index_33 = control_merge [%trueResult_14, %falseResult_31]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %310:5 = fork [5] %index_33 {handshake.bb = 5 : ui32, handshake.name = "fork39"} : <i1>
    %311:3 = fork [3] %result_32 {handshake.bb = 5 : ui32, handshake.name = "fork40"} : <>
    %312 = constant %311#0 {handshake.bb = 5 : ui32, handshake.name = "constant40", value = 0 : i3} : <>, <i3>
    %313 = cmpi ne, %309#1, %312 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i3>
    %314:7 = fork [7] %313 {handshake.bb = 5 : ui32, handshake.name = "fork41"} : <i1>
    %trueResult_34, %falseResult_35 = cond_br %314#1, %302 {handshake.bb = 5 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink11"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %314#2, %304 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %falseResult_37 {handshake.name = "sink12"} : <i32>
    %315 = constant %311#1 {handshake.bb = 5 : ui32, handshake.name = "constant41", value = false} : <>, <i1>
    %trueResult_38, %falseResult_39 = cond_br %314#6, %315 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i1>
    sink %falseResult_39 {handshake.name = "sink13"} : <i1>
    %316 = buffer %trueResult_38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer102"} : <i1>
    %317 = extui %316 {handshake.bb = 5 : ui32, handshake.name = "extui14"} : <i1> to <i32>
    %trueResult_40, %falseResult_41 = cond_br %314#3, %305 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink14"} : <i32>
    %318 = buffer %314#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer101"} : <i1>
    %trueResult_42, %falseResult_43 = cond_br %318, %309#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i3>
    sink %falseResult_43 {handshake.name = "sink15"} : <i3>
    %trueResult_44, %falseResult_45 = cond_br %314#4, %311#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <>
    %trueResult_46, %falseResult_47 = cond_br %314#5, %300 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %trueResult_46 {handshake.name = "sink16"} : <i32>
    %319 = mux %341#1 [%trueResult_34, %trueResult_50] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %320 = buffer %319, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer103"} : <i32>
    %321:2 = fork [2] %320 {handshake.bb = 6 : ui32, handshake.name = "fork42"} : <i32>
    %322 = mux %341#2 [%trueResult_36, %trueResult_52] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %323 = buffer %322, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer106"} : <i32>
    %324 = buffer %323, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer107"} : <i32>
    %325:3 = fork [3] %324 {handshake.bb = 6 : ui32, handshake.name = "fork43"} : <i32>
    %326 = buffer %341#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer116"} : <i1>
    %327 = buffer %trueResult_54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer121"} : <i32>
    %328 = mux %326 [%317, %327] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %329 = buffer %trueResult_56, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer122"} : <i32>
    %330 = mux %341#4 [%trueResult_40, %329] {handshake.bb = 6 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %331 = buffer %330, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer109"} : <i32>
    %332 = buffer %331, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer110"} : <i32>
    %333:2 = fork [2] %332 {handshake.bb = 6 : ui32, handshake.name = "fork44"} : <i32>
    %334 = buffer %trueResult_58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer123"} : <i3>
    %335 = mux %341#0 [%trueResult_42, %334] {handshake.bb = 6 : ui32, handshake.name = "mux15"} : <i1>, [<i3>, <i3>] to <i3>
    %336 = buffer %335, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer111"} : <i3>
    %337:2 = fork [2] %336 {handshake.bb = 6 : ui32, handshake.name = "fork45"} : <i3>
    %338 = buffer %337#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer113"} : <i3>
    %339 = extui %338 {handshake.bb = 6 : ui32, handshake.name = "extui15"} : <i3> to <i32>
    %result_48, %index_49 = control_merge [%trueResult_44, %trueResult_60]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %340 = buffer %index_49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer115"} : <i1>
    %341:5 = fork [5] %340 {handshake.bb = 6 : ui32, handshake.name = "fork46"} : <i1>
    %342 = source {handshake.bb = 6 : ui32, handshake.name = "source16"} : <>
    %343 = constant %342 {handshake.bb = 6 : ui32, handshake.name = "constant34", value = 1 : i32} : <>, <i32>
    %344:2 = fork [2] %343 {handshake.bb = 6 : ui32, handshake.name = "fork47"} : <i32>
    %345 = source {handshake.bb = 6 : ui32, handshake.name = "source17"} : <>
    %346 = constant %345 {handshake.bb = 6 : ui32, handshake.name = "constant35", value = 31 : i32} : <>, <i32>
    %347 = source {handshake.bb = 6 : ui32, handshake.name = "source18"} : <>
    %348 = constant %347 {handshake.bb = 6 : ui32, handshake.name = "constant36", value = 27 : i32} : <>, <i32>
    %349 = source {handshake.bb = 6 : ui32, handshake.name = "source19"} : <>
    %350 = shrui %325#2, %348 {handshake.bb = 6 : ui32, handshake.name = "shrui17"} : <i32>
    %351:3 = fork [3] %350 {handshake.bb = 6 : ui32, handshake.name = "fork48"} : <i32>
    %352 = trunci %351#0 {handshake.bb = 6 : ui32, handshake.name = "trunci9"} : <i32> to <i3>
    %353 = constant %349 {handshake.bb = 6 : ui32, handshake.name = "constant42", value = -1 : i3} : <>, <i3>
    %354 = andi %352, %353 {handshake.bb = 6 : ui32, handshake.name = "andi9"} : <i3>
    %355 = extui %354 {handshake.bb = 6 : ui32, handshake.name = "extui16"} : <i3> to <i32>
    %356 = shli %325#1, %355 {handshake.bb = 6 : ui32, handshake.name = "shli9"} : <i32>
    %357 = shrui %333#1, %351#2 {handshake.bb = 6 : ui32, handshake.name = "shrui18"} : <i32>
    %358 = xori %356, %357 {handshake.bb = 6 : ui32, handshake.name = "xori32"} : <i32>
    %359 = xori %351#1, %346 {handshake.bb = 6 : ui32, handshake.name = "xori33"} : <i32>
    %360 = shrsi %325#0, %359 {handshake.bb = 6 : ui32, handshake.name = "shrsi8"} : <i32>
    %361 = xori %358, %360 {handshake.bb = 6 : ui32, handshake.name = "xori34"} : <i32>
    %362 = buffer %321#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer105"} : <i32>
    %363 = xori %361, %362 {handshake.bb = 6 : ui32, handshake.name = "xori35"} : <i32>
    %364 = buffer %321#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer104"} : <i32>
    %365 = addi %364, %344#1 {handshake.bb = 6 : ui32, handshake.name = "addi11"} : <i32>
    %366 = buffer %328, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer108"} : <i32>
    %367 = addi %366, %344#0 {handshake.bb = 6 : ui32, handshake.name = "addi12"} : <i32>
    %368:2 = fork [2] %367 {handshake.bb = 6 : ui32, handshake.name = "fork49"} : <i32>
    %369 = cmpi ne, %368#1, %339 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %370:6 = fork [6] %369 {handshake.bb = 6 : ui32, handshake.name = "fork50"} : <i1>
    %371 = buffer %365, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer118"} : <i32>
    %372 = buffer %370#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer120"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %372, %371 {handshake.bb = 6 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink17"} : <i32>
    %373 = buffer %363, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer117"} : <i32>
    %374 = buffer %370#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer119"} : <i1>
    %trueResult_52, %falseResult_53 = cond_br %374, %373 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_54, %falseResult_55 = cond_br %370#3, %368#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_55 {handshake.name = "sink18"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %370#2, %333#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %falseResult_57 {handshake.name = "sink19"} : <i32>
    %375 = buffer %337#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer112"} : <i3>
    %trueResult_58, %falseResult_59 = cond_br %370#0, %375 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i3>
    sink %falseResult_59 {handshake.name = "sink20"} : <i3>
    %376 = buffer %result_48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer114"} : <>
    %trueResult_60, %falseResult_61 = cond_br %370#1, %376 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %377 = mux %index_63 [%7, %falseResult_47, %falseResult_53] {handshake.bb = 7 : ui32, handshake.name = "mux16"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_62, %index_63 = control_merge [%falseResult_3, %falseResult_45, %falseResult_61]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    sink %result_62 {handshake.name = "sink21"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %377, %0#1 : <i32>, <>
  }
}

