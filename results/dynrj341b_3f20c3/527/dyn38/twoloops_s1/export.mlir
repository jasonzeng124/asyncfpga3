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
    %37 = mux %51#1 [%falseResult_7, %trueResult_14] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i32>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i32>
    %40:2 = fork [2] %39 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %41 = mux %51#2 [%36, %trueResult_16] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %42 = buffer %41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i32>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i32>
    %44:5 = fork [5] %43 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %45 = mux %51#0 [%22#0, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i2>, <i2>] to <i2>
    %46 = mux %51#3 [%31#0, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %49:2 = fork [2] %48 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %50 = mux %51#4 [%34, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%24#1, %trueResult_24]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %51:5 = fork [5] %index {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i1>
    %52 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %53 = constant %52 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 4 : i32} : <>, <i32>
    %54 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %55 = constant %54 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %56 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %57 = constant %56 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 7 : i32} : <>, <i32>
    %58:4 = fork [4] %57 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %59 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %60 = constant %59 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 2 : i32} : <>, <i32>
    %61 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %62 = constant %61 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 3 : i32} : <>, <i32>
    %63 = shli %40#1, %58#3 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %64 = xori %40#0, %63 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %65 = addi %64, %44#4 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %66:2 = fork [2] %65 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %67 = addi %44#3, %55 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %68 = shli %66#1, %58#2 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %69 = xori %66#0, %68 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %70 = addi %69, %67 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %71:2 = fork [2] %70 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %72 = addi %44#2, %60 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %73 = shli %71#1, %58#1 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %74 = xori %71#0, %73 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %75 = addi %74, %72 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %76:2 = fork [2] %75 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %77 = addi %44#1, %62 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %78 = shli %76#1, %58#0 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %79 = xori %76#0, %78 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %80 = addi %79, %77 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %81 = addi %44#0, %53 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %82:2 = fork [2] %81 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %83 = cmpi ne, %82#1, %49#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %84:6 = fork [6] %83 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %84#5, %80 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %trueResult_16, %falseResult_17 = cond_br %84#4, %82#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_17 {handshake.name = "sink5"} : <i32>
    %85 = buffer %45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i2>
    %86 = buffer %85, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i2>
    %trueResult_18, %falseResult_19 = cond_br %84#0, %86 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i2>
    %trueResult_20, %falseResult_21 = cond_br %84#3, %49#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink6"} : <i32>
    %87 = buffer %50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %88 = buffer %87, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %84#2, %88 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %89 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <>
    %trueResult_24, %falseResult_25 = cond_br %84#1, %89 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <>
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
    %106 = mux %120#1 [%trueResult_28, %trueResult_42] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %107 = buffer %106, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer11"} : <i32>
    %108 = buffer %107, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer12"} : <i32>
    %109:2 = fork [2] %108 {handshake.bb = 6 : ui32, handshake.name = "fork27"} : <i32>
    %110 = mux %120#2 [%trueResult_30, %trueResult_44] {handshake.bb = 6 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %111 = buffer %110, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer13"} : <i32>
    %112 = buffer %111, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer14"} : <i32>
    %113:2 = fork [2] %112 {handshake.bb = 6 : ui32, handshake.name = "fork28"} : <i32>
    %114 = mux %120#3 [%105, %trueResult_46] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %115 = mux %120#0 [%trueResult_34, %trueResult_48] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i2>, <i2>] to <i2>
    %116 = buffer %115, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer16"} : <i2>
    %117 = buffer %116, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer17"} : <i2>
    %118:2 = fork [2] %117 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <i2>
    %119 = extui %118#1 {handshake.bb = 6 : ui32, handshake.name = "extui4"} : <i2> to <i32>
    %result_40, %index_41 = control_merge [%trueResult_36, %trueResult_50]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %120:4 = fork [4] %index_41 {handshake.bb = 6 : ui32, handshake.name = "fork30"} : <i1>
    %121 = source {handshake.bb = 6 : ui32, handshake.name = "source11"} : <>
    %122 = constant %121 {handshake.bb = 6 : ui32, handshake.name = "constant23", value = 1 : i32} : <>, <i32>
    %123:2 = fork [2] %122 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i32>
    %124 = source {handshake.bb = 6 : ui32, handshake.name = "source12"} : <>
    %125 = constant %124 {handshake.bb = 6 : ui32, handshake.name = "constant24", value = 7 : i32} : <>, <i32>
    %126 = shli %109#1, %125 {handshake.bb = 6 : ui32, handshake.name = "shli5"} : <i32>
    %127 = xori %109#0, %126 {handshake.bb = 6 : ui32, handshake.name = "xori4"} : <i32>
    %128 = addi %127, %113#1 {handshake.bb = 6 : ui32, handshake.name = "addi11"} : <i32>
    %129 = buffer %123#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer19"} : <i32>
    %130 = addi %113#0, %129 {handshake.bb = 6 : ui32, handshake.name = "addi12"} : <i32>
    %131 = buffer %114, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer15"} : <i32>
    %132 = addi %131, %123#0 {handshake.bb = 6 : ui32, handshake.name = "addi13"} : <i32>
    %133 = buffer %132, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer20"} : <i32>
    %134:2 = fork [2] %133 {handshake.bb = 6 : ui32, handshake.name = "fork32"} : <i32>
    %135 = cmpi ne, %134#1, %119 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %136:5 = fork [5] %135 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i1>
    %trueResult_42, %falseResult_43 = cond_br %136#4, %128 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_44, %falseResult_45 = cond_br %136#3, %130 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_45 {handshake.name = "sink13"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %136#2, %134#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %falseResult_47 {handshake.name = "sink14"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %136#0, %118#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i2>
    sink %falseResult_49 {handshake.name = "sink15"} : <i2>
    %137 = buffer %result_40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer18"} : <>
    %trueResult_50, %falseResult_51 = cond_br %136#1, %137 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %138 = mux %index_53 [%falseResult, %falseResult_39, %falseResult_43] {handshake.bb = 7 : ui32, handshake.name = "mux13"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %139 = buffer %138, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer21"} : <i32>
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
    %173 = mux %184#2 [%172, %trueResult_72] {handshake.bb = 10 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %174 = mux %184#3 [%falseResult_63, %trueResult_74] {handshake.bb = 10 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %175 = buffer %174, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer23"} : <i32>
    %176 = buffer %175, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer24"} : <i32>
    %177:2 = fork [2] %176 {handshake.bb = 10 : ui32, handshake.name = "fork43"} : <i32>
    %178 = mux %184#1 [%167#1, %trueResult_76] {handshake.bb = 10 : ui32, handshake.name = "mux16"} : <i1>, [<i2>, <i2>] to <i2>
    %179 = mux %184#0 [%170, %trueResult_78] {handshake.bb = 10 : ui32, handshake.name = "mux17"} : <i1>, [<i9>, <i9>] to <i9>
    %180 = buffer %179, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer27"} : <i9>
    %181 = buffer %180, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer28"} : <i9>
    %182:2 = fork [2] %181 {handshake.bb = 10 : ui32, handshake.name = "fork44"} : <i9>
    %183 = extsi %182#1 {handshake.bb = 10 : ui32, handshake.name = "extsi0"} : <i9> to <i32>
    %result_70, %index_71 = control_merge [%169#1, %trueResult_80]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %184:4 = fork [4] %index_71 {handshake.bb = 10 : ui32, handshake.name = "fork45"} : <i1>
    %185 = source {handshake.bb = 10 : ui32, handshake.name = "source17"} : <>
    %186 = constant %185 {handshake.bb = 10 : ui32, handshake.name = "constant31", value = 40503 : i32} : <>, <i32>
    %187:4 = fork [4] %186 {handshake.bb = 10 : ui32, handshake.name = "fork46"} : <i32>
    %188 = source {handshake.bb = 10 : ui32, handshake.name = "source18"} : <>
    %189 = constant %188 {handshake.bb = 10 : ui32, handshake.name = "constant32", value = 4 : i32} : <>, <i32>
    %190 = source {handshake.bb = 10 : ui32, handshake.name = "source19"} : <>
    %191 = constant %190 {handshake.bb = 10 : ui32, handshake.name = "constant33", value = 3 : i32} : <>, <i32>
    %192:4 = fork [4] %191 {handshake.bb = 10 : ui32, handshake.name = "fork47"} : <i32>
    %193 = shrui %177#1, %192#3 {handshake.bb = 10 : ui32, handshake.name = "shrui1"} : <i32>
    %194 = xori %177#0, %193 {handshake.bb = 10 : ui32, handshake.name = "xori5"} : <i32>
    %195 = addi %194, %187#3 {handshake.bb = 10 : ui32, handshake.name = "addi15"} : <i32>
    %196:2 = fork [2] %195 {handshake.bb = 10 : ui32, handshake.name = "fork48"} : <i32>
    %197 = shrui %196#1, %192#2 {handshake.bb = 10 : ui32, handshake.name = "shrui2"} : <i32>
    %198 = xori %196#0, %197 {handshake.bb = 10 : ui32, handshake.name = "xori6"} : <i32>
    %199 = addi %198, %187#2 {handshake.bb = 10 : ui32, handshake.name = "addi16"} : <i32>
    %200:2 = fork [2] %199 {handshake.bb = 10 : ui32, handshake.name = "fork49"} : <i32>
    %201 = shrui %200#1, %192#1 {handshake.bb = 10 : ui32, handshake.name = "shrui3"} : <i32>
    %202 = xori %200#0, %201 {handshake.bb = 10 : ui32, handshake.name = "xori7"} : <i32>
    %203 = addi %202, %187#1 {handshake.bb = 10 : ui32, handshake.name = "addi17"} : <i32>
    %204:2 = fork [2] %203 {handshake.bb = 10 : ui32, handshake.name = "fork50"} : <i32>
    %205 = shrui %204#1, %192#0 {handshake.bb = 10 : ui32, handshake.name = "shrui4"} : <i32>
    %206 = xori %204#0, %205 {handshake.bb = 10 : ui32, handshake.name = "xori8"} : <i32>
    %207 = addi %206, %187#0 {handshake.bb = 10 : ui32, handshake.name = "addi18"} : <i32>
    %208 = buffer %173, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer22"} : <i32>
    %209 = addi %208, %189 {handshake.bb = 10 : ui32, handshake.name = "addi19"} : <i32>
    %210 = buffer %209, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer30"} : <i32>
    %211:2 = fork [2] %210 {handshake.bb = 10 : ui32, handshake.name = "fork51"} : <i32>
    %212 = cmpi ne, %211#1, %183 {handshake.bb = 10 : ui32, handshake.name = "cmpi7"} : <i32>
    %213:5 = fork [5] %212 {handshake.bb = 10 : ui32, handshake.name = "fork52"} : <i1>
    %trueResult_72, %falseResult_73 = cond_br %213#4, %211#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    sink %falseResult_73 {handshake.name = "sink21"} : <i32>
    %trueResult_74, %falseResult_75 = cond_br %213#3, %207 {handshake.bb = 10 : ui32, handshake.name = "cond_br44"} : <i1>, <i32>
    %214:2 = fork [2] %falseResult_75 {handshake.bb = 10 : ui32, handshake.name = "fork53"} : <i32>
    %215 = buffer %178, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer25"} : <i2>
    %216 = buffer %215, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer26"} : <i2>
    %trueResult_76, %falseResult_77 = cond_br %213#1, %216 {handshake.bb = 10 : ui32, handshake.name = "cond_br45"} : <i1>, <i2>
    %trueResult_78, %falseResult_79 = cond_br %213#0, %182#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br46"} : <i1>, <i9>
    sink %falseResult_79 {handshake.name = "sink22"} : <i9>
    %217 = buffer %result_70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer29"} : <>
    %trueResult_80, %falseResult_81 = cond_br %213#2, %217 {handshake.bb = 10 : ui32, handshake.name = "cond_br47"} : <i1>, <>
    %218 = mux %222#1 [%165, %214#1] {handshake.bb = 11 : ui32, handshake.name = "mux18"} : <i1>, [<i32>, <i32>] to <i32>
    %219 = mux %222#2 [%trueResult_62, %214#0] {handshake.bb = 11 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %220 = mux %222#0 [%trueResult_64, %falseResult_77] {handshake.bb = 11 : ui32, handshake.name = "mux20"} : <i1>, [<i2>, <i2>] to <i2>
    %221:2 = fork [2] %220 {handshake.bb = 11 : ui32, handshake.name = "fork54"} : <i2>
    %result_82, %index_83 = control_merge [%trueResult_66, %falseResult_81]  {handshake.bb = 11 : ui32, handshake.name = "control_merge10"} : [<>, <>] to <>, <i1>
    %222:3 = fork [3] %index_83 {handshake.bb = 11 : ui32, handshake.name = "fork55"} : <i1>
    %223:3 = fork [3] %result_82 {handshake.bb = 11 : ui32, handshake.name = "fork56"} : <>
    %224 = constant %223#0 {handshake.bb = 11 : ui32, handshake.name = "constant41", value = 0 : i2} : <>, <i2>
    %225 = cmpi ne, %221#1, %224 {handshake.bb = 11 : ui32, handshake.name = "cmpi8"} : <i2>
    %226:5 = fork [5] %225 {handshake.bb = 11 : ui32, handshake.name = "fork57"} : <i1>
    %trueResult_84, %falseResult_85 = cond_br %226#1, %219 {handshake.bb = 11 : ui32, handshake.name = "cond_br48"} : <i1>, <i32>
    sink %falseResult_85 {handshake.name = "sink23"} : <i32>
    %227 = constant %223#1 {handshake.bb = 11 : ui32, handshake.name = "constant42", value = false} : <>, <i1>
    %trueResult_86, %falseResult_87 = cond_br %226#4, %227 {handshake.bb = 11 : ui32, handshake.name = "cond_br49"} : <i1>, <i1>
    sink %falseResult_87 {handshake.name = "sink24"} : <i1>
    %228 = extui %trueResult_86 {handshake.bb = 11 : ui32, handshake.name = "extui10"} : <i1> to <i32>
    %trueResult_88, %falseResult_89 = cond_br %226#0, %221#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br50"} : <i1>, <i2>
    sink %falseResult_89 {handshake.name = "sink25"} : <i2>
    %trueResult_90, %falseResult_91 = cond_br %226#2, %223#2 {handshake.bb = 11 : ui32, handshake.name = "cond_br51"} : <i1>, <>
    %trueResult_92, %falseResult_93 = cond_br %226#3, %218 {handshake.bb = 11 : ui32, handshake.name = "cond_br52"} : <i1>, <i32>
    sink %trueResult_92 {handshake.name = "sink26"} : <i32>
    %229 = mux %238#1 [%trueResult_84, %trueResult_96] {handshake.bb = 12 : ui32, handshake.name = "mux21"} : <i1>, [<i32>, <i32>] to <i32>
    %230 = buffer %229, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer31"} : <i32>
    %231:2 = fork [2] %230 {handshake.bb = 12 : ui32, handshake.name = "fork58"} : <i32>
    %232 = mux %238#2 [%228, %trueResult_98] {handshake.bb = 12 : ui32, handshake.name = "mux22"} : <i1>, [<i32>, <i32>] to <i32>
    %233 = mux %238#0 [%trueResult_88, %trueResult_100] {handshake.bb = 12 : ui32, handshake.name = "mux23"} : <i1>, [<i2>, <i2>] to <i2>
    %234 = buffer %233, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer34"} : <i2>
    %235 = buffer %234, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer35"} : <i2>
    %236:2 = fork [2] %235 {handshake.bb = 12 : ui32, handshake.name = "fork59"} : <i2>
    %237 = extui %236#1 {handshake.bb = 12 : ui32, handshake.name = "extui11"} : <i2> to <i32>
    %result_94, %index_95 = control_merge [%trueResult_90, %trueResult_102]  {handshake.bb = 12 : ui32, handshake.name = "control_merge11"} : [<>, <>] to <>, <i1>
    %238:3 = fork [3] %index_95 {handshake.bb = 12 : ui32, handshake.name = "fork60"} : <i1>
    %239 = source {handshake.bb = 12 : ui32, handshake.name = "source20"} : <>
    %240 = constant %239 {handshake.bb = 12 : ui32, handshake.name = "constant35", value = 40503 : i32} : <>, <i32>
    %241 = source {handshake.bb = 12 : ui32, handshake.name = "source21"} : <>
    %242 = constant %241 {handshake.bb = 12 : ui32, handshake.name = "constant36", value = 1 : i32} : <>, <i32>
    %243 = source {handshake.bb = 12 : ui32, handshake.name = "source22"} : <>
    %244 = constant %243 {handshake.bb = 12 : ui32, handshake.name = "constant37", value = 3 : i32} : <>, <i32>
    %245 = shrui %231#1, %244 {handshake.bb = 12 : ui32, handshake.name = "shrui5"} : <i32>
    %246 = xori %231#0, %245 {handshake.bb = 12 : ui32, handshake.name = "xori9"} : <i32>
    %247 = buffer %246, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer37"} : <i32>
    %248 = addi %247, %240 {handshake.bb = 12 : ui32, handshake.name = "addi20"} : <i32>
    %249 = buffer %232, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer32"} : <i32>
    %250 = buffer %249, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer33"} : <i32>
    %251 = addi %250, %242 {handshake.bb = 12 : ui32, handshake.name = "addi21"} : <i32>
    %252:2 = fork [2] %251 {handshake.bb = 12 : ui32, handshake.name = "fork61"} : <i32>
    %253 = cmpi ne, %252#1, %237 {handshake.bb = 12 : ui32, handshake.name = "cmpi9"} : <i32>
    %254:4 = fork [4] %253 {handshake.bb = 12 : ui32, handshake.name = "fork62"} : <i1>
    %trueResult_96, %falseResult_97 = cond_br %254#3, %248 {handshake.bb = 12 : ui32, handshake.name = "cond_br53"} : <i1>, <i32>
    %trueResult_98, %falseResult_99 = cond_br %254#2, %252#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br54"} : <i1>, <i32>
    sink %falseResult_99 {handshake.name = "sink27"} : <i32>
    %trueResult_100, %falseResult_101 = cond_br %254#0, %236#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br55"} : <i1>, <i2>
    sink %falseResult_101 {handshake.name = "sink28"} : <i2>
    %255 = buffer %result_94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer36"} : <>
    %trueResult_102, %falseResult_103 = cond_br %254#1, %255 {handshake.bb = 12 : ui32, handshake.name = "cond_br56"} : <i1>, <>
    %256 = mux %index_105 [%falseResult_55, %falseResult_93, %falseResult_97] {handshake.bb = 13 : ui32, handshake.name = "mux24"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_104, %index_105 = control_merge [%falseResult_59, %falseResult_91, %falseResult_103]  {handshake.bb = 13 : ui32, handshake.name = "control_merge12"} : [<>, <>, <>] to <>, <i2>
    sink %result_104 {handshake.name = "sink29"} : <>
    end {handshake.bb = 13 : ui32, handshake.name = "end0"} %256, %0#0 : <i32>, <>
  }
}

