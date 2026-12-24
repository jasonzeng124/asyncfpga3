module {
  handshake.func @fibcall(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.000000e+00 : f64, "1" = 2.500000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [5 : ui32], "1" = [3 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 2 : i32} : <>, <i32>
    %4 = cmpi slt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:3 = fork [3] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = true} : <>, <i1>
    %trueResult, %falseResult = cond_br %5#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i1>
    sink %falseResult {handshake.name = "sink0"} : <i1>
    %7 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %5#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %trueResult_2 {handshake.name = "sink1"} : <i32>
    %8:2 = fork [2] %falseResult_3 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %9:3 = fork [3] %falseResult_1 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %10 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %11:2 = fork [2] %10 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %12 = constant %11#1 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = 7 : i32} : <>, <i32>
    %13 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %14 = constant %13 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = -2 : i32} : <>, <i32>
    %15 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %16 = constant %15 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = -1 : i32} : <>, <i32>
    %17 = addi %8#1, %16 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %19:2 = fork [2] %18 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i32>
    %20 = trunci %19#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i3>
    %21 = constant %11#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = -1 : i3} : <>, <i3>
    %22 = addi %8#0, %14 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %23 = andi %20, %21 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i3>
    %24 = buffer %22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %25 = cmpi ult, %24, %12 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %26:5 = fork [5] %25 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %27 = constant %9#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %26#1, %27 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i1>
    sink %falseResult_5 {handshake.name = "sink3"} : <i1>
    %28 = extui %trueResult_4 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %29:2 = fork [2] %28 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %30 = constant %9#1 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = true} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %26#2, %30 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %31 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %trueResult_8, %falseResult_9 = cond_br %26#0, %23 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i3>
    %trueResult_10, %falseResult_11 = cond_br %26#4, %9#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <>
    %trueResult_12, %falseResult_13 = cond_br %26#3, %19#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink5"} : <i32>
    %32:2 = fork [2] %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i3>
    %33 = extui %32#1 {handshake.bb = 2 : ui32, handshake.name = "extui3"} : <i3> to <i32>
    %34:3 = fork [3] %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <>
    %35 = subi %falseResult_13, %33 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %36 = constant %34#0 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %37 = extui %36 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %38:2 = fork [2] %37 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %39 = constant %34#1 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = true} : <>, <i1>
    %40 = extui %39 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i1> to <i32>
    %41 = mux %52#1 [%38#0, %falseResult_17] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %42 = mux %52#2 [%40, %falseResult_15] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i32>
    %44:2 = fork [2] %43 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %45 = mux %52#3 [%38#1, %falseResult_23] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %46 = mux %52#0 [%32#0, %falseResult_19] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i3>, <i3>] to <i3>
    %47 = buffer %35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i32>
    %48 = mux %52#4 [%47, %falseResult_25] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %51:2 = fork [2] %50 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %result, %index = control_merge [%34#2, %falseResult_21]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %52:5 = fork [5] %index {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i1>
    %53 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %54 = constant %53 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 8 : i32} : <>, <i32>
    %55 = buffer %41, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i32>
    %56 = addi %44#1, %55 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %58:2 = fork [2] %57 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %59 = buffer %44#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %60 = addi %58#1, %59 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %61:2 = fork [2] %60 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %62 = addi %61#1, %58#0 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %64:2 = fork [2] %63 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %65 = buffer %61#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %66 = addi %64#1, %65 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %67:2 = fork [2] %66 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %68 = addi %67#1, %64#0 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %69 = buffer %68, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %70:2 = fork [2] %69 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %71 = buffer %67#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %72 = addi %70#1, %71 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %73:2 = fork [2] %72 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %74 = addi %73#1, %70#0 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %75 = buffer %74, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %76:2 = fork [2] %75 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %77 = buffer %73#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %78 = addi %76#1, %77 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %79 = buffer %45, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %80 = addi %79, %54 {handshake.bb = 3 : ui32, handshake.name = "addi10"} : <i32>
    %81 = buffer %80, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %82:2 = fork [2] %81 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %83 = cmpi eq, %82#1, %51#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %84:6 = fork [6] %83 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %84#5, %78 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %85:2 = fork [2] %trueResult_14 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %84#4, %76#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %86 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i3>
    %87 = buffer %86, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i3>
    %trueResult_18, %falseResult_19 = cond_br %84#0, %87 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i3>
    %88 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <>
    %trueResult_20, %falseResult_21 = cond_br %84#3, %88 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %trueResult_22, %falseResult_23 = cond_br %84#2, %82#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %trueResult_22 {handshake.name = "sink7"} : <i32>
    %trueResult_24, %falseResult_25 = cond_br %84#1, %51#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %trueResult_24 {handshake.name = "sink8"} : <i32>
    %89 = mux %94#1 [%29#0, %85#1] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %90 = mux %94#2 [%29#1, %trueResult_16] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %91 = mux %94#3 [%31, %85#0] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %92 = mux %94#0 [%trueResult_8, %trueResult_18] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i3>, <i3>] to <i3>
    %93:2 = fork [2] %92 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i3>
    %result_26, %index_27 = control_merge [%trueResult_10, %trueResult_20]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %94:4 = fork [4] %index_27 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %95:3 = fork [3] %result_26 {handshake.bb = 4 : ui32, handshake.name = "fork27"} : <>
    %96 = constant %95#0 {handshake.bb = 4 : ui32, handshake.name = "constant18", value = 0 : i3} : <>, <i3>
    %97 = buffer %93#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer20"} : <i3>
    %98 = cmpi ne, %97, %96 {handshake.bb = 4 : ui32, handshake.name = "cmpi3"} : <i3>
    %99:6 = fork [6] %98 {handshake.bb = 4 : ui32, handshake.name = "fork28"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %99#1, %90 {handshake.bb = 4 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink9"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %99#2, %91 {handshake.bb = 4 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    sink %falseResult_31 {handshake.name = "sink10"} : <i32>
    %100 = constant %95#1 {handshake.bb = 4 : ui32, handshake.name = "constant19", value = false} : <>, <i1>
    %trueResult_32, %falseResult_33 = cond_br %99#5, %100 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <i1>
    sink %falseResult_33 {handshake.name = "sink11"} : <i1>
    %101 = extui %trueResult_32 {handshake.bb = 4 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %trueResult_34, %falseResult_35 = cond_br %99#0, %93#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i3>
    sink %falseResult_35 {handshake.name = "sink12"} : <i3>
    %trueResult_36, %falseResult_37 = cond_br %99#3, %95#2 {handshake.bb = 4 : ui32, handshake.name = "cond_br23"} : <i1>, <>
    %trueResult_38, %falseResult_39 = cond_br %99#4, %89 {handshake.bb = 4 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink13"} : <i32>
    %102 = mux %113#1 [%trueResult_28, %trueResult_42] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %103 = mux %113#2 [%trueResult_30, %trueResult_44] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %104 = buffer %103, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer23"} : <i32>
    %105 = buffer %104, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer24"} : <i32>
    %106:2 = fork [2] %105 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <i32>
    %107 = mux %113#3 [%101, %trueResult_46] {handshake.bb = 5 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %108 = mux %113#0 [%trueResult_34, %trueResult_48] {handshake.bb = 5 : ui32, handshake.name = "mux12"} : <i1>, [<i3>, <i3>] to <i3>
    %109 = buffer %108, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer27"} : <i3>
    %110 = buffer %109, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer28"} : <i3>
    %111:2 = fork [2] %110 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i3>
    %112 = extui %111#1 {handshake.bb = 5 : ui32, handshake.name = "extui7"} : <i3> to <i32>
    %result_40, %index_41 = control_merge [%trueResult_36, %trueResult_50]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %113:4 = fork [4] %index_41 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i1>
    %114 = source {handshake.bb = 5 : ui32, handshake.name = "source5"} : <>
    %115 = constant %114 {handshake.bb = 5 : ui32, handshake.name = "constant16", value = 1 : i32} : <>, <i32>
    %116 = buffer %102, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer21"} : <i32>
    %117 = buffer %116, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer22"} : <i32>
    %118 = addi %106#1, %117 {handshake.bb = 5 : ui32, handshake.name = "addi11"} : <i32>
    %119 = buffer %107, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer25"} : <i32>
    %120 = buffer %119, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer26"} : <i32>
    %121 = addi %120, %115 {handshake.bb = 5 : ui32, handshake.name = "addi12"} : <i32>
    %122:2 = fork [2] %121 {handshake.bb = 5 : ui32, handshake.name = "fork32"} : <i32>
    %123 = cmpi ne, %122#1, %112 {handshake.bb = 5 : ui32, handshake.name = "cmpi4"} : <i32>
    %124:5 = fork [5] %123 {handshake.bb = 5 : ui32, handshake.name = "fork33"} : <i1>
    %trueResult_42, %falseResult_43 = cond_br %124#4, %106#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_43 {handshake.name = "sink14"} : <i32>
    %trueResult_44, %falseResult_45 = cond_br %124#3, %118 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i32>
    %trueResult_46, %falseResult_47 = cond_br %124#2, %122#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %falseResult_47 {handshake.name = "sink15"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %124#0, %111#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i3>
    sink %falseResult_49 {handshake.name = "sink16"} : <i3>
    %125 = buffer %result_40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer29"} : <>
    %trueResult_50, %falseResult_51 = cond_br %124#1, %125 {handshake.bb = 5 : ui32, handshake.name = "cond_br29"} : <i1>, <>
    %126 = mux %index_53 [%7, %falseResult_39, %falseResult_45] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_52, %index_53 = control_merge [%trueResult_0, %falseResult_37, %falseResult_51]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    sink %result_52 {handshake.name = "sink17"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %126, %0#1 : <i32>, <>
  }
}

