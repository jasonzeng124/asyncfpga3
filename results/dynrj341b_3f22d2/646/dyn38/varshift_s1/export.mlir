module {
  handshake.func @varshift(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:4 = fork [4] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %5#3, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br4"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink1"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %5#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = -607000171 : i31} : <>, <i31>
    %trueResult_4, %falseResult_5 = cond_br %5#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <i31>
    sink %trueResult_4 {handshake.name = "sink2"} : <i31>
    %7 = extui %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i31> to <i32>
    %8:3 = fork [3] %trueResult_0 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %9 = trunci %8#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %10 = constant %13#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = true} : <>, <i1>
    %11:3 = fork [3] %trueResult_2 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %12 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %13:2 = fork [2] %12 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %14 = constant %13#1 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 1 : i32} : <>, <i32>
    %15 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %16 = constant %15 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = -1 : i32} : <>, <i32>
    %17 = addi %8#2, %16 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %18 = andi %9, %10 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %19 = cmpi ult, %17, %14 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %20:6 = fork [6] %19 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %21 = constant %11#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %20#1, %21 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %22 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %23:2 = fork [2] %22 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %24 = constant %11#1 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = -607000171 : i31} : <>, <i31>
    %trueResult_8, %falseResult_9 = cond_br %20#2, %24 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i31>
    sink %falseResult_9 {handshake.name = "sink5"} : <i31>
    %25 = extui %trueResult_8 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i31> to <i32>
    %trueResult_10, %falseResult_11 = cond_br %20#5, %trueResult {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %20#0, %18 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i1>
    %trueResult_14, %falseResult_15 = cond_br %20#4, %11#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %trueResult_16, %falseResult_17 = cond_br %20#3, %8#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %trueResult_16 {handshake.name = "sink6"} : <i32>
    %26:2 = fork [2] %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %27 = extui %26#1 {handshake.bb = 2 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %28:3 = fork [3] %falseResult_15 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %29 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %30 = constant %29 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = -2 : i32} : <>, <i32>
    %31 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %32 = constant %31 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 1 : i32} : <>, <i32>
    %33:2 = fork [2] %32 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %34 = subi %falseResult_17, %27 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %35:2 = fork [2] %34 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %36 = addi %35#1, %30 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %37 = shrui %36, %33#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %38 = shli %37, %33#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %39 = constant %28#0 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %40 = extui %39 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %41 = constant %28#1 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = -607000171 : i31} : <>, <i31>
    %42 = extui %41 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i31> to <i32>
    %43 = mux %55#1 [%40, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %44:3 = fork [3] %43 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %45 = mux %55#2 [%42, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %46:3 = fork [3] %45 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %47 = mux %55#3 [%falseResult_11, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %48:3 = fork [3] %47 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %49 = mux %55#0 [%26#0, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i1>, <i1>] to <i1>
    %50 = mux %55#4 [%35#0, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i32>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %53:2 = fork [2] %52 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %54 = mux %55#5 [%38, %trueResult_28] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%28#2, %trueResult_30]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %55:6 = fork [6] %index {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %56 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %57 = constant %56 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 2 : i32} : <>, <i32>
    %58 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %59 = constant %58 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 31 : i32} : <>, <i32>
    %60:2 = fork [2] %59 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %61 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %62:2 = fork [2] %61 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <>
    %63 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %64 = constant %63 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 27 : i32} : <>, <i32>
    %65:2 = fork [2] %64 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %66 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %67 = constant %66 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 1 : i32} : <>, <i32>
    %68 = shrui %46#2, %65#1 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %69:3 = fork [3] %68 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %70 = trunci %69#0 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i3>
    %71 = constant %62#0 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = -1 : i3} : <>, <i3>
    %72 = andi %70, %71 {handshake.bb = 3 : ui32, handshake.name = "andi1"} : <i3>
    %73 = extui %72 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i3> to <i32>
    %74 = shli %46#1, %73 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %75 = shrui %48#2, %69#2 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %76 = xori %74, %75 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %77 = xori %69#1, %60#1 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %78 = shrsi %46#0, %77 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %79 = xori %76, %78 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %80 = xori %79, %44#2 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %81:3 = fork [3] %80 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %82 = addi %44#1, %67 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %83 = shrui %81#2, %65#0 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %84:3 = fork [3] %83 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %85 = trunci %84#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i3>
    %86 = constant %62#1 {handshake.bb = 3 : ui32, handshake.name = "constant27", value = -1 : i3} : <>, <i3>
    %87 = andi %85, %86 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i3>
    %88 = extui %87 {handshake.bb = 3 : ui32, handshake.name = "extui7"} : <i3> to <i32>
    %89 = shli %81#1, %88 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %90 = shrui %48#1, %84#2 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i32>
    %91 = xori %89, %90 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %92 = xori %84#1, %60#0 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %93 = shrsi %81#0, %92 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %94 = xori %91, %93 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %95 = xori %94, %82 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %96 = addi %44#0, %57 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %97 = buffer %96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %98 = buffer %97, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %99:2 = fork [2] %98 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %100 = cmpi ne, %99#1, %53#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %101:7 = fork [7] %100 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %101#6, %99#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %102 = buffer %95, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %103 = buffer %102, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %101#5, %103 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %104 = buffer %48#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i32>
    %105 = buffer %104, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %101#4, %105 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %106 = buffer %49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i1>
    %107 = buffer %106, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i1>
    %trueResult_24, %falseResult_25 = cond_br %101#0, %107 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i1>
    %trueResult_26, %falseResult_27 = cond_br %101#3, %53#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %falseResult_27 {handshake.name = "sink9"} : <i32>
    %108 = buffer %54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %109 = buffer %108, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %101#2, %109 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    %110 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <>
    %111 = buffer %110, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <>
    %trueResult_30, %falseResult_31 = cond_br %101#1, %111 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <>
    %112 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %113 = constant %112 {handshake.bb = 4 : ui32, handshake.name = "constant22", value = 2 : i32} : <>, <i32>
    %114 = addi %falseResult_29, %113 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i32>
    %115:2 = fork [2] %falseResult_21 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %116 = mux %121#1 [%23#0, %115#1] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %117 = mux %121#2 [%23#1, %114] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %118 = mux %121#3 [%25, %115#0] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %119 = mux %121#4 [%trueResult_10, %falseResult_23] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %120 = mux %121#0 [%trueResult_12, %falseResult_25] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i1>, <i1>] to <i1>
    %result_32, %index_33 = control_merge [%trueResult_14, %falseResult_31]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %121:5 = fork [5] %index_33 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i1>
    %122 = source {handshake.bb = 5 : ui32, handshake.name = "source11"} : <>
    %123 = constant %122 {handshake.bb = 5 : ui32, handshake.name = "constant28", value = false} : <>, <i1>
    %124 = cmpi ne, %120, %123 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i1>
    %125:5 = fork [5] %124 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i1>
    %trueResult_34, %falseResult_35 = cond_br %125#0, %119 {handshake.bb = 5 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink11"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %125#1, %117 {handshake.bb = 5 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %falseResult_37 {handshake.name = "sink12"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %125#2, %118 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink13"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %125#3, %result_32 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <>
    %trueResult_42, %falseResult_43 = cond_br %125#4, %116 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %trueResult_42 {handshake.name = "sink14"} : <i32>
    %126 = buffer %trueResult_38, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer14"} : <i32>
    %127:3 = fork [3] %126 {handshake.bb = 6 : ui32, handshake.name = "fork28"} : <i32>
    %128 = source {handshake.bb = 6 : ui32, handshake.name = "source12"} : <>
    %129 = constant %128 {handshake.bb = 6 : ui32, handshake.name = "constant24", value = 31 : i32} : <>, <i32>
    %130 = source {handshake.bb = 6 : ui32, handshake.name = "source13"} : <>
    %131 = source {handshake.bb = 6 : ui32, handshake.name = "source14"} : <>
    %132 = constant %131 {handshake.bb = 6 : ui32, handshake.name = "constant26", value = 27 : i32} : <>, <i32>
    %133 = shrui %127#2, %132 {handshake.bb = 6 : ui32, handshake.name = "shrui5"} : <i32>
    %134:3 = fork [3] %133 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <i32>
    %135 = trunci %134#0 {handshake.bb = 6 : ui32, handshake.name = "trunci3"} : <i32> to <i3>
    %136 = constant %130 {handshake.bb = 6 : ui32, handshake.name = "constant29", value = -1 : i3} : <>, <i3>
    %137 = andi %135, %136 {handshake.bb = 6 : ui32, handshake.name = "andi3"} : <i3>
    %138 = extui %137 {handshake.bb = 6 : ui32, handshake.name = "extui8"} : <i3> to <i32>
    %139 = shli %127#1, %138 {handshake.bb = 6 : ui32, handshake.name = "shli3"} : <i32>
    %140 = shrui %trueResult_34, %134#2 {handshake.bb = 6 : ui32, handshake.name = "shrui6"} : <i32>
    %141 = xori %139, %140 {handshake.bb = 6 : ui32, handshake.name = "xori8"} : <i32>
    %142 = xori %134#1, %129 {handshake.bb = 6 : ui32, handshake.name = "xori9"} : <i32>
    %143 = shrsi %127#0, %142 {handshake.bb = 6 : ui32, handshake.name = "shrsi2"} : <i32>
    %144 = xori %141, %143 {handshake.bb = 6 : ui32, handshake.name = "xori10"} : <i32>
    %145 = xori %144, %trueResult_36 {handshake.bb = 6 : ui32, handshake.name = "xori11"} : <i32>
    %146 = buffer %145, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer15"} : <i32>
    %147 = mux %index_45 [%7, %falseResult_43, %146] {handshake.bb = 7 : ui32, handshake.name = "mux11"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_44, %index_45 = control_merge [%falseResult_3, %falseResult_41, %trueResult_40]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    sink %result_44 {handshake.name = "sink16"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %147, %0#1 : <i32>, <>
  }
}

