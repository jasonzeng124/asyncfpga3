module {
  handshake.func @fold64(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["v", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i64>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = source {handshake.bb = 0 : ui32, handshake.name = "source1"} : <>
    %4 = trunci %1#0 {handshake.bb = 0 : ui32, handshake.name = "trunci2"} : <i64> to <i8>
    %5 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = -1 : i8} : <>, <i8>
    %6 = andi %4, %5 {handshake.bb = 0 : ui32, handshake.name = "andi0"} : <i8>
    %7:2 = fork [2] %6 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i8>
    %8 = constant %3 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = 0 : i8} : <>, <i8>
    %9 = cmpi ugt, %7#1, %8 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i8>
    %10:4 = fork [4] %9 {handshake.bb = 0 : ui32, handshake.name = "fork3"} : <i1>
    %trueResult, %falseResult = cond_br %10#1, %1#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i64>
    sink %falseResult {handshake.name = "sink0"} : <i64>
    %trueResult_0, %falseResult_1 = cond_br %10#0, %7#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i8>
    sink %falseResult_1 {handshake.name = "sink1"} : <i8>
    %trueResult_2, %falseResult_3 = cond_br %10#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %11 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant5", value = -62129658859368977 : i57} : <>, <i57>
    %trueResult_4, %falseResult_5 = cond_br %10#3, %11 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <i57>
    sink %trueResult_4 {handshake.name = "sink2"} : <i57>
    %12 = extui %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i57> to <i64>
    %13 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i8>
    %14:3 = fork [3] %13 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i8>
    %15 = extui %14#2 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i8> to <i10>
    %16 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i10} : <>, <i10>
    %17 = trunci %14#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i8> to <i1>
    %18 = constant %21#1 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = true} : <>, <i1>
    %19:3 = fork [3] %trueResult_2 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %21:2 = fork [2] %20 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %23 = addi %15, %16 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i10>
    %24 = andi %17, %18 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %25 = constant %21#0 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 1 : i10} : <>, <i10>
    %26 = cmpi ult, %23, %25 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i10>
    %27:6 = fork [6] %26 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %28 = constant %19#0 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %27#4, %28 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %29 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i1> to <i64>
    %trueResult_8, %falseResult_9 = cond_br %27#1, %trueResult {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i64>
    %30 = constant %19#1 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = -62129658859368977 : i57} : <>, <i57>
    %trueResult_10, %falseResult_11 = cond_br %27#3, %30 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i57>
    sink %falseResult_11 {handshake.name = "sink5"} : <i57>
    %31 = extui %trueResult_10 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i57> to <i64>
    %trueResult_12, %falseResult_13 = cond_br %27#5, %24 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i1>
    %trueResult_14, %falseResult_15 = cond_br %27#2, %19#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %trueResult_16, %falseResult_17 = cond_br %27#0, %14#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i8>
    sink %trueResult_16 {handshake.name = "sink6"} : <i8>
    %32 = extui %falseResult_17 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i8> to <i9>
    %33:2 = fork [2] %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %34 = extui %33#0 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i1> to <i9>
    %35:3 = fork [3] %falseResult_15 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %36 = subi %32, %34 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i9>
    %37 = constant %35#0 {handshake.bb = 2 : ui32, handshake.name = "constant25", value = false} : <>, <i1>
    %38 = extui %37 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %39 = constant %35#1 {handshake.bb = 2 : ui32, handshake.name = "constant26", value = -62129658859368977 : i57} : <>, <i57>
    %40 = extui %39 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i57> to <i64>
    %41 = mux %56#2 [%38, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %42 = mux %56#3 [%falseResult_9, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i64>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i64>
    %45:5 = fork [5] %44 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i64>
    %46 = mux %56#4 [%40, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i64>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i64>
    %49:2 = fork [2] %48 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i64>
    %50 = mux %56#1 [%33#1, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i1>, <i1>] to <i1>
    %51 = mux %56#0 [%36, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i9>, <i9>] to <i9>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i9>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i9>
    %54:2 = fork [2] %53 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i9>
    %55 = extsi %54#1 {handshake.bb = 3 : ui32, handshake.name = "extsi0"} : <i9> to <i32>
    %result, %index = control_merge [%35#2, %trueResult_28]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %56:5 = fork [5] %index {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i1>
    %57 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %58 = constant %57 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 2 : i32} : <>, <i32>
    %59 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %60 = constant %59 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 11 : i64} : <>, <i64>
    %61:2 = fork [2] %60 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i64>
    %62 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %63 = constant %62 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 3 : i64} : <>, <i64>
    %64:2 = fork [2] %63 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i64>
    %65 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %66 = constant %65 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 7 : i64} : <>, <i64>
    %67:2 = fork [2] %66 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %68 = shli %49#1, %67#1 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i64>
    %69 = xori %45#4, %68 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i64>
    %70 = addi %49#0, %69 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i64>
    %71:3 = fork [3] %70 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i64>
    %72 = cmpi ult, %71#2, %45#3 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i64>
    %73 = shrui %45#2, %64#1 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i64>
    %74 = addi %71#1, %73 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i64>
    %75 = select %72[%74, %71#0] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %76:2 = fork [2] %75 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i64>
    %77 = shrui %45#1, %61#1 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i64>
    %78 = xori %45#0, %77 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i64>
    %79:5 = fork [5] %78 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i64>
    %80 = shli %76#1, %67#0 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %81 = xori %79#4, %80 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i64>
    %82 = addi %76#0, %81 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i64>
    %83:3 = fork [3] %82 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i64>
    %84 = cmpi ult, %83#2, %79#3 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i64>
    %85 = shrui %79#2, %64#0 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i64>
    %86 = addi %83#1, %85 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i64>
    %87 = select %84[%86, %83#0] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %88 = shrui %79#1, %61#0 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i64>
    %89 = xori %79#0, %88 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i64>
    %90 = buffer %41, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i32>
    %91 = addi %90, %58 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %92 = buffer %91, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %93:2 = fork [2] %92 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %94 = cmpi ne, %93#1, %55 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %95:6 = fork [6] %94 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %95#5, %93#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %95#4, %89 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i64>
    %trueResult_22, %falseResult_23 = cond_br %95#3, %87 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i64>
    %96 = buffer %falseResult_23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i64>
    %97:2 = fork [2] %96 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i64>
    %98 = buffer %50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i1>
    %99 = buffer %98, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i1>
    %trueResult_24, %falseResult_25 = cond_br %95#1, %99 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i1>
    %trueResult_26, %falseResult_27 = cond_br %95#0, %54#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i9>
    sink %falseResult_27 {handshake.name = "sink9"} : <i9>
    %100 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <>
    %trueResult_28, %falseResult_29 = cond_br %95#2, %100 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <>
    %101 = mux %105#1 [%29, %97#1] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %102 = mux %105#2 [%trueResult_8, %falseResult_21] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i64>, <i64>] to <i64>
    %103 = mux %105#3 [%31, %97#0] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i64>, <i64>] to <i64>
    %104 = mux %105#0 [%trueResult_12, %falseResult_25] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i1>, <i1>] to <i1>
    %result_30, %index_31 = control_merge [%trueResult_14, %falseResult_29]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %105:4 = fork [4] %index_31 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i1>
    %106 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %107 = constant %106 {handshake.bb = 4 : ui32, handshake.name = "constant27", value = false} : <>, <i1>
    %108 = cmpi ne, %104, %107 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i1>
    %109:4 = fork [4] %108 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %109#0, %102 {handshake.bb = 4 : ui32, handshake.name = "cond_br20"} : <i1>, <i64>
    sink %falseResult_33 {handshake.name = "sink10"} : <i64>
    %trueResult_34, %falseResult_35 = cond_br %109#1, %103 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <i64>
    sink %falseResult_35 {handshake.name = "sink11"} : <i64>
    %trueResult_36, %falseResult_37 = cond_br %109#2, %result_30 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %trueResult_38, %falseResult_39 = cond_br %109#3, %101 {handshake.bb = 4 : ui32, handshake.name = "cond_br23"} : <i1>, <i64>
    sink %trueResult_38 {handshake.name = "sink12"} : <i64>
    %110:3 = fork [3] %trueResult_32 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i64>
    %111:2 = fork [2] %trueResult_34 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i64>
    %112 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %113 = constant %112 {handshake.bb = 5 : ui32, handshake.name = "constant22", value = 3 : i64} : <>, <i64>
    %114 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %115 = constant %114 {handshake.bb = 5 : ui32, handshake.name = "constant23", value = 7 : i64} : <>, <i64>
    %116 = shli %111#1, %115 {handshake.bb = 5 : ui32, handshake.name = "shli2"} : <i64>
    %117 = xori %110#2, %116 {handshake.bb = 5 : ui32, handshake.name = "xori4"} : <i64>
    %118 = addi %111#0, %117 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i64>
    %119:3 = fork [3] %118 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i64>
    %120 = cmpi ult, %119#2, %110#1 {handshake.bb = 5 : ui32, handshake.name = "cmpi6"} : <i64>
    %121 = shrui %110#0, %113 {handshake.bb = 5 : ui32, handshake.name = "shrui4"} : <i64>
    %122 = addi %119#1, %121 {handshake.bb = 5 : ui32, handshake.name = "addi7"} : <i64>
    %123 = select %120[%122, %119#0] {handshake.bb = 5 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %124 = mux %index_41 [%12, %falseResult_39, %123] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i2>, [<i64>, <i64>, <i64>] to <i64>
    %125:2 = fork [2] %124 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <i64>
    %result_40, %index_41 = control_merge [%falseResult_3, %falseResult_37, %trueResult_36]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    sink %result_40 {handshake.name = "sink14"} : <>
    %126 = source {handshake.bb = 6 : ui32, handshake.name = "source11"} : <>
    %127 = constant %126 {handshake.bb = 6 : ui32, handshake.name = "constant24", value = 32 : i64} : <>, <i64>
    %128 = shrui %125#1, %127 {handshake.bb = 6 : ui32, handshake.name = "shrui5"} : <i64>
    %129 = xori %125#0, %128 {handshake.bb = 6 : ui32, handshake.name = "xori5"} : <i64>
    %130 = trunci %129 {handshake.bb = 6 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %130, %0#1 : <i32>, <>
  }
}

