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
    %7 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer196"} : <i31>
    %8 = extui %7 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i31> to <i32>
    %9 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer199"} : <i32>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer200"} : <i32>
    %11:3 = fork [3] %10 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %12 = trunci %11#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i3>
    %13 = constant %18#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = -1 : i3} : <>, <i3>
    %14 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer201"} : <>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer202"} : <>
    %16:3 = fork [3] %15 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %18:2 = fork [2] %17 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %19 = constant %18#1 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = 7 : i32} : <>, <i32>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %21 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = -1 : i32} : <>, <i32>
    %22 = addi %11#2, %21 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %23 = andi %12, %13 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i3>
    %24 = cmpi ult, %22, %19 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %25 = buffer %24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer203"} : <i1>
    %26 = buffer %25, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer204"} : <i1>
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
    %33 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer197"} : <i32>
    %34 = buffer %33, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer198"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %27#5, %34 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %27#0, %23 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i3>
    %trueResult_14, %falseResult_15 = cond_br %27#4, %16#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %trueResult_16, %falseResult_17 = cond_br %27#3, %11#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %trueResult_16 {handshake.name = "sink6"} : <i32>
    %35:2 = fork [2] %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i3>
    %36 = buffer %35#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer207"} : <i3>
    %37 = extui %36 {handshake.bb = 2 : ui32, handshake.name = "extui3"} : <i3> to <i32>
    %38:3 = fork [3] %falseResult_15 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %39 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %40 = constant %39 {handshake.bb = 2 : ui32, handshake.name = "constant19", value = 3 : i32} : <>, <i32>
    %41:2 = fork [2] %40 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %42 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %43 = constant %42 {handshake.bb = 2 : ui32, handshake.name = "constant20", value = -8 : i32} : <>, <i32>
    %44 = buffer %37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer208"} : <i32>
    %45 = subi %falseResult_17, %44 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %46 = buffer %45, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer209"} : <i32>
    %47:2 = fork [2] %46 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %48 = buffer %47#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer210"} : <i32>
    %49 = addi %48, %43 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %50 = shrui %49, %41#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %51 = shli %50, %41#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %52 = constant %38#0 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %53 = extui %52 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %54 = constant %38#1 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = -607000171 : i31} : <>, <i31>
    %55 = extui %54 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i31> to <i32>
    %56 = mux %76#1 [%53, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i32>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i32>
    %59:9 = fork [9] %58 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %60 = mux %76#2 [%55, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %62:3 = fork [3] %61 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %63 = mux %76#3 [%falseResult_11, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %64:9 = fork [9] %63 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %65 = buffer %trueResult_24, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer161"} : <i3>
    %66 = mux %76#0 [%35#0, %65] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i3>, <i3>] to <i3>
    %67 = buffer %trueResult_26, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer162"} : <i32>
    %68 = mux %76#4 [%47#0, %67] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %69 = buffer %68, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %70 = buffer %69, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %71:2 = fork [2] %70 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %72 = buffer %trueResult_28, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer163"} : <i32>
    %73 = mux %76#5 [%51, %72] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %74 = buffer %trueResult_30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer164"} : <>
    %75 = buffer %74, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer165"} : <>
    %result, %index = control_merge [%38#2, %75]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %76:6 = fork [6] %index {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %77 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %78 = constant %77 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 8 : i32} : <>, <i32>
    %79 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %80 = constant %79 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = 6 : i32} : <>, <i32>
    %81 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %82 = constant %81 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 5 : i32} : <>, <i32>
    %83 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %84 = constant %83 {handshake.bb = 3 : ui32, handshake.name = "constant25", value = 4 : i32} : <>, <i32>
    %85 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %86 = constant %85 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 2 : i32} : <>, <i32>
    %87 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %88 = constant %87 {handshake.bb = 3 : ui32, handshake.name = "constant27", value = 1 : i32} : <>, <i32>
    %89 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %90 = constant %89 {handshake.bb = 3 : ui32, handshake.name = "constant28", value = 31 : i32} : <>, <i32>
    %91:8 = fork [8] %90 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %92 = source {handshake.bb = 3 : ui32, handshake.name = "source12"} : <>
    %93 = constant %92 {handshake.bb = 3 : ui32, handshake.name = "constant29", value = 27 : i32} : <>, <i32>
    %94:8 = fork [8] %93 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %95 = source {handshake.bb = 3 : ui32, handshake.name = "source13"} : <>
    %96 = constant %95 {handshake.bb = 3 : ui32, handshake.name = "constant30", value = 3 : i32} : <>, <i32>
    %97 = source {handshake.bb = 3 : ui32, handshake.name = "source14"} : <>
    %98:9 = fork [9] %97 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <>
    %99 = constant %98#8 {handshake.bb = 3 : ui32, handshake.name = "constant31", value = 7 : i32} : <>, <i32>
    %100 = shrui %62#2, %94#7 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %101:3 = fork [3] %100 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %102 = trunci %101#0 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i3>
    %103 = constant %98#0 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = -1 : i3} : <>, <i3>
    %104 = buffer %102, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer52"} : <i3>
    %105 = andi %104, %103 {handshake.bb = 3 : ui32, handshake.name = "andi1"} : <i3>
    %106 = buffer %105, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer53"} : <i3>
    %107 = buffer %106, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer54"} : <i3>
    %108 = extui %107 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i3> to <i32>
    %109 = buffer %62#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %110 = shli %109, %108 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %111 = buffer %64#8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %112 = buffer %111, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %113 = buffer %101#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer50"} : <i32>
    %114 = buffer %113, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer51"} : <i32>
    %115 = shrui %112, %114 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %116 = xori %110, %115 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %117 = buffer %101#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer49"} : <i32>
    %118 = xori %117, %91#7 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %119 = buffer %62#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %120 = buffer %118, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer57"} : <i32>
    %121 = shrsi %119, %120 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %122 = buffer %116, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer55"} : <i32>
    %123 = buffer %122, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer56"} : <i32>
    %124 = buffer %121, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer58"} : <i32>
    %125 = buffer %124, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer59"} : <i32>
    %126 = xori %123, %125 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %127 = buffer %59#8, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i32>
    %128 = xori %126, %127 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %129:3 = fork [3] %128 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %130 = buffer %59#7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i32>
    %131 = addi %130, %88 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %132 = buffer %94#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i32>
    %133 = shrui %129#2, %132 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %134 = buffer %133, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer64"} : <i32>
    %135:3 = fork [3] %134 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %136 = buffer %135#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer65"} : <i32>
    %137 = trunci %136 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i3>
    %138 = buffer %98#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <>
    %139 = constant %138 {handshake.bb = 3 : ui32, handshake.name = "constant9", value = -1 : i3} : <>, <i3>
    %140 = andi %137, %139 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i3>
    %141 = buffer %140, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer68"} : <i3>
    %142 = buffer %141, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer69"} : <i3>
    %143 = extui %142 {handshake.bb = 3 : ui32, handshake.name = "extui7"} : <i3> to <i32>
    %144 = buffer %129#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer62"} : <i32>
    %145 = buffer %144, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer63"} : <i32>
    %146 = shli %145, %143 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %147 = buffer %64#7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %148 = buffer %147, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %149 = buffer %135#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer67"} : <i32>
    %150 = shrui %148, %149 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i32>
    %151 = xori %146, %150 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %152 = buffer %91#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i32>
    %153 = buffer %135#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer66"} : <i32>
    %154 = xori %153, %152 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %155 = buffer %129#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer60"} : <i32>
    %156 = buffer %155, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer61"} : <i32>
    %157 = buffer %154, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer71"} : <i32>
    %158 = shrsi %156, %157 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %159 = buffer %151, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer70"} : <i32>
    %160 = buffer %158, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer72"} : <i32>
    %161 = buffer %160, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer73"} : <i32>
    %162 = xori %159, %161 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %163 = buffer %162, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer74"} : <i32>
    %164 = xori %163, %131 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %165 = buffer %164, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer75"} : <i32>
    %166 = buffer %165, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer76"} : <i32>
    %167:3 = fork [3] %166 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %168 = buffer %59#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i32>
    %169 = addi %168, %86 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %170 = buffer %94#5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i32>
    %171 = shrui %167#2, %170 {handshake.bb = 3 : ui32, handshake.name = "shrui5"} : <i32>
    %172 = buffer %171, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer79"} : <i32>
    %173:3 = fork [3] %172 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %174 = trunci %173#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i3>
    %175 = buffer %98#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <>
    %176 = constant %175 {handshake.bb = 3 : ui32, handshake.name = "constant10", value = -1 : i3} : <>, <i3>
    %177 = andi %174, %176 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i3>
    %178 = extui %177 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i3> to <i32>
    %179 = buffer %167#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer78"} : <i32>
    %180 = buffer %178, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer80"} : <i32>
    %181 = shli %179, %180 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %182 = buffer %64#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %183 = buffer %182, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %184 = shrui %183, %173#2 {handshake.bb = 3 : ui32, handshake.name = "shrui6"} : <i32>
    %185 = buffer %181, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer81"} : <i32>
    %186 = buffer %184, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer82"} : <i32>
    %187 = xori %185, %186 {handshake.bb = 3 : ui32, handshake.name = "xori8"} : <i32>
    %188 = buffer %91#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i32>
    %189 = xori %173#1, %188 {handshake.bb = 3 : ui32, handshake.name = "xori9"} : <i32>
    %190 = buffer %167#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer77"} : <i32>
    %191 = buffer %189, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer84"} : <i32>
    %192 = shrsi %190, %191 {handshake.bb = 3 : ui32, handshake.name = "shrsi2"} : <i32>
    %193 = buffer %187, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer83"} : <i32>
    %194 = buffer %192, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer85"} : <i32>
    %195 = xori %193, %194 {handshake.bb = 3 : ui32, handshake.name = "xori10"} : <i32>
    %196 = buffer %195, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer86"} : <i32>
    %197 = xori %196, %169 {handshake.bb = 3 : ui32, handshake.name = "xori11"} : <i32>
    %198 = buffer %197, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer87"} : <i32>
    %199 = buffer %198, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer88"} : <i32>
    %200:3 = fork [3] %199 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %201 = addi %59#5, %96 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %202 = buffer %94#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i32>
    %203 = shrui %200#2, %202 {handshake.bb = 3 : ui32, handshake.name = "shrui7"} : <i32>
    %204:3 = fork [3] %203 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i32>
    %205 = trunci %204#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i3>
    %206 = buffer %98#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <>
    %207 = constant %206 {handshake.bb = 3 : ui32, handshake.name = "constant11", value = -1 : i3} : <>, <i3>
    %208 = andi %205, %207 {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i3>
    %209 = extui %208 {handshake.bb = 3 : ui32, handshake.name = "extui9"} : <i3> to <i32>
    %210 = shli %200#1, %209 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %211 = buffer %64#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %212 = shrui %211, %204#2 {handshake.bb = 3 : ui32, handshake.name = "shrui8"} : <i32>
    %213 = buffer %210, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer91"} : <i32>
    %214 = buffer %213, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer92"} : <i32>
    %215 = buffer %212, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer93"} : <i32>
    %216 = buffer %215, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer94"} : <i32>
    %217 = xori %214, %216 {handshake.bb = 3 : ui32, handshake.name = "xori12"} : <i32>
    %218 = buffer %91#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i32>
    %219 = xori %204#1, %218 {handshake.bb = 3 : ui32, handshake.name = "xori13"} : <i32>
    %220 = buffer %200#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer89"} : <i32>
    %221 = buffer %219, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer95"} : <i32>
    %222 = buffer %221, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer96"} : <i32>
    %223 = shrsi %220, %222 {handshake.bb = 3 : ui32, handshake.name = "shrsi3"} : <i32>
    %224 = buffer %223, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer97"} : <i32>
    %225 = xori %217, %224 {handshake.bb = 3 : ui32, handshake.name = "xori14"} : <i32>
    %226 = buffer %201, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer90"} : <i32>
    %227 = buffer %225, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer98"} : <i32>
    %228 = xori %227, %226 {handshake.bb = 3 : ui32, handshake.name = "xori15"} : <i32>
    %229 = buffer %228, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer99"} : <i32>
    %230:3 = fork [3] %229 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %231 = addi %59#4, %84 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %232 = buffer %94#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i32>
    %233 = shrui %230#2, %232 {handshake.bb = 3 : ui32, handshake.name = "shrui9"} : <i32>
    %234 = buffer %233, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer103"} : <i32>
    %235:3 = fork [3] %234 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i32>
    %236 = trunci %235#0 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i32> to <i3>
    %237 = buffer %98#4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer45"} : <>
    %238 = constant %237 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = -1 : i3} : <>, <i3>
    %239 = andi %236, %238 {handshake.bb = 3 : ui32, handshake.name = "andi5"} : <i3>
    %240 = buffer %239, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer105"} : <i3>
    %241 = buffer %240, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer106"} : <i3>
    %242 = extui %241 {handshake.bb = 3 : ui32, handshake.name = "extui10"} : <i3> to <i32>
    %243 = buffer %230#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer101"} : <i32>
    %244 = shli %243, %242 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i32>
    %245 = buffer %64#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %246 = buffer %245, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %247 = buffer %235#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer104"} : <i32>
    %248 = shrui %246, %247 {handshake.bb = 3 : ui32, handshake.name = "shrui10"} : <i32>
    %249 = xori %244, %248 {handshake.bb = 3 : ui32, handshake.name = "xori16"} : <i32>
    %250 = buffer %91#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i32>
    %251 = xori %235#1, %250 {handshake.bb = 3 : ui32, handshake.name = "xori17"} : <i32>
    %252 = buffer %230#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer100"} : <i32>
    %253 = buffer %251, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer109"} : <i32>
    %254 = shrsi %252, %253 {handshake.bb = 3 : ui32, handshake.name = "shrsi4"} : <i32>
    %255 = buffer %249, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer107"} : <i32>
    %256 = buffer %255, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer108"} : <i32>
    %257 = buffer %254, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer110"} : <i32>
    %258 = buffer %257, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer111"} : <i32>
    %259 = xori %256, %258 {handshake.bb = 3 : ui32, handshake.name = "xori18"} : <i32>
    %260 = buffer %231, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer102"} : <i32>
    %261 = xori %259, %260 {handshake.bb = 3 : ui32, handshake.name = "xori19"} : <i32>
    %262:3 = fork [3] %261 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i32>
    %263 = addi %59#3, %82 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %264 = buffer %94#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i32>
    %265 = buffer %262#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer115"} : <i32>
    %266 = buffer %265, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer116"} : <i32>
    %267 = shrui %266, %264 {handshake.bb = 3 : ui32, handshake.name = "shrui11"} : <i32>
    %268:3 = fork [3] %267 {handshake.bb = 3 : ui32, handshake.name = "fork30"} : <i32>
    %269 = trunci %268#0 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i32> to <i3>
    %270 = buffer %98#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer46"} : <>
    %271 = constant %270 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = -1 : i3} : <>, <i3>
    %272 = andi %269, %271 {handshake.bb = 3 : ui32, handshake.name = "andi6"} : <i3>
    %273 = buffer %272, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer120"} : <i3>
    %274 = extui %273 {handshake.bb = 3 : ui32, handshake.name = "extui11"} : <i3> to <i32>
    %275 = buffer %262#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer114"} : <i32>
    %276 = shli %275, %274 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i32>
    %277 = buffer %64#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %278 = buffer %277, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %279 = buffer %268#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer119"} : <i32>
    %280 = shrui %278, %279 {handshake.bb = 3 : ui32, handshake.name = "shrui12"} : <i32>
    %281 = buffer %276, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer121"} : <i32>
    %282 = xori %281, %280 {handshake.bb = 3 : ui32, handshake.name = "xori20"} : <i32>
    %283 = buffer %91#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i32>
    %284 = xori %268#1, %283 {handshake.bb = 3 : ui32, handshake.name = "xori21"} : <i32>
    %285 = buffer %262#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer112"} : <i32>
    %286 = buffer %285, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer113"} : <i32>
    %287 = buffer %284, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer123"} : <i32>
    %288 = buffer %287, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer124"} : <i32>
    %289 = shrsi %286, %288 {handshake.bb = 3 : ui32, handshake.name = "shrsi5"} : <i32>
    %290 = buffer %282, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer122"} : <i32>
    %291 = buffer %289, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer125"} : <i32>
    %292 = xori %290, %291 {handshake.bb = 3 : ui32, handshake.name = "xori22"} : <i32>
    %293 = buffer %263, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer117"} : <i32>
    %294 = buffer %293, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer118"} : <i32>
    %295 = buffer %292, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer126"} : <i32>
    %296 = buffer %295, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer127"} : <i32>
    %297 = xori %296, %294 {handshake.bb = 3 : ui32, handshake.name = "xori23"} : <i32>
    %298:3 = fork [3] %297 {handshake.bb = 3 : ui32, handshake.name = "fork31"} : <i32>
    %299 = addi %59#2, %80 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %300 = buffer %94#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i32>
    %301 = shrui %298#2, %300 {handshake.bb = 3 : ui32, handshake.name = "shrui13"} : <i32>
    %302:3 = fork [3] %301 {handshake.bb = 3 : ui32, handshake.name = "fork32"} : <i32>
    %303 = trunci %302#0 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i32> to <i3>
    %304 = buffer %98#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer47"} : <>
    %305 = constant %304 {handshake.bb = 3 : ui32, handshake.name = "constant38", value = -1 : i3} : <>, <i3>
    %306 = andi %303, %305 {handshake.bb = 3 : ui32, handshake.name = "andi7"} : <i3>
    %307 = extui %306 {handshake.bb = 3 : ui32, handshake.name = "extui12"} : <i3> to <i32>
    %308 = buffer %298#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer129"} : <i32>
    %309 = buffer %307, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer131"} : <i32>
    %310 = buffer %309, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer132"} : <i32>
    %311 = shli %308, %310 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i32>
    %312 = buffer %64#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %313 = shrui %312, %302#2 {handshake.bb = 3 : ui32, handshake.name = "shrui14"} : <i32>
    %314 = buffer %311, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer133"} : <i32>
    %315 = buffer %313, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer134"} : <i32>
    %316 = buffer %315, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer135"} : <i32>
    %317 = xori %314, %316 {handshake.bb = 3 : ui32, handshake.name = "xori24"} : <i32>
    %318 = buffer %91#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i32>
    %319 = xori %302#1, %318 {handshake.bb = 3 : ui32, handshake.name = "xori25"} : <i32>
    %320 = buffer %298#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer128"} : <i32>
    %321 = buffer %319, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer137"} : <i32>
    %322 = buffer %321, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer138"} : <i32>
    %323 = shrsi %320, %322 {handshake.bb = 3 : ui32, handshake.name = "shrsi6"} : <i32>
    %324 = buffer %317, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer136"} : <i32>
    %325 = buffer %323, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer139"} : <i32>
    %326 = buffer %325, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer140"} : <i32>
    %327 = xori %324, %326 {handshake.bb = 3 : ui32, handshake.name = "xori26"} : <i32>
    %328 = buffer %299, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer130"} : <i32>
    %329 = xori %327, %328 {handshake.bb = 3 : ui32, handshake.name = "xori27"} : <i32>
    %330 = buffer %329, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer141"} : <i32>
    %331:3 = fork [3] %330 {handshake.bb = 3 : ui32, handshake.name = "fork33"} : <i32>
    %332 = addi %59#1, %99 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %333 = buffer %94#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i32>
    %334 = shrui %331#2, %333 {handshake.bb = 3 : ui32, handshake.name = "shrui15"} : <i32>
    %335 = buffer %334, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer145"} : <i32>
    %336:3 = fork [3] %335 {handshake.bb = 3 : ui32, handshake.name = "fork34"} : <i32>
    %337 = trunci %336#0 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i32> to <i3>
    %338 = buffer %98#7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer48"} : <>
    %339 = constant %338 {handshake.bb = 3 : ui32, handshake.name = "constant39", value = -1 : i3} : <>, <i3>
    %340 = andi %337, %339 {handshake.bb = 3 : ui32, handshake.name = "andi8"} : <i3>
    %341 = extui %340 {handshake.bb = 3 : ui32, handshake.name = "extui13"} : <i3> to <i32>
    %342 = buffer %331#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer143"} : <i32>
    %343 = shli %342, %341 {handshake.bb = 3 : ui32, handshake.name = "shli8"} : <i32>
    %344 = buffer %64#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %345 = shrui %344, %336#2 {handshake.bb = 3 : ui32, handshake.name = "shrui16"} : <i32>
    %346 = buffer %343, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer146"} : <i32>
    %347 = buffer %346, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer147"} : <i32>
    %348 = buffer %345, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer148"} : <i32>
    %349 = buffer %348, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer149"} : <i32>
    %350 = xori %347, %349 {handshake.bb = 3 : ui32, handshake.name = "xori28"} : <i32>
    %351 = buffer %91#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %352 = xori %336#1, %351 {handshake.bb = 3 : ui32, handshake.name = "xori29"} : <i32>
    %353 = buffer %331#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer142"} : <i32>
    %354 = buffer %352, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer150"} : <i32>
    %355 = buffer %354, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer151"} : <i32>
    %356 = shrsi %353, %355 {handshake.bb = 3 : ui32, handshake.name = "shrsi7"} : <i32>
    %357 = buffer %356, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer152"} : <i32>
    %358 = xori %350, %357 {handshake.bb = 3 : ui32, handshake.name = "xori30"} : <i32>
    %359 = buffer %332, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer144"} : <i32>
    %360 = buffer %358, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer153"} : <i32>
    %361 = xori %360, %359 {handshake.bb = 3 : ui32, handshake.name = "xori31"} : <i32>
    %362 = addi %59#0, %78 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %363:2 = fork [2] %362 {handshake.bb = 3 : ui32, handshake.name = "fork35"} : <i32>
    %364 = buffer %363#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer156"} : <i32>
    %365 = cmpi ne, %364, %71#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %366 = buffer %365, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer157"} : <i1>
    %367:7 = fork [7] %366 {handshake.bb = 3 : ui32, handshake.name = "fork36"} : <i1>
    %368 = buffer %363#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer155"} : <i32>
    %369 = buffer %367#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer160"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %369, %368 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %370 = buffer %361, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer154"} : <i32>
    %371 = buffer %367#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer159"} : <i1>
    %trueResult_20, %falseResult_21 = cond_br %371, %370 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %372 = buffer %64#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %373 = buffer %372, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %374 = buffer %367#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer158"} : <i1>
    %trueResult_22, %falseResult_23 = cond_br %374, %373 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %375 = buffer %66, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i3>
    %trueResult_24, %falseResult_25 = cond_br %367#0, %375 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i3>
    %trueResult_26, %falseResult_27 = cond_br %367#3, %71#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_27 {handshake.name = "sink9"} : <i32>
    %376 = buffer %73, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %367#2, %376 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %377 = buffer %result, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <>
    %trueResult_30, %falseResult_31 = cond_br %367#1, %377 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %378 = source {handshake.bb = 4 : ui32, handshake.name = "source15"} : <>
    %379 = constant %378 {handshake.bb = 4 : ui32, handshake.name = "constant32", value = 8 : i32} : <>, <i32>
    %380 = addi %falseResult_29, %379 {handshake.bb = 4 : ui32, handshake.name = "addi10"} : <i32>
    %381:2 = fork [2] %falseResult_21 {handshake.bb = 4 : ui32, handshake.name = "fork37"} : <i32>
    %382 = mux %394#1 [%30#0, %381#1] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %383 = buffer %380, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer211"} : <i32>
    %384 = buffer %383, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer212"} : <i32>
    %385 = mux %394#2 [%30#1, %384] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %386 = mux %394#3 [%32, %381#0] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %387 = mux %394#4 [%trueResult_10, %falseResult_23] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %388 = buffer %trueResult_12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer205"} : <i3>
    %389 = buffer %388, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer206"} : <i3>
    %390 = mux %394#0 [%389, %falseResult_25] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i3>, <i3>] to <i3>
    %391 = buffer %390, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer214"} : <i3>
    %392:2 = fork [2] %391 {handshake.bb = 5 : ui32, handshake.name = "fork38"} : <i3>
    %result_32, %index_33 = control_merge [%trueResult_14, %falseResult_31]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %393 = buffer %index_33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer216"} : <i1>
    %394:5 = fork [5] %393 {handshake.bb = 5 : ui32, handshake.name = "fork39"} : <i1>
    %395 = buffer %result_32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer215"} : <>
    %396:3 = fork [3] %395 {handshake.bb = 5 : ui32, handshake.name = "fork40"} : <>
    %397 = constant %396#0 {handshake.bb = 5 : ui32, handshake.name = "constant40", value = 0 : i3} : <>, <i3>
    %398 = cmpi ne, %392#1, %397 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i3>
    %399 = buffer %398, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer217"} : <i1>
    %400 = buffer %399, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer218"} : <i1>
    %401:7 = fork [7] %400 {handshake.bb = 5 : ui32, handshake.name = "fork41"} : <i1>
    %trueResult_34, %falseResult_35 = cond_br %401#1, %385 {handshake.bb = 5 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink11"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %401#2, %386 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %falseResult_37 {handshake.name = "sink12"} : <i32>
    %402 = constant %396#1 {handshake.bb = 5 : ui32, handshake.name = "constant41", value = false} : <>, <i1>
    %trueResult_38, %falseResult_39 = cond_br %401#6, %402 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i1>
    sink %falseResult_39 {handshake.name = "sink13"} : <i1>
    %403 = extui %trueResult_38 {handshake.bb = 5 : ui32, handshake.name = "extui14"} : <i1> to <i32>
    %trueResult_40, %falseResult_41 = cond_br %401#3, %387 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink14"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %401#0, %392#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i3>
    sink %falseResult_43 {handshake.name = "sink15"} : <i3>
    %trueResult_44, %falseResult_45 = cond_br %401#4, %396#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <>
    %404 = buffer %382, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer213"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %401#5, %404 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %trueResult_46 {handshake.name = "sink16"} : <i32>
    %405 = buffer %trueResult_50, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer188"} : <i32>
    %406 = mux %427#1 [%trueResult_34, %405] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %407 = buffer %406, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer166"} : <i32>
    %408:2 = fork [2] %407 {handshake.bb = 6 : ui32, handshake.name = "fork42"} : <i32>
    %409 = buffer %trueResult_52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer189"} : <i32>
    %410 = buffer %409, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer190"} : <i32>
    %411 = mux %427#2 [%trueResult_36, %410] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %412:3 = fork [3] %411 {handshake.bb = 6 : ui32, handshake.name = "fork43"} : <i32>
    %413 = buffer %trueResult_54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer191"} : <i32>
    %414 = buffer %413, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer192"} : <i32>
    %415 = mux %427#3 [%403, %414] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %416 = buffer %trueResult_56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer193"} : <i32>
    %417 = buffer %416, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer194"} : <i32>
    %418 = mux %427#4 [%trueResult_40, %417] {handshake.bb = 6 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %419:2 = fork [2] %418 {handshake.bb = 6 : ui32, handshake.name = "fork44"} : <i32>
    %420 = buffer %trueResult_58, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer195"} : <i3>
    %421 = mux %427#0 [%trueResult_42, %420] {handshake.bb = 6 : ui32, handshake.name = "mux15"} : <i1>, [<i3>, <i3>] to <i3>
    %422 = buffer %421, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer170"} : <i3>
    %423:2 = fork [2] %422 {handshake.bb = 6 : ui32, handshake.name = "fork45"} : <i3>
    %424 = extui %423#1 {handshake.bb = 6 : ui32, handshake.name = "extui15"} : <i3> to <i32>
    %result_48, %index_49 = control_merge [%trueResult_44, %trueResult_60]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %425 = buffer %index_49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer173"} : <i1>
    %426 = buffer %425, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer174"} : <i1>
    %427:5 = fork [5] %426 {handshake.bb = 6 : ui32, handshake.name = "fork46"} : <i1>
    %428 = source {handshake.bb = 6 : ui32, handshake.name = "source16"} : <>
    %429 = constant %428 {handshake.bb = 6 : ui32, handshake.name = "constant34", value = 1 : i32} : <>, <i32>
    %430:2 = fork [2] %429 {handshake.bb = 6 : ui32, handshake.name = "fork47"} : <i32>
    %431 = source {handshake.bb = 6 : ui32, handshake.name = "source17"} : <>
    %432 = constant %431 {handshake.bb = 6 : ui32, handshake.name = "constant35", value = 31 : i32} : <>, <i32>
    %433 = source {handshake.bb = 6 : ui32, handshake.name = "source18"} : <>
    %434 = constant %433 {handshake.bb = 6 : ui32, handshake.name = "constant36", value = 27 : i32} : <>, <i32>
    %435 = source {handshake.bb = 6 : ui32, handshake.name = "source19"} : <>
    %436 = shrui %412#2, %434 {handshake.bb = 6 : ui32, handshake.name = "shrui17"} : <i32>
    %437:3 = fork [3] %436 {handshake.bb = 6 : ui32, handshake.name = "fork48"} : <i32>
    %438 = trunci %437#0 {handshake.bb = 6 : ui32, handshake.name = "trunci9"} : <i32> to <i3>
    %439 = constant %435 {handshake.bb = 6 : ui32, handshake.name = "constant42", value = -1 : i3} : <>, <i3>
    %440 = andi %438, %439 {handshake.bb = 6 : ui32, handshake.name = "andi9"} : <i3>
    %441 = extui %440 {handshake.bb = 6 : ui32, handshake.name = "extui16"} : <i3> to <i32>
    %442 = buffer %412#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer168"} : <i32>
    %443 = buffer %441, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer176"} : <i32>
    %444 = buffer %443, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer177"} : <i32>
    %445 = shli %442, %444 {handshake.bb = 6 : ui32, handshake.name = "shli9"} : <i32>
    %446 = shrui %419#1, %437#2 {handshake.bb = 6 : ui32, handshake.name = "shrui18"} : <i32>
    %447 = buffer %446, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer178"} : <i32>
    %448 = buffer %447, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer179"} : <i32>
    %449 = xori %445, %448 {handshake.bb = 6 : ui32, handshake.name = "xori32"} : <i32>
    %450 = xori %437#1, %432 {handshake.bb = 6 : ui32, handshake.name = "xori33"} : <i32>
    %451 = buffer %412#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer167"} : <i32>
    %452 = buffer %450, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer182"} : <i32>
    %453 = buffer %452, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer183"} : <i32>
    %454 = shrsi %451, %453 {handshake.bb = 6 : ui32, handshake.name = "shrsi8"} : <i32>
    %455 = buffer %449, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer180"} : <i32>
    %456 = buffer %455, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer181"} : <i32>
    %457 = buffer %454, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer184"} : <i32>
    %458 = buffer %457, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer185"} : <i32>
    %459 = xori %456, %458 {handshake.bb = 6 : ui32, handshake.name = "xori34"} : <i32>
    %460 = xori %459, %408#1 {handshake.bb = 6 : ui32, handshake.name = "xori35"} : <i32>
    %461 = buffer %430#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer175"} : <i32>
    %462 = addi %408#0, %461 {handshake.bb = 6 : ui32, handshake.name = "addi11"} : <i32>
    %463 = addi %415, %430#0 {handshake.bb = 6 : ui32, handshake.name = "addi12"} : <i32>
    %464 = buffer %463, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer186"} : <i32>
    %465 = buffer %464, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer187"} : <i32>
    %466:2 = fork [2] %465 {handshake.bb = 6 : ui32, handshake.name = "fork49"} : <i32>
    %467 = cmpi ne, %466#1, %424 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %468:6 = fork [6] %467 {handshake.bb = 6 : ui32, handshake.name = "fork50"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %468#5, %462 {handshake.bb = 6 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink17"} : <i32>
    %trueResult_52, %falseResult_53 = cond_br %468#4, %460 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_54, %falseResult_55 = cond_br %468#3, %466#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_55 {handshake.name = "sink18"} : <i32>
    %469 = buffer %419#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer169"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %468#2, %469 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %falseResult_57 {handshake.name = "sink19"} : <i32>
    %trueResult_58, %falseResult_59 = cond_br %468#0, %423#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i3>
    sink %falseResult_59 {handshake.name = "sink20"} : <i3>
    %470 = buffer %result_48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer171"} : <>
    %471 = buffer %470, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer172"} : <>
    %trueResult_60, %falseResult_61 = cond_br %468#1, %471 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %472 = buffer %falseResult_47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer219"} : <i32>
    %473 = buffer %index_63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer220"} : <i2>
    %474 = mux %473 [%8, %472, %falseResult_53] {handshake.bb = 7 : ui32, handshake.name = "mux16"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_62, %index_63 = control_merge [%falseResult_3, %falseResult_45, %falseResult_61]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    sink %result_62 {handshake.name = "sink21"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %474, %0#1 : <i32>, <>
  }
}

