module {
  handshake.func @twoloops(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.000000e+00 : f64, "1" = 1.000000e+00 : f64, "2" = 1.000000e+00 : f64, "3" = 1.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [10 : ui32], "1" = [3 : ui32], "2" = [12 : ui32], "3" = [6 : ui32]}>, resNames = ["out0", "end"]} {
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
    %37 = mux %49#1 [%falseResult_7, %trueResult_14] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i32>
    %39:2 = fork [2] %38 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %40 = mux %49#2 [%36, %trueResult_16] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i32>
    %42:5 = fork [5] %41 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %43 = mux %49#0 [%22#0, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i2>, <i2>] to <i2>
    %44 = mux %49#3 [%31#0, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %46 = buffer %45, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %47:2 = fork [2] %46 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %48 = mux %49#4 [%34, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%24#1, %trueResult_24]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %49:5 = fork [5] %index {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i1>
    %50 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %51 = constant %50 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 4 : i32} : <>, <i32>
    %52 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %53 = constant %52 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %54 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %55 = constant %54 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 7 : i32} : <>, <i32>
    %56:4 = fork [4] %55 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %57 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %58 = constant %57 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 2 : i32} : <>, <i32>
    %59 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %60 = constant %59 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 3 : i32} : <>, <i32>
    %61 = shli %39#1, %56#3 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %62 = xori %39#0, %61 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %63 = addi %62, %42#4 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %64:2 = fork [2] %63 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %65 = addi %42#3, %53 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %66 = shli %64#1, %56#2 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %67 = xori %64#0, %66 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %68 = addi %67, %65 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %69:2 = fork [2] %68 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %70 = addi %42#2, %58 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %71 = shli %69#1, %56#1 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %72 = xori %69#0, %71 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %73 = addi %72, %70 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %74:2 = fork [2] %73 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %75 = addi %42#1, %60 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %76 = shli %74#1, %56#0 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %77 = xori %74#0, %76 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %78 = addi %77, %75 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %79 = buffer %42#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i32>
    %80 = addi %79, %51 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %81:2 = fork [2] %80 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %82 = cmpi ne, %81#1, %47#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %83:6 = fork [6] %82 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i1>
    %84 = buffer %78, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %83#5, %84 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %trueResult_16, %falseResult_17 = cond_br %83#4, %81#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_17 {handshake.name = "sink5"} : <i32>
    %85 = buffer %43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i2>
    %86 = buffer %85, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i2>
    %trueResult_18, %falseResult_19 = cond_br %83#0, %86 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i2>
    %trueResult_20, %falseResult_21 = cond_br %83#3, %47#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink6"} : <i32>
    %87 = buffer %48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %88 = buffer %87, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %83#2, %88 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %89 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <>
    %trueResult_24, %falseResult_25 = cond_br %83#1, %89 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <>
    %90 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %91 = constant %90 {handshake.bb = 4 : ui32, handshake.name = "constant21", value = 4 : i32} : <>, <i32>
    %92 = addi %falseResult_23, %91 {handshake.bb = 4 : ui32, handshake.name = "addi10"} : <i32>
    %93:2 = fork [2] %falseResult_15 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i32>
    %94 = mux %99#1 [%21#0, %93#1] {handshake.bb = 5 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %95 = mux %99#2 [%trueResult_6, %93#0] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %96 = mux %99#3 [%21#1, %92] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %97 = mux %99#0 [%trueResult_8, %falseResult_19] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i2>, <i2>] to <i2>
    %98:2 = fork [2] %97 {handshake.bb = 5 : ui32, handshake.name = "fork23"} : <i2>
    %result_26, %index_27 = control_merge [%trueResult_10, %falseResult_25]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %99:4 = fork [4] %index_27 {handshake.bb = 5 : ui32, handshake.name = "fork24"} : <i1>
    %100:3 = fork [3] %result_26 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <>
    %101 = constant %100#0 {handshake.bb = 5 : ui32, handshake.name = "constant4", value = 0 : i2} : <>, <i2>
    %102 = cmpi ne, %98#1, %101 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i2>
    %103:6 = fork [6] %102 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %103#1, %95 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink8"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %103#2, %96 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_31 {handshake.name = "sink9"} : <i32>
    %104 = constant %100#1 {handshake.bb = 5 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %trueResult_32, %falseResult_33 = cond_br %103#5, %104 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i1>
    sink %falseResult_33 {handshake.name = "sink10"} : <i1>
    %105 = extui %trueResult_32 {handshake.bb = 5 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %trueResult_34, %falseResult_35 = cond_br %103#0, %98#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i2>
    sink %falseResult_35 {handshake.name = "sink11"} : <i2>
    %trueResult_36, %falseResult_37 = cond_br %103#3, %100#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <>
    %trueResult_38, %falseResult_39 = cond_br %103#4, %94 {handshake.bb = 5 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink12"} : <i32>
    %106 = mux %118#1 [%trueResult_28, %trueResult_42] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %107 = buffer %106, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer11"} : <i32>
    %108:2 = fork [2] %107 {handshake.bb = 6 : ui32, handshake.name = "fork27"} : <i32>
    %109 = mux %118#2 [%trueResult_30, %trueResult_44] {handshake.bb = 6 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %110 = buffer %109, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer12"} : <i32>
    %111:2 = fork [2] %110 {handshake.bb = 6 : ui32, handshake.name = "fork28"} : <i32>
    %112 = mux %118#3 [%105, %trueResult_46] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %113 = mux %118#0 [%trueResult_34, %trueResult_48] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i2>, <i2>] to <i2>
    %114 = buffer %113, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer16"} : <i2>
    %115 = buffer %114, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer17"} : <i2>
    %116:2 = fork [2] %115 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <i2>
    %117 = extui %116#1 {handshake.bb = 6 : ui32, handshake.name = "extui4"} : <i2> to <i32>
    %result_40, %index_41 = control_merge [%trueResult_36, %trueResult_50]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %118:4 = fork [4] %index_41 {handshake.bb = 6 : ui32, handshake.name = "fork30"} : <i1>
    %119 = source {handshake.bb = 6 : ui32, handshake.name = "source11"} : <>
    %120 = constant %119 {handshake.bb = 6 : ui32, handshake.name = "constant23", value = 1 : i32} : <>, <i32>
    %121:2 = fork [2] %120 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i32>
    %122 = source {handshake.bb = 6 : ui32, handshake.name = "source12"} : <>
    %123 = constant %122 {handshake.bb = 6 : ui32, handshake.name = "constant24", value = 7 : i32} : <>, <i32>
    %124 = shli %108#1, %123 {handshake.bb = 6 : ui32, handshake.name = "shli5"} : <i32>
    %125 = xori %108#0, %124 {handshake.bb = 6 : ui32, handshake.name = "xori4"} : <i32>
    %126 = addi %125, %111#1 {handshake.bb = 6 : ui32, handshake.name = "addi11"} : <i32>
    %127 = buffer %111#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer13"} : <i32>
    %128 = addi %127, %121#1 {handshake.bb = 6 : ui32, handshake.name = "addi12"} : <i32>
    %129 = buffer %112, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer14"} : <i32>
    %130 = buffer %129, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer15"} : <i32>
    %131 = addi %130, %121#0 {handshake.bb = 6 : ui32, handshake.name = "addi13"} : <i32>
    %132:2 = fork [2] %131 {handshake.bb = 6 : ui32, handshake.name = "fork32"} : <i32>
    %133 = cmpi ne, %132#1, %117 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %134:5 = fork [5] %133 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i1>
    %135 = buffer %126, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer19"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %134#4, %135 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_44, %falseResult_45 = cond_br %134#3, %128 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_45 {handshake.name = "sink13"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %134#2, %132#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %falseResult_47 {handshake.name = "sink14"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %134#0, %116#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i2>
    sink %falseResult_49 {handshake.name = "sink15"} : <i2>
    %136 = buffer %result_40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer18"} : <>
    %trueResult_50, %falseResult_51 = cond_br %134#1, %136 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %137 = mux %index_53 [%falseResult, %falseResult_39, %falseResult_43] {handshake.bb = 7 : ui32, handshake.name = "mux13"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %138:2 = fork [2] %137 {handshake.bb = 7 : ui32, handshake.name = "fork34"} : <i32>
    %139 = trunci %138#0 {handshake.bb = 7 : ui32, handshake.name = "trunci1"} : <i32> to <i8>
    %140 = constant %141 {handshake.bb = 7 : ui32, handshake.name = "constant6", value = -1 : i8} : <>, <i8>
    %result_52, %index_53 = control_merge [%falseResult_3, %falseResult_37, %falseResult_51]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    %141 = source {handshake.bb = 7 : ui32, handshake.name = "source13"} : <>
    %142 = source {handshake.bb = 7 : ui32, handshake.name = "source14"} : <>
    %143 = andi %139, %140 {handshake.bb = 7 : ui32, handshake.name = "andi1"} : <i8>
    %144:2 = fork [2] %143 {handshake.bb = 7 : ui32, handshake.name = "fork35"} : <i8>
    %145 = constant %142 {handshake.bb = 7 : ui32, handshake.name = "constant7", value = 0 : i8} : <>, <i8>
    %146 = cmpi ugt, %144#1, %145 {handshake.bb = 7 : ui32, handshake.name = "cmpi5"} : <i8>
    %147:3 = fork [3] %146 {handshake.bb = 7 : ui32, handshake.name = "fork36"} : <i1>
    %trueResult_54, %falseResult_55 = cond_br %147#1, %138#1 {handshake.bb = 7 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    %trueResult_56, %falseResult_57 = cond_br %147#0, %144#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br36"} : <i1>, <i8>
    sink %falseResult_57 {handshake.name = "sink16"} : <i8>
    %trueResult_58, %falseResult_59 = cond_br %147#2, %result_52 {handshake.bb = 7 : ui32, handshake.name = "cond_br37"} : <i1>, <>
    %148:3 = fork [3] %trueResult_56 {handshake.bb = 8 : ui32, handshake.name = "fork37"} : <i8>
    %149 = extui %148#2 {handshake.bb = 8 : ui32, handshake.name = "extui5"} : <i8> to <i10>
    %150 = constant %156 {handshake.bb = 8 : ui32, handshake.name = "constant8", value = -1 : i10} : <>, <i10>
    %151 = trunci %148#0 {handshake.bb = 8 : ui32, handshake.name = "trunci2"} : <i8> to <i2>
    %152 = constant %155#1 {handshake.bb = 8 : ui32, handshake.name = "constant9", value = -1 : i2} : <>, <i2>
    %153:2 = fork [2] %trueResult_58 {handshake.bb = 8 : ui32, handshake.name = "fork38"} : <>
    %154 = source {handshake.bb = 8 : ui32, handshake.name = "source15"} : <>
    %155:2 = fork [2] %154 {handshake.bb = 8 : ui32, handshake.name = "fork39"} : <>
    %156 = source {handshake.bb = 8 : ui32, handshake.name = "source16"} : <>
    %157 = addi %149, %150 {handshake.bb = 8 : ui32, handshake.name = "addi14"} : <i10>
    %158 = andi %151, %152 {handshake.bb = 8 : ui32, handshake.name = "andi2"} : <i2>
    %159 = constant %155#0 {handshake.bb = 8 : ui32, handshake.name = "constant38", value = 3 : i10} : <>, <i10>
    %160 = cmpi ult, %157, %159 {handshake.bb = 8 : ui32, handshake.name = "cmpi6"} : <i10>
    %161:5 = fork [5] %160 {handshake.bb = 8 : ui32, handshake.name = "fork40"} : <i1>
    %162 = constant %153#0 {handshake.bb = 8 : ui32, handshake.name = "constant39", value = false} : <>, <i1>
    %trueResult_60, %falseResult_61 = cond_br %161#3, %162 {handshake.bb = 8 : ui32, handshake.name = "cond_br38"} : <i1>, <i1>
    sink %falseResult_61 {handshake.name = "sink18"} : <i1>
    %163 = extui %trueResult_60 {handshake.bb = 8 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %trueResult_62, %falseResult_63 = cond_br %161#1, %trueResult_54 {handshake.bb = 8 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %trueResult_64, %falseResult_65 = cond_br %161#4, %158 {handshake.bb = 8 : ui32, handshake.name = "cond_br40"} : <i1>, <i2>
    %trueResult_66, %falseResult_67 = cond_br %161#2, %153#1 {handshake.bb = 8 : ui32, handshake.name = "cond_br41"} : <i1>, <>
    %trueResult_68, %falseResult_69 = cond_br %161#0, %148#1 {handshake.bb = 8 : ui32, handshake.name = "cond_br42"} : <i1>, <i8>
    sink %trueResult_68 {handshake.name = "sink19"} : <i8>
    %164 = extui %falseResult_69 {handshake.bb = 9 : ui32, handshake.name = "extui7"} : <i8> to <i9>
    %165:2 = fork [2] %falseResult_65 {handshake.bb = 9 : ui32, handshake.name = "fork41"} : <i2>
    %166 = extui %165#0 {handshake.bb = 9 : ui32, handshake.name = "extui8"} : <i2> to <i9>
    %167:2 = fork [2] %falseResult_67 {handshake.bb = 9 : ui32, handshake.name = "fork42"} : <>
    %168 = subi %164, %166 {handshake.bb = 9 : ui32, handshake.name = "subi1"} : <i9>
    %169 = constant %167#0 {handshake.bb = 9 : ui32, handshake.name = "constant40", value = false} : <>, <i1>
    %170 = extui %169 {handshake.bb = 9 : ui32, handshake.name = "extui9"} : <i1> to <i32>
    %171 = mux %182#2 [%170, %trueResult_72] {handshake.bb = 10 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %172 = mux %182#3 [%falseResult_63, %trueResult_74] {handshake.bb = 10 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %173 = buffer %172, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer22"} : <i32>
    %174 = buffer %173, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer23"} : <i32>
    %175:2 = fork [2] %174 {handshake.bb = 10 : ui32, handshake.name = "fork43"} : <i32>
    %176 = mux %182#1 [%165#1, %trueResult_76] {handshake.bb = 10 : ui32, handshake.name = "mux16"} : <i1>, [<i2>, <i2>] to <i2>
    %177 = mux %182#0 [%168, %trueResult_78] {handshake.bb = 10 : ui32, handshake.name = "mux17"} : <i1>, [<i9>, <i9>] to <i9>
    %178 = buffer %177, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer26"} : <i9>
    %179 = buffer %178, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer27"} : <i9>
    %180:2 = fork [2] %179 {handshake.bb = 10 : ui32, handshake.name = "fork44"} : <i9>
    %181 = extsi %180#1 {handshake.bb = 10 : ui32, handshake.name = "extsi0"} : <i9> to <i32>
    %result_70, %index_71 = control_merge [%167#1, %trueResult_80]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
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
    %206 = buffer %171, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer20"} : <i32>
    %207 = buffer %206, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer21"} : <i32>
    %208 = addi %207, %187 {handshake.bb = 10 : ui32, handshake.name = "addi19"} : <i32>
    %209:2 = fork [2] %208 {handshake.bb = 10 : ui32, handshake.name = "fork51"} : <i32>
    %210 = cmpi ne, %209#1, %181 {handshake.bb = 10 : ui32, handshake.name = "cmpi7"} : <i32>
    %211:5 = fork [5] %210 {handshake.bb = 10 : ui32, handshake.name = "fork52"} : <i1>
    %trueResult_72, %falseResult_73 = cond_br %211#4, %209#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    sink %falseResult_73 {handshake.name = "sink21"} : <i32>
    %trueResult_74, %falseResult_75 = cond_br %211#3, %205 {handshake.bb = 10 : ui32, handshake.name = "cond_br44"} : <i1>, <i32>
    %212:2 = fork [2] %falseResult_75 {handshake.bb = 10 : ui32, handshake.name = "fork53"} : <i32>
    %213 = buffer %176, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer24"} : <i2>
    %214 = buffer %213, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer25"} : <i2>
    %trueResult_76, %falseResult_77 = cond_br %211#1, %214 {handshake.bb = 10 : ui32, handshake.name = "cond_br45"} : <i1>, <i2>
    %trueResult_78, %falseResult_79 = cond_br %211#0, %180#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br46"} : <i1>, <i9>
    sink %falseResult_79 {handshake.name = "sink22"} : <i9>
    %215 = buffer %result_70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer28"} : <>
    %trueResult_80, %falseResult_81 = cond_br %211#2, %215 {handshake.bb = 10 : ui32, handshake.name = "cond_br47"} : <i1>, <>
    %216 = mux %220#1 [%163, %212#1] {handshake.bb = 11 : ui32, handshake.name = "mux18"} : <i1>, [<i32>, <i32>] to <i32>
    %217 = mux %220#2 [%trueResult_62, %212#0] {handshake.bb = 11 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %218 = mux %220#0 [%trueResult_64, %falseResult_77] {handshake.bb = 11 : ui32, handshake.name = "mux20"} : <i1>, [<i2>, <i2>] to <i2>
    %219:2 = fork [2] %218 {handshake.bb = 11 : ui32, handshake.name = "fork54"} : <i2>
    %result_82, %index_83 = control_merge [%trueResult_66, %falseResult_81]  {handshake.bb = 11 : ui32, handshake.name = "control_merge10"} : [<>, <>] to <>, <i1>
    %220:3 = fork [3] %index_83 {handshake.bb = 11 : ui32, handshake.name = "fork55"} : <i1>
    %221:3 = fork [3] %result_82 {handshake.bb = 11 : ui32, handshake.name = "fork56"} : <>
    %222 = constant %221#0 {handshake.bb = 11 : ui32, handshake.name = "constant41", value = 0 : i2} : <>, <i2>
    %223 = cmpi ne, %219#1, %222 {handshake.bb = 11 : ui32, handshake.name = "cmpi8"} : <i2>
    %224:5 = fork [5] %223 {handshake.bb = 11 : ui32, handshake.name = "fork57"} : <i1>
    %trueResult_84, %falseResult_85 = cond_br %224#1, %217 {handshake.bb = 11 : ui32, handshake.name = "cond_br48"} : <i1>, <i32>
    sink %falseResult_85 {handshake.name = "sink23"} : <i32>
    %225 = constant %221#1 {handshake.bb = 11 : ui32, handshake.name = "constant42", value = false} : <>, <i1>
    %trueResult_86, %falseResult_87 = cond_br %224#4, %225 {handshake.bb = 11 : ui32, handshake.name = "cond_br49"} : <i1>, <i1>
    sink %falseResult_87 {handshake.name = "sink24"} : <i1>
    %226 = extui %trueResult_86 {handshake.bb = 11 : ui32, handshake.name = "extui10"} : <i1> to <i32>
    %trueResult_88, %falseResult_89 = cond_br %224#0, %219#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br50"} : <i1>, <i2>
    sink %falseResult_89 {handshake.name = "sink25"} : <i2>
    %trueResult_90, %falseResult_91 = cond_br %224#2, %221#2 {handshake.bb = 11 : ui32, handshake.name = "cond_br51"} : <i1>, <>
    %trueResult_92, %falseResult_93 = cond_br %224#3, %216 {handshake.bb = 11 : ui32, handshake.name = "cond_br52"} : <i1>, <i32>
    sink %trueResult_92 {handshake.name = "sink26"} : <i32>
    %227 = mux %237#1 [%trueResult_84, %trueResult_96] {handshake.bb = 12 : ui32, handshake.name = "mux21"} : <i1>, [<i32>, <i32>] to <i32>
    %228 = buffer %227, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer29"} : <i32>
    %229 = buffer %228, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer30"} : <i32>
    %230:2 = fork [2] %229 {handshake.bb = 12 : ui32, handshake.name = "fork58"} : <i32>
    %231 = mux %237#2 [%226, %trueResult_98] {handshake.bb = 12 : ui32, handshake.name = "mux22"} : <i1>, [<i32>, <i32>] to <i32>
    %232 = mux %237#0 [%trueResult_88, %trueResult_100] {handshake.bb = 12 : ui32, handshake.name = "mux23"} : <i1>, [<i2>, <i2>] to <i2>
    %233 = buffer %232, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer32"} : <i2>
    %234 = buffer %233, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer33"} : <i2>
    %235:2 = fork [2] %234 {handshake.bb = 12 : ui32, handshake.name = "fork59"} : <i2>
    %236 = extui %235#1 {handshake.bb = 12 : ui32, handshake.name = "extui11"} : <i2> to <i32>
    %result_94, %index_95 = control_merge [%trueResult_90, %trueResult_102]  {handshake.bb = 12 : ui32, handshake.name = "control_merge11"} : [<>, <>] to <>, <i1>
    %237:3 = fork [3] %index_95 {handshake.bb = 12 : ui32, handshake.name = "fork60"} : <i1>
    %238 = source {handshake.bb = 12 : ui32, handshake.name = "source20"} : <>
    %239 = constant %238 {handshake.bb = 12 : ui32, handshake.name = "constant35", value = 40503 : i32} : <>, <i32>
    %240 = source {handshake.bb = 12 : ui32, handshake.name = "source21"} : <>
    %241 = constant %240 {handshake.bb = 12 : ui32, handshake.name = "constant36", value = 1 : i32} : <>, <i32>
    %242 = source {handshake.bb = 12 : ui32, handshake.name = "source22"} : <>
    %243 = constant %242 {handshake.bb = 12 : ui32, handshake.name = "constant37", value = 3 : i32} : <>, <i32>
    %244 = shrui %230#1, %243 {handshake.bb = 12 : ui32, handshake.name = "shrui5"} : <i32>
    %245 = xori %230#0, %244 {handshake.bb = 12 : ui32, handshake.name = "xori9"} : <i32>
    %246 = addi %245, %239 {handshake.bb = 12 : ui32, handshake.name = "addi20"} : <i32>
    %247 = buffer %231, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer31"} : <i32>
    %248 = addi %247, %241 {handshake.bb = 12 : ui32, handshake.name = "addi21"} : <i32>
    %249 = buffer %248, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer35"} : <i32>
    %250:2 = fork [2] %249 {handshake.bb = 12 : ui32, handshake.name = "fork61"} : <i32>
    %251 = cmpi ne, %250#1, %236 {handshake.bb = 12 : ui32, handshake.name = "cmpi9"} : <i32>
    %252:4 = fork [4] %251 {handshake.bb = 12 : ui32, handshake.name = "fork62"} : <i1>
    %trueResult_96, %falseResult_97 = cond_br %252#3, %246 {handshake.bb = 12 : ui32, handshake.name = "cond_br53"} : <i1>, <i32>
    %trueResult_98, %falseResult_99 = cond_br %252#2, %250#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br54"} : <i1>, <i32>
    sink %falseResult_99 {handshake.name = "sink27"} : <i32>
    %trueResult_100, %falseResult_101 = cond_br %252#0, %235#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br55"} : <i1>, <i2>
    sink %falseResult_101 {handshake.name = "sink28"} : <i2>
    %253 = buffer %result_94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer34"} : <>
    %trueResult_102, %falseResult_103 = cond_br %252#1, %253 {handshake.bb = 12 : ui32, handshake.name = "cond_br56"} : <i1>, <>
    %254 = mux %index_105 [%falseResult_55, %falseResult_93, %falseResult_97] {handshake.bb = 13 : ui32, handshake.name = "mux24"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_104, %index_105 = control_merge [%falseResult_59, %falseResult_91, %falseResult_103]  {handshake.bb = 13 : ui32, handshake.name = "control_merge12"} : [<>, <>, <>] to <>, <i2>
    sink %result_104 {handshake.name = "sink29"} : <>
    end {handshake.bb = 13 : ui32, handshake.name = "end0"} %254, %0#0 : <i32>, <>
  }
}

