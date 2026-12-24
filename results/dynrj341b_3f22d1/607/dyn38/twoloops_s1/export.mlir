module {
  handshake.func @twoloops(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [10 : ui32], "1" = [3 : ui32], "2" = [12 : ui32], "3" = [6 : ui32]}>, resNames = ["out0", "end"]} {
    %0:2 = fork [2] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:3 = fork [3] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %5#2, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink0"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %5#0, %0#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %6:3 = fork [3] %trueResult_0 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %7 = trunci %6#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i2>
    %8 = constant %11#0 {handshake.bb = 1 : ui32, handshake.name = "constant1", value = -1 : i2} : <>, <i2>
    %9:2 = fork [2] %trueResult_2 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %10 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %11:2 = fork [2] %10 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %12 = constant %11#1 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 3 : i32} : <>, <i32>
    %13 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %14 = constant %13 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = -1 : i32} : <>, <i32>
    %15 = addi %6#2, %14 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %16 = andi %7, %8 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %17 = cmpi ult, %15, %12 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %18:5 = fork [5] %17 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %19 = constant %9#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %18#1, %19 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i1>
    sink %falseResult_5 {handshake.name = "sink2"} : <i1>
    %20 = extui %trueResult_4 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %21:2 = fork [2] %20 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %18#4, %trueResult {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %18#0, %16 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <i2>
    %trueResult_10, %falseResult_11 = cond_br %18#3, %9#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %trueResult_12, %falseResult_13 = cond_br %18#2, %6#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %22:2 = fork [2] %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i2>
    %23 = extui %22#1 {handshake.bb = 2 : ui32, handshake.name = "extui1"} : <i2> to <i32>
    %24:2 = fork [2] %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %25 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %26 = constant %25 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 2 : i32} : <>, <i32>
    %27:2 = fork [2] %26 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %28 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %29 = constant %28 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = -4 : i32} : <>, <i32>
    %30 = subi %falseResult_13, %23 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %31:2 = fork [2] %30 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %32 = addi %31#1, %29 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %33 = shrui %32, %27#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %34 = shli %33, %27#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %35 = constant %24#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %36 = extui %35 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %37 = mux %47#1 [%falseResult_7, %trueResult_14] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %38:2 = fork [2] %37 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %39 = mux %47#2 [%36, %trueResult_16] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %40:5 = fork [5] %39 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %41 = mux %47#0 [%22#0, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i2>, <i2>] to <i2>
    %42 = mux %47#3 [%31#0, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %45:2 = fork [2] %44 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %46 = mux %47#4 [%34, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%24#1, %trueResult_24]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %47:5 = fork [5] %index {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i1>
    %48 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %49 = constant %48 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 4 : i32} : <>, <i32>
    %50 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %51 = constant %50 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %52 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %53 = constant %52 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 7 : i32} : <>, <i32>
    %54:4 = fork [4] %53 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %55 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %56 = constant %55 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 2 : i32} : <>, <i32>
    %57 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %58 = constant %57 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 3 : i32} : <>, <i32>
    %59 = shli %38#1, %54#3 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %60 = xori %38#0, %59 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %61 = addi %60, %40#4 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %62:2 = fork [2] %61 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %63 = addi %40#3, %51 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %64 = shli %62#1, %54#2 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %65 = xori %62#0, %64 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %66 = addi %65, %63 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %67:2 = fork [2] %66 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %68 = addi %40#2, %56 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %69 = shli %67#1, %54#1 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %70 = xori %67#0, %69 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %71 = addi %70, %68 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %72:2 = fork [2] %71 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %73 = addi %40#1, %58 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %74 = shli %72#1, %54#0 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %75 = xori %72#0, %74 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %76 = addi %75, %73 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %77 = addi %40#0, %49 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %78 = buffer %77, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %79 = buffer %78, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %80:2 = fork [2] %79 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %81 = cmpi ne, %80#1, %45#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %82:6 = fork [6] %81 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i1>
    %83 = buffer %76, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %84 = buffer %83, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %82#5, %84 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %trueResult_16, %falseResult_17 = cond_br %82#4, %80#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_17 {handshake.name = "sink5"} : <i32>
    %85 = buffer %41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i2>
    %86 = buffer %85, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i2>
    %trueResult_18, %falseResult_19 = cond_br %82#0, %86 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i2>
    %trueResult_20, %falseResult_21 = cond_br %82#3, %45#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink6"} : <i32>
    %87 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %88 = buffer %87, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %82#2, %88 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %89 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <>
    %90 = buffer %89, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <>
    %trueResult_24, %falseResult_25 = cond_br %82#1, %90 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <>
    %91 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %92 = constant %91 {handshake.bb = 4 : ui32, handshake.name = "constant21", value = 4 : i32} : <>, <i32>
    %93 = addi %falseResult_23, %92 {handshake.bb = 4 : ui32, handshake.name = "addi10"} : <i32>
    %94:2 = fork [2] %falseResult_15 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i32>
    %95 = mux %100#1 [%21#0, %94#1] {handshake.bb = 5 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %96 = mux %100#2 [%trueResult_6, %94#0] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %97 = mux %100#3 [%21#1, %93] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %98 = mux %100#0 [%trueResult_8, %falseResult_19] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i2>, <i2>] to <i2>
    %99:2 = fork [2] %98 {handshake.bb = 5 : ui32, handshake.name = "fork23"} : <i2>
    %result_26, %index_27 = control_merge [%trueResult_10, %falseResult_25]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %100:4 = fork [4] %index_27 {handshake.bb = 5 : ui32, handshake.name = "fork24"} : <i1>
    %101:3 = fork [3] %result_26 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <>
    %102 = constant %101#0 {handshake.bb = 5 : ui32, handshake.name = "constant4", value = 0 : i2} : <>, <i2>
    %103 = cmpi ne, %99#1, %102 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i2>
    %104:6 = fork [6] %103 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %104#1, %96 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink8"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %104#2, %97 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_31 {handshake.name = "sink9"} : <i32>
    %105 = constant %101#1 {handshake.bb = 5 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %trueResult_32, %falseResult_33 = cond_br %104#5, %105 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i1>
    sink %falseResult_33 {handshake.name = "sink10"} : <i1>
    %106 = extui %trueResult_32 {handshake.bb = 5 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %trueResult_34, %falseResult_35 = cond_br %104#0, %99#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i2>
    sink %falseResult_35 {handshake.name = "sink11"} : <i2>
    %trueResult_36, %falseResult_37 = cond_br %104#3, %101#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <>
    %trueResult_38, %falseResult_39 = cond_br %104#4, %95 {handshake.bb = 5 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink12"} : <i32>
    %107 = mux %117#1 [%trueResult_28, %trueResult_42] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %108:2 = fork [2] %107 {handshake.bb = 6 : ui32, handshake.name = "fork27"} : <i32>
    %109 = mux %117#2 [%trueResult_30, %trueResult_44] {handshake.bb = 6 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %110:2 = fork [2] %109 {handshake.bb = 6 : ui32, handshake.name = "fork28"} : <i32>
    %111 = mux %117#3 [%106, %trueResult_46] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %112 = mux %117#0 [%trueResult_34, %trueResult_48] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i2>, <i2>] to <i2>
    %113 = buffer %112, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer30"} : <i2>
    %114 = buffer %113, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer31"} : <i2>
    %115:2 = fork [2] %114 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <i2>
    %116 = extui %115#1 {handshake.bb = 6 : ui32, handshake.name = "extui4"} : <i2> to <i32>
    %result_40, %index_41 = control_merge [%trueResult_36, %trueResult_50]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %117:4 = fork [4] %index_41 {handshake.bb = 6 : ui32, handshake.name = "fork30"} : <i1>
    %118 = source {handshake.bb = 6 : ui32, handshake.name = "source11"} : <>
    %119 = constant %118 {handshake.bb = 6 : ui32, handshake.name = "constant23", value = 1 : i32} : <>, <i32>
    %120:2 = fork [2] %119 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i32>
    %121 = source {handshake.bb = 6 : ui32, handshake.name = "source12"} : <>
    %122 = constant %121 {handshake.bb = 6 : ui32, handshake.name = "constant24", value = 7 : i32} : <>, <i32>
    %123 = shli %108#1, %122 {handshake.bb = 6 : ui32, handshake.name = "shli5"} : <i32>
    %124 = xori %108#0, %123 {handshake.bb = 6 : ui32, handshake.name = "xori4"} : <i32>
    %125 = addi %124, %110#1 {handshake.bb = 6 : ui32, handshake.name = "addi11"} : <i32>
    %126 = addi %110#0, %120#1 {handshake.bb = 6 : ui32, handshake.name = "addi12"} : <i32>
    %127 = addi %111, %120#0 {handshake.bb = 6 : ui32, handshake.name = "addi13"} : <i32>
    %128 = buffer %127, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer38"} : <i32>
    %129 = buffer %128, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer39"} : <i32>
    %130:2 = fork [2] %129 {handshake.bb = 6 : ui32, handshake.name = "fork32"} : <i32>
    %131 = cmpi ne, %130#1, %116 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %132:5 = fork [5] %131 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i1>
    %133 = buffer %125, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer34"} : <i32>
    %134 = buffer %133, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer35"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %132#4, %134 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %135 = buffer %126, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer36"} : <i32>
    %136 = buffer %135, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer37"} : <i32>
    %trueResult_44, %falseResult_45 = cond_br %132#3, %136 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_45 {handshake.name = "sink13"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %132#2, %130#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %falseResult_47 {handshake.name = "sink14"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %132#0, %115#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i2>
    sink %falseResult_49 {handshake.name = "sink15"} : <i2>
    %137 = buffer %result_40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer32"} : <>
    %138 = buffer %137, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer33"} : <>
    %trueResult_50, %falseResult_51 = cond_br %132#1, %138 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %139 = mux %index_53 [%falseResult, %falseResult_39, %falseResult_43] {handshake.bb = 7 : ui32, handshake.name = "mux13"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %140:2 = fork [2] %139 {handshake.bb = 7 : ui32, handshake.name = "fork34"} : <i32>
    %141 = trunci %140#0 {handshake.bb = 7 : ui32, handshake.name = "trunci1"} : <i32> to <i8>
    %142 = constant %143 {handshake.bb = 7 : ui32, handshake.name = "constant6", value = -1 : i8} : <>, <i8>
    %result_52, %index_53 = control_merge [%falseResult_3, %falseResult_37, %falseResult_51]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    %143 = source {handshake.bb = 7 : ui32, handshake.name = "source13"} : <>
    %144 = source {handshake.bb = 7 : ui32, handshake.name = "source14"} : <>
    %145 = andi %141, %142 {handshake.bb = 7 : ui32, handshake.name = "andi1"} : <i8>
    %146:2 = fork [2] %145 {handshake.bb = 7 : ui32, handshake.name = "fork35"} : <i8>
    %147 = constant %144 {handshake.bb = 7 : ui32, handshake.name = "constant7", value = 0 : i8} : <>, <i8>
    %148 = cmpi ugt, %146#1, %147 {handshake.bb = 7 : ui32, handshake.name = "cmpi5"} : <i8>
    %149:3 = fork [3] %148 {handshake.bb = 7 : ui32, handshake.name = "fork36"} : <i1>
    %trueResult_54, %falseResult_55 = cond_br %149#1, %140#1 {handshake.bb = 7 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    %trueResult_56, %falseResult_57 = cond_br %149#0, %146#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br36"} : <i1>, <i8>
    sink %falseResult_57 {handshake.name = "sink16"} : <i8>
    %trueResult_58, %falseResult_59 = cond_br %149#2, %result_52 {handshake.bb = 7 : ui32, handshake.name = "cond_br37"} : <i1>, <>
    %150:3 = fork [3] %trueResult_56 {handshake.bb = 8 : ui32, handshake.name = "fork37"} : <i8>
    %151 = extui %150#2 {handshake.bb = 8 : ui32, handshake.name = "extui5"} : <i8> to <i10>
    %152 = constant %158 {handshake.bb = 8 : ui32, handshake.name = "constant8", value = -1 : i10} : <>, <i10>
    %153 = trunci %150#0 {handshake.bb = 8 : ui32, handshake.name = "trunci2"} : <i8> to <i2>
    %154 = constant %157#1 {handshake.bb = 8 : ui32, handshake.name = "constant9", value = -1 : i2} : <>, <i2>
    %155:2 = fork [2] %trueResult_58 {handshake.bb = 8 : ui32, handshake.name = "fork38"} : <>
    %156 = source {handshake.bb = 8 : ui32, handshake.name = "source15"} : <>
    %157:2 = fork [2] %156 {handshake.bb = 8 : ui32, handshake.name = "fork39"} : <>
    %158 = source {handshake.bb = 8 : ui32, handshake.name = "source16"} : <>
    %159 = addi %151, %152 {handshake.bb = 8 : ui32, handshake.name = "addi14"} : <i10>
    %160 = andi %153, %154 {handshake.bb = 8 : ui32, handshake.name = "andi2"} : <i2>
    %161 = constant %157#0 {handshake.bb = 8 : ui32, handshake.name = "constant38", value = 3 : i10} : <>, <i10>
    %162 = cmpi ult, %159, %161 {handshake.bb = 8 : ui32, handshake.name = "cmpi6"} : <i10>
    %163:5 = fork [5] %162 {handshake.bb = 8 : ui32, handshake.name = "fork40"} : <i1>
    %164 = constant %155#0 {handshake.bb = 8 : ui32, handshake.name = "constant39", value = false} : <>, <i1>
    %trueResult_60, %falseResult_61 = cond_br %163#3, %164 {handshake.bb = 8 : ui32, handshake.name = "cond_br38"} : <i1>, <i1>
    sink %falseResult_61 {handshake.name = "sink18"} : <i1>
    %165 = extui %trueResult_60 {handshake.bb = 8 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %trueResult_62, %falseResult_63 = cond_br %163#1, %trueResult_54 {handshake.bb = 8 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %trueResult_64, %falseResult_65 = cond_br %163#4, %160 {handshake.bb = 8 : ui32, handshake.name = "cond_br40"} : <i1>, <i2>
    %trueResult_66, %falseResult_67 = cond_br %163#2, %155#1 {handshake.bb = 8 : ui32, handshake.name = "cond_br41"} : <i1>, <>
    %trueResult_68, %falseResult_69 = cond_br %163#0, %150#1 {handshake.bb = 8 : ui32, handshake.name = "cond_br42"} : <i1>, <i8>
    sink %trueResult_68 {handshake.name = "sink19"} : <i8>
    %166 = extui %falseResult_69 {handshake.bb = 9 : ui32, handshake.name = "extui7"} : <i8> to <i9>
    %167:2 = fork [2] %falseResult_65 {handshake.bb = 9 : ui32, handshake.name = "fork41"} : <i2>
    %168 = extui %167#0 {handshake.bb = 9 : ui32, handshake.name = "extui8"} : <i2> to <i9>
    %169:2 = fork [2] %falseResult_67 {handshake.bb = 9 : ui32, handshake.name = "fork42"} : <>
    %170 = subi %166, %168 {handshake.bb = 9 : ui32, handshake.name = "subi1"} : <i9>
    %171 = constant %169#0 {handshake.bb = 9 : ui32, handshake.name = "constant40", value = false} : <>, <i1>
    %172 = extui %171 {handshake.bb = 9 : ui32, handshake.name = "extui9"} : <i1> to <i32>
    %173 = mux %182#2 [%172, %trueResult_72] {handshake.bb = 10 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %174 = mux %182#3 [%falseResult_63, %trueResult_74] {handshake.bb = 10 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %175:2 = fork [2] %174 {handshake.bb = 10 : ui32, handshake.name = "fork43"} : <i32>
    %176 = mux %182#1 [%167#1, %trueResult_76] {handshake.bb = 10 : ui32, handshake.name = "mux16"} : <i1>, [<i2>, <i2>] to <i2>
    %177 = mux %182#0 [%170, %trueResult_78] {handshake.bb = 10 : ui32, handshake.name = "mux17"} : <i1>, [<i9>, <i9>] to <i9>
    %178 = buffer %177, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer2"} : <i9>
    %179 = buffer %178, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer3"} : <i9>
    %180:2 = fork [2] %179 {handshake.bb = 10 : ui32, handshake.name = "fork44"} : <i9>
    %181 = extsi %180#1 {handshake.bb = 10 : ui32, handshake.name = "extsi0"} : <i9> to <i32>
    %result_70, %index_71 = control_merge [%169#1, %trueResult_80]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %182:4 = fork [4] %index_71 {handshake.bb = 10 : ui32, handshake.name = "fork45"} : <i1>
    %183 = source {handshake.bb = 10 : ui32, handshake.name = "source17"} : <>
    %184 = constant %183 {handshake.bb = 10 : ui32, handshake.name = "constant31", value = 40503 : i32} : <>, <i32>
    %185:4 = fork [4] %184 {handshake.bb = 10 : ui32, handshake.name = "fork46"} : <i32>
    %186 = source {handshake.bb = 10 : ui32, handshake.name = "source18"} : <>
    %187 = constant %186 {handshake.bb = 10 : ui32, handshake.name = "constant32", value = 4 : i32} : <>, <i32>
    %188 = source {handshake.bb = 10 : ui32, handshake.name = "source19"} : <>
    %189 = constant %188 {handshake.bb = 10 : ui32, handshake.name = "constant33", value = 3 : i32} : <>, <i32>
    %190:4 = fork [4] %189 {handshake.bb = 10 : ui32, handshake.name = "fork47"} : <i32>
    %191 = shrui %175#1, %190#3 {handshake.bb = 10 : ui32, handshake.name = "shrui1"} : <i32>
    %192 = xori %175#0, %191 {handshake.bb = 10 : ui32, handshake.name = "xori5"} : <i32>
    %193 = addi %192, %185#3 {handshake.bb = 10 : ui32, handshake.name = "addi15"} : <i32>
    %194:2 = fork [2] %193 {handshake.bb = 10 : ui32, handshake.name = "fork48"} : <i32>
    %195 = shrui %194#1, %190#2 {handshake.bb = 10 : ui32, handshake.name = "shrui2"} : <i32>
    %196 = xori %194#0, %195 {handshake.bb = 10 : ui32, handshake.name = "xori6"} : <i32>
    %197 = addi %196, %185#2 {handshake.bb = 10 : ui32, handshake.name = "addi16"} : <i32>
    %198:2 = fork [2] %197 {handshake.bb = 10 : ui32, handshake.name = "fork49"} : <i32>
    %199 = shrui %198#1, %190#1 {handshake.bb = 10 : ui32, handshake.name = "shrui3"} : <i32>
    %200 = xori %198#0, %199 {handshake.bb = 10 : ui32, handshake.name = "xori7"} : <i32>
    %201 = addi %200, %185#1 {handshake.bb = 10 : ui32, handshake.name = "addi17"} : <i32>
    %202:2 = fork [2] %201 {handshake.bb = 10 : ui32, handshake.name = "fork50"} : <i32>
    %203 = shrui %202#1, %190#0 {handshake.bb = 10 : ui32, handshake.name = "shrui4"} : <i32>
    %204 = xori %202#0, %203 {handshake.bb = 10 : ui32, handshake.name = "xori8"} : <i32>
    %205 = addi %204, %185#0 {handshake.bb = 10 : ui32, handshake.name = "addi18"} : <i32>
    %206 = addi %173, %187 {handshake.bb = 10 : ui32, handshake.name = "addi19"} : <i32>
    %207 = buffer %206, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer8"} : <i32>
    %208 = buffer %207, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer9"} : <i32>
    %209:2 = fork [2] %208 {handshake.bb = 10 : ui32, handshake.name = "fork51"} : <i32>
    %210 = cmpi ne, %209#1, %181 {handshake.bb = 10 : ui32, handshake.name = "cmpi7"} : <i32>
    %211:5 = fork [5] %210 {handshake.bb = 10 : ui32, handshake.name = "fork52"} : <i1>
    %trueResult_72, %falseResult_73 = cond_br %211#4, %209#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    sink %falseResult_73 {handshake.name = "sink21"} : <i32>
    %212 = buffer %205, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer6"} : <i32>
    %213 = buffer %212, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer7"} : <i32>
    %trueResult_74, %falseResult_75 = cond_br %211#3, %213 {handshake.bb = 10 : ui32, handshake.name = "cond_br44"} : <i1>, <i32>
    %214:2 = fork [2] %falseResult_75 {handshake.bb = 10 : ui32, handshake.name = "fork53"} : <i32>
    %215 = buffer %176, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer0"} : <i2>
    %216 = buffer %215, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer1"} : <i2>
    %trueResult_76, %falseResult_77 = cond_br %211#1, %216 {handshake.bb = 10 : ui32, handshake.name = "cond_br45"} : <i1>, <i2>
    %trueResult_78, %falseResult_79 = cond_br %211#0, %180#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br46"} : <i1>, <i9>
    sink %falseResult_79 {handshake.name = "sink22"} : <i9>
    %217 = buffer %result_70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer4"} : <>
    %218 = buffer %217, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer5"} : <>
    %trueResult_80, %falseResult_81 = cond_br %211#2, %218 {handshake.bb = 10 : ui32, handshake.name = "cond_br47"} : <i1>, <>
    %219 = mux %223#1 [%165, %214#1] {handshake.bb = 11 : ui32, handshake.name = "mux18"} : <i1>, [<i32>, <i32>] to <i32>
    %220 = mux %223#2 [%trueResult_62, %214#0] {handshake.bb = 11 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %221 = mux %223#0 [%trueResult_64, %falseResult_77] {handshake.bb = 11 : ui32, handshake.name = "mux20"} : <i1>, [<i2>, <i2>] to <i2>
    %222:2 = fork [2] %221 {handshake.bb = 11 : ui32, handshake.name = "fork54"} : <i2>
    %result_82, %index_83 = control_merge [%trueResult_66, %falseResult_81]  {handshake.bb = 11 : ui32, handshake.name = "control_merge10"} : [<>, <>] to <>, <i1>
    %223:3 = fork [3] %index_83 {handshake.bb = 11 : ui32, handshake.name = "fork55"} : <i1>
    %224:3 = fork [3] %result_82 {handshake.bb = 11 : ui32, handshake.name = "fork56"} : <>
    %225 = constant %224#0 {handshake.bb = 11 : ui32, handshake.name = "constant41", value = 0 : i2} : <>, <i2>
    %226 = cmpi ne, %222#1, %225 {handshake.bb = 11 : ui32, handshake.name = "cmpi8"} : <i2>
    %227:5 = fork [5] %226 {handshake.bb = 11 : ui32, handshake.name = "fork57"} : <i1>
    %trueResult_84, %falseResult_85 = cond_br %227#1, %220 {handshake.bb = 11 : ui32, handshake.name = "cond_br48"} : <i1>, <i32>
    sink %falseResult_85 {handshake.name = "sink23"} : <i32>
    %228 = constant %224#1 {handshake.bb = 11 : ui32, handshake.name = "constant42", value = false} : <>, <i1>
    %trueResult_86, %falseResult_87 = cond_br %227#4, %228 {handshake.bb = 11 : ui32, handshake.name = "cond_br49"} : <i1>, <i1>
    sink %falseResult_87 {handshake.name = "sink24"} : <i1>
    %229 = extui %trueResult_86 {handshake.bb = 11 : ui32, handshake.name = "extui10"} : <i1> to <i32>
    %trueResult_88, %falseResult_89 = cond_br %227#0, %222#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br50"} : <i1>, <i2>
    sink %falseResult_89 {handshake.name = "sink25"} : <i2>
    %trueResult_90, %falseResult_91 = cond_br %227#2, %224#2 {handshake.bb = 11 : ui32, handshake.name = "cond_br51"} : <i1>, <>
    %trueResult_92, %falseResult_93 = cond_br %227#3, %219 {handshake.bb = 11 : ui32, handshake.name = "cond_br52"} : <i1>, <i32>
    sink %trueResult_92 {handshake.name = "sink26"} : <i32>
    %230 = buffer %trueResult_96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer22"} : <i32>
    %231 = buffer %230, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer23"} : <i32>
    %232 = mux %244#1 [%trueResult_84, %231] {handshake.bb = 12 : ui32, handshake.name = "mux21"} : <i1>, [<i32>, <i32>] to <i32>
    %233:2 = fork [2] %232 {handshake.bb = 12 : ui32, handshake.name = "fork58"} : <i32>
    %234 = buffer %trueResult_98, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer24"} : <i32>
    %235 = buffer %234, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer25"} : <i32>
    %236 = mux %244#2 [%229, %235] {handshake.bb = 12 : ui32, handshake.name = "mux22"} : <i1>, [<i32>, <i32>] to <i32>
    %237 = buffer %trueResult_100, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer26"} : <i2>
    %238 = buffer %237, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer27"} : <i2>
    %239 = mux %244#0 [%trueResult_88, %238] {handshake.bb = 12 : ui32, handshake.name = "mux23"} : <i1>, [<i2>, <i2>] to <i2>
    %240:2 = fork [2] %239 {handshake.bb = 12 : ui32, handshake.name = "fork59"} : <i2>
    %241 = extui %240#1 {handshake.bb = 12 : ui32, handshake.name = "extui11"} : <i2> to <i32>
    %242 = buffer %trueResult_102, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer28"} : <>
    %243 = buffer %242, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer29"} : <>
    %result_94, %index_95 = control_merge [%trueResult_90, %243]  {handshake.bb = 12 : ui32, handshake.name = "control_merge11"} : [<>, <>] to <>, <i1>
    %244:3 = fork [3] %index_95 {handshake.bb = 12 : ui32, handshake.name = "fork60"} : <i1>
    %245 = source {handshake.bb = 12 : ui32, handshake.name = "source20"} : <>
    %246 = constant %245 {handshake.bb = 12 : ui32, handshake.name = "constant35", value = 40503 : i32} : <>, <i32>
    %247 = source {handshake.bb = 12 : ui32, handshake.name = "source21"} : <>
    %248 = constant %247 {handshake.bb = 12 : ui32, handshake.name = "constant36", value = 1 : i32} : <>, <i32>
    %249 = source {handshake.bb = 12 : ui32, handshake.name = "source22"} : <>
    %250 = constant %249 {handshake.bb = 12 : ui32, handshake.name = "constant37", value = 3 : i32} : <>, <i32>
    %251 = shrui %233#1, %250 {handshake.bb = 12 : ui32, handshake.name = "shrui5"} : <i32>
    %252 = xori %233#0, %251 {handshake.bb = 12 : ui32, handshake.name = "xori9"} : <i32>
    %253 = addi %252, %246 {handshake.bb = 12 : ui32, handshake.name = "addi20"} : <i32>
    %254 = addi %236, %248 {handshake.bb = 12 : ui32, handshake.name = "addi21"} : <i32>
    %255:2 = fork [2] %254 {handshake.bb = 12 : ui32, handshake.name = "fork61"} : <i32>
    %256 = cmpi ne, %255#1, %241 {handshake.bb = 12 : ui32, handshake.name = "cmpi9"} : <i32>
    %257:4 = fork [4] %256 {handshake.bb = 12 : ui32, handshake.name = "fork62"} : <i1>
    %trueResult_96, %falseResult_97 = cond_br %257#3, %253 {handshake.bb = 12 : ui32, handshake.name = "cond_br53"} : <i1>, <i32>
    %trueResult_98, %falseResult_99 = cond_br %257#2, %255#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br54"} : <i1>, <i32>
    sink %falseResult_99 {handshake.name = "sink27"} : <i32>
    %trueResult_100, %falseResult_101 = cond_br %257#0, %240#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br55"} : <i1>, <i2>
    sink %falseResult_101 {handshake.name = "sink28"} : <i2>
    %trueResult_102, %falseResult_103 = cond_br %257#1, %result_94 {handshake.bb = 12 : ui32, handshake.name = "cond_br56"} : <i1>, <>
    %258 = mux %index_105 [%falseResult_55, %falseResult_93, %falseResult_97] {handshake.bb = 13 : ui32, handshake.name = "mux24"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_104, %index_105 = control_merge [%falseResult_59, %falseResult_91, %falseResult_103]  {handshake.bb = 13 : ui32, handshake.name = "control_merge12"} : [<>, <>, <>] to <>, <i2>
    sink %result_104 {handshake.name = "sink29"} : <>
    end {handshake.bb = 13 : ui32, handshake.name = "end0"} %258, %0#0 : <i32>, <>
  }
}

