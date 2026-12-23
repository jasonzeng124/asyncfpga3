module {
  handshake.func @countloop(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [6 : ui32]}>, resNames = ["out0", "end"]} {
    %0:4 = fork [4] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = constant %0#3 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %3 = cmpi sgt, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %4:4 = fork [4] %3 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %4#3, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %4#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink1"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %4#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %5 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %4#0, %5 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <i1>
    sink %trueResult_4 {handshake.name = "sink2"} : <i1>
    %6 = extui %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %7 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i32>
    %8:3 = fork [3] %7 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %9 = trunci %8#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i2>
    %10 = constant %13#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = -1 : i2} : <>, <i2>
    %11:2 = fork [2] %trueResult_2 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %12 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %13:2 = fork [2] %12 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %14 = constant %13#1 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 3 : i32} : <>, <i32>
    %15 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %16 = constant %15 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = -1 : i32} : <>, <i32>
    %17 = addi %8#2, %16 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %18 = andi %9, %10 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %19 = cmpi ult, %17, %14 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i1>
    %21:5 = fork [5] %20 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %22 = constant %11#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %21#1, %22 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %23 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %24:3 = fork [3] %23 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %21#4, %trueResult {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %21#0, %18 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i2>
    %trueResult_12, %falseResult_13 = cond_br %21#3, %11#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %trueResult_14, %falseResult_15 = cond_br %21#2, %8#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %trueResult_14 {handshake.name = "sink5"} : <i32>
    %25:2 = fork [2] %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i2>
    %26 = extui %25#1 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i2> to <i32>
    %27:2 = fork [2] %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %28 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %29 = constant %28 {handshake.bb = 2 : ui32, handshake.name = "constant10", value = 2 : i32} : <>, <i32>
    %30:2 = fork [2] %29 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %31 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %32 = constant %31 {handshake.bb = 2 : ui32, handshake.name = "constant11", value = -4 : i32} : <>, <i32>
    %33 = subi %falseResult_15, %26 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %34:2 = fork [2] %33 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %35 = addi %34#1, %32 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %36 = shrui %35, %30#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %37 = shli %36, %30#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %38 = constant %27#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %39 = extui %38 {handshake.bb = 2 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %40:2 = fork [2] %39 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i32>
    %41 = buffer %trueResult_16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i32>
    %42 = buffer %41, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i32>
    %43 = mux %64#1 [%40#0, %42] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %44:5 = fork [5] %43 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %45 = buffer %trueResult_18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i32>
    %46 = buffer %45, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i32>
    %47 = mux %64#2 [%40#1, %46] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %48 = buffer %trueResult_20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i32>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %50 = mux %64#3 [%falseResult_9, %49] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %51:5 = fork [5] %50 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %52 = buffer %trueResult_22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i2>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i2>
    %54 = mux %64#0 [%25#0, %53] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i2>, <i2>] to <i2>
    %55 = buffer %trueResult_24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %57 = mux %64#4 [%34#0, %56] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %58:2 = fork [2] %57 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %59 = buffer %trueResult_26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %61 = mux %64#5 [%37, %60] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %62 = buffer %trueResult_28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <>
    %result, %index = control_merge [%27#1, %63]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %64:6 = fork [6] %index {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %65 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %66 = constant %65 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 4 : i32} : <>, <i32>
    %67 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %68 = constant %67 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %69 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %70 = constant %69 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 2 : i32} : <>, <i32>
    %71 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %72 = constant %71 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 3 : i32} : <>, <i32>
    %73 = addi %47, %44#4 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %74 = xori %73, %51#4 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %75 = addi %44#3, %68 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %76 = addi %74, %75 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %77 = xori %76, %51#3 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %78 = addi %44#2, %70 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %79 = addi %77, %78 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %80 = xori %79, %51#2 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %81 = addi %44#1, %72 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %82 = addi %80, %81 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %83 = xori %82, %51#1 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %84 = addi %44#0, %66 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %85:2 = fork [2] %84 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %86 = cmpi ne, %85#1, %58#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %87:7 = fork [7] %86 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %87#6, %85#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_17 {handshake.name = "sink7"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %87#5, %83 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %trueResult_20, %falseResult_21 = cond_br %87#4, %51#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %trueResult_22, %falseResult_23 = cond_br %87#0, %54 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i2>
    %trueResult_24, %falseResult_25 = cond_br %87#3, %58#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %falseResult_25 {handshake.name = "sink8"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %87#2, %61 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    %trueResult_28, %falseResult_29 = cond_br %87#1, %result {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <>
    %88 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %89 = constant %88 {handshake.bb = 4 : ui32, handshake.name = "constant17", value = 4 : i32} : <>, <i32>
    %90 = addi %falseResult_27, %89 {handshake.bb = 4 : ui32, handshake.name = "addi10"} : <i32>
    %91:2 = fork [2] %falseResult_19 {handshake.bb = 4 : ui32, handshake.name = "fork19"} : <i32>
    %92 = mux %99#1 [%24#0, %91#1] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %93 = mux %99#2 [%24#1, %90] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %94 = mux %99#3 [%24#2, %91#0] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %95 = mux %99#4 [%trueResult_8, %falseResult_21] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %96 = mux %99#0 [%trueResult_10, %falseResult_23] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i2>, <i2>] to <i2>
    %97:2 = fork [2] %96 {handshake.bb = 5 : ui32, handshake.name = "fork20"} : <i2>
    %98 = buffer %trueResult_12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer28"} : <>
    %result_30, %index_31 = control_merge [%98, %falseResult_29]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %99:5 = fork [5] %index_31 {handshake.bb = 5 : ui32, handshake.name = "fork21"} : <i1>
    %100:3 = fork [3] %result_30 {handshake.bb = 5 : ui32, handshake.name = "fork22"} : <>
    %101 = constant %100#0 {handshake.bb = 5 : ui32, handshake.name = "constant5", value = 0 : i2} : <>, <i2>
    %102 = cmpi ne, %97#1, %101 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i2>
    %103 = buffer %102, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer29"} : <i1>
    %104:7 = fork [7] %103 {handshake.bb = 5 : ui32, handshake.name = "fork23"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %104#1, %93 {handshake.bb = 5 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    sink %falseResult_33 {handshake.name = "sink10"} : <i32>
    %trueResult_34, %falseResult_35 = cond_br %104#2, %94 {handshake.bb = 5 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink11"} : <i32>
    %105 = constant %100#1 {handshake.bb = 5 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %trueResult_36, %falseResult_37 = cond_br %104#6, %105 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i1>
    sink %falseResult_37 {handshake.name = "sink12"} : <i1>
    %106 = extui %trueResult_36 {handshake.bb = 5 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %trueResult_38, %falseResult_39 = cond_br %104#3, %95 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink13"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %104#0, %97#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i2>
    sink %falseResult_41 {handshake.name = "sink14"} : <i2>
    %trueResult_42, %falseResult_43 = cond_br %104#4, %100#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %trueResult_44, %falseResult_45 = cond_br %104#5, %92 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %trueResult_44 {handshake.name = "sink15"} : <i32>
    %107 = mux %122#1 [%trueResult_32, %trueResult_48] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %108 = buffer %107, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer14"} : <i32>
    %109 = buffer %108, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer15"} : <i32>
    %110:2 = fork [2] %109 {handshake.bb = 6 : ui32, handshake.name = "fork24"} : <i32>
    %111 = mux %122#2 [%trueResult_34, %trueResult_50] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %112 = mux %122#3 [%106, %trueResult_52] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %113 = mux %122#4 [%trueResult_38, %trueResult_54] {handshake.bb = 6 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %114 = buffer %113, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer20"} : <i32>
    %115 = buffer %114, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer21"} : <i32>
    %116:2 = fork [2] %115 {handshake.bb = 6 : ui32, handshake.name = "fork25"} : <i32>
    %117 = mux %122#0 [%trueResult_40, %trueResult_56] {handshake.bb = 6 : ui32, handshake.name = "mux15"} : <i1>, [<i2>, <i2>] to <i2>
    %118 = buffer %117, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer22"} : <i2>
    %119 = buffer %118, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer23"} : <i2>
    %120:2 = fork [2] %119 {handshake.bb = 6 : ui32, handshake.name = "fork26"} : <i2>
    %121 = extui %120#1 {handshake.bb = 6 : ui32, handshake.name = "extui5"} : <i2> to <i32>
    %result_46, %index_47 = control_merge [%trueResult_42, %trueResult_58]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %122:5 = fork [5] %index_47 {handshake.bb = 6 : ui32, handshake.name = "fork27"} : <i1>
    %123 = source {handshake.bb = 6 : ui32, handshake.name = "source9"} : <>
    %124 = constant %123 {handshake.bb = 6 : ui32, handshake.name = "constant19", value = 1 : i32} : <>, <i32>
    %125:2 = fork [2] %124 {handshake.bb = 6 : ui32, handshake.name = "fork28"} : <i32>
    %126 = buffer %111, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer16"} : <i32>
    %127 = buffer %126, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer17"} : <i32>
    %128 = addi %127, %110#1 {handshake.bb = 6 : ui32, handshake.name = "addi11"} : <i32>
    %129 = xori %128, %116#1 {handshake.bb = 6 : ui32, handshake.name = "xori4"} : <i32>
    %130 = addi %110#0, %125#1 {handshake.bb = 6 : ui32, handshake.name = "addi12"} : <i32>
    %131 = buffer %112, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer18"} : <i32>
    %132 = buffer %131, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer19"} : <i32>
    %133 = addi %132, %125#0 {handshake.bb = 6 : ui32, handshake.name = "addi13"} : <i32>
    %134:2 = fork [2] %133 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <i32>
    %135 = cmpi ne, %134#1, %121 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %136:6 = fork [6] %135 {handshake.bb = 6 : ui32, handshake.name = "fork30"} : <i1>
    %trueResult_48, %falseResult_49 = cond_br %136#5, %130 {handshake.bb = 6 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %falseResult_49 {handshake.name = "sink16"} : <i32>
    %trueResult_50, %falseResult_51 = cond_br %136#4, %129 {handshake.bb = 6 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    %trueResult_52, %falseResult_53 = cond_br %136#3, %134#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    sink %falseResult_53 {handshake.name = "sink17"} : <i32>
    %trueResult_54, %falseResult_55 = cond_br %136#2, %116#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_55 {handshake.name = "sink18"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %136#0, %120#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i2>
    sink %falseResult_57 {handshake.name = "sink19"} : <i2>
    %137 = buffer %result_46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer24"} : <>
    %138 = buffer %137, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer25"} : <>
    %trueResult_58, %falseResult_59 = cond_br %136#1, %138 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <>
    %139 = mux %index_61 [%6, %falseResult_45, %falseResult_51] {handshake.bb = 7 : ui32, handshake.name = "mux16"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_60, %index_61 = control_merge [%falseResult_3, %falseResult_43, %falseResult_59]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    sink %result_60 {handshake.name = "sink20"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %139, %0#1 : <i32>, <>
  }
}

