module {
  handshake.func @fold64(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["v", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32]}>, resNames = ["out0", "end"]} {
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
    %13:3 = fork [3] %trueResult_0 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i8>
    %14 = extui %13#2 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i8> to <i10>
    %15 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i10} : <>, <i10>
    %16 = trunci %13#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i8> to <i1>
    %17 = constant %20#1 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = true} : <>, <i1>
    %18:3 = fork [3] %trueResult_2 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %20:2 = fork [2] %19 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %22 = addi %14, %15 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i10>
    %23 = andi %16, %17 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %24 = constant %20#0 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 1 : i10} : <>, <i10>
    %25 = cmpi ult, %22, %24 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i10>
    %26:6 = fork [6] %25 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %27 = constant %18#0 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %26#4, %27 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %28 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i1> to <i64>
    %trueResult_8, %falseResult_9 = cond_br %26#1, %trueResult {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i64>
    %29 = constant %18#1 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = -62129658859368977 : i57} : <>, <i57>
    %trueResult_10, %falseResult_11 = cond_br %26#3, %29 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i57>
    sink %falseResult_11 {handshake.name = "sink5"} : <i57>
    %30 = extui %trueResult_10 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i57> to <i64>
    %trueResult_12, %falseResult_13 = cond_br %26#5, %23 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i1>
    %trueResult_14, %falseResult_15 = cond_br %26#2, %18#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %trueResult_16, %falseResult_17 = cond_br %26#0, %13#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i8>
    sink %trueResult_16 {handshake.name = "sink6"} : <i8>
    %31 = extui %falseResult_17 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i8> to <i9>
    %32:2 = fork [2] %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %33 = extui %32#0 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i1> to <i9>
    %34:3 = fork [3] %falseResult_15 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %35 = subi %31, %33 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i9>
    %36 = constant %34#0 {handshake.bb = 2 : ui32, handshake.name = "constant25", value = false} : <>, <i1>
    %37 = extui %36 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %38 = constant %34#1 {handshake.bb = 2 : ui32, handshake.name = "constant26", value = -62129658859368977 : i57} : <>, <i57>
    %39 = extui %38 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i57> to <i64>
    %40 = mux %55#2 [%37, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %41 = mux %55#3 [%falseResult_9, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %42 = buffer %41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i64>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i64>
    %44:5 = fork [5] %43 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i64>
    %45 = mux %55#4 [%39, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %46 = buffer %45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i64>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i64>
    %48:2 = fork [2] %47 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i64>
    %49 = mux %55#1 [%32#1, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i1>, <i1>] to <i1>
    %50 = mux %55#0 [%35, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i9>, <i9>] to <i9>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i9>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i9>
    %53:2 = fork [2] %52 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i9>
    %54 = extsi %53#1 {handshake.bb = 3 : ui32, handshake.name = "extsi0"} : <i9> to <i32>
    %result, %index = control_merge [%34#2, %trueResult_28]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %55:5 = fork [5] %index {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i1>
    %56 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %57 = constant %56 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 2 : i32} : <>, <i32>
    %58 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %59 = constant %58 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 11 : i64} : <>, <i64>
    %60:2 = fork [2] %59 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i64>
    %61 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %62 = constant %61 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 3 : i64} : <>, <i64>
    %63:2 = fork [2] %62 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i64>
    %64 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %65 = constant %64 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 7 : i64} : <>, <i64>
    %66:2 = fork [2] %65 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %67 = shli %48#1, %66#1 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i64>
    %68 = xori %44#4, %67 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i64>
    %69 = addi %48#0, %68 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i64>
    %70:3 = fork [3] %69 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i64>
    %71 = cmpi ult, %70#2, %44#3 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i64>
    %72 = shrui %44#2, %63#1 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i64>
    %73 = addi %70#1, %72 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i64>
    %74 = select %71[%73, %70#0] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %75:2 = fork [2] %74 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i64>
    %76 = shrui %44#1, %60#1 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i64>
    %77 = xori %44#0, %76 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i64>
    %78:5 = fork [5] %77 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i64>
    %79 = shli %75#1, %66#0 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %80 = xori %78#4, %79 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i64>
    %81 = addi %75#0, %80 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i64>
    %82:3 = fork [3] %81 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i64>
    %83 = cmpi ult, %82#2, %78#3 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i64>
    %84 = shrui %78#2, %63#0 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i64>
    %85 = addi %82#1, %84 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i64>
    %86 = select %83[%85, %82#0] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %87 = shrui %78#1, %60#0 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i64>
    %88 = xori %78#0, %87 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i64>
    %89 = addi %40, %57 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %90 = buffer %89, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %91 = buffer %90, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %92:2 = fork [2] %91 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %93 = cmpi ne, %92#1, %54 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %94:6 = fork [6] %93 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %94#5, %92#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %94#4, %88 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i64>
    %trueResult_22, %falseResult_23 = cond_br %94#3, %86 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i64>
    %95:2 = fork [2] %falseResult_23 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i64>
    %96 = buffer %49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i1>
    %97 = buffer %96, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i1>
    %trueResult_24, %falseResult_25 = cond_br %94#1, %97 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i1>
    %trueResult_26, %falseResult_27 = cond_br %94#0, %53#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i9>
    sink %falseResult_27 {handshake.name = "sink9"} : <i9>
    %98 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <>
    %99 = buffer %98, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <>
    %trueResult_28, %falseResult_29 = cond_br %94#2, %99 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <>
    %100 = mux %104#1 [%28, %95#1] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %101 = mux %104#2 [%trueResult_8, %falseResult_21] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i64>, <i64>] to <i64>
    %102 = mux %104#3 [%30, %95#0] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i64>, <i64>] to <i64>
    %103 = mux %104#0 [%trueResult_12, %falseResult_25] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i1>, <i1>] to <i1>
    %result_30, %index_31 = control_merge [%trueResult_14, %falseResult_29]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %104:4 = fork [4] %index_31 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i1>
    %105 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %106 = constant %105 {handshake.bb = 4 : ui32, handshake.name = "constant27", value = false} : <>, <i1>
    %107 = cmpi ne, %103, %106 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i1>
    %108:4 = fork [4] %107 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %108#0, %101 {handshake.bb = 4 : ui32, handshake.name = "cond_br20"} : <i1>, <i64>
    sink %falseResult_33 {handshake.name = "sink10"} : <i64>
    %trueResult_34, %falseResult_35 = cond_br %108#1, %102 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <i64>
    sink %falseResult_35 {handshake.name = "sink11"} : <i64>
    %trueResult_36, %falseResult_37 = cond_br %108#2, %result_30 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %trueResult_38, %falseResult_39 = cond_br %108#3, %100 {handshake.bb = 4 : ui32, handshake.name = "cond_br23"} : <i1>, <i64>
    sink %trueResult_38 {handshake.name = "sink12"} : <i64>
    %109:3 = fork [3] %trueResult_32 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i64>
    %110:2 = fork [2] %trueResult_34 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i64>
    %111 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %112 = constant %111 {handshake.bb = 5 : ui32, handshake.name = "constant22", value = 3 : i64} : <>, <i64>
    %113 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %114 = constant %113 {handshake.bb = 5 : ui32, handshake.name = "constant23", value = 7 : i64} : <>, <i64>
    %115 = shli %110#1, %114 {handshake.bb = 5 : ui32, handshake.name = "shli2"} : <i64>
    %116 = xori %109#2, %115 {handshake.bb = 5 : ui32, handshake.name = "xori4"} : <i64>
    %117 = addi %110#0, %116 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i64>
    %118:3 = fork [3] %117 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i64>
    %119 = cmpi ult, %118#2, %109#1 {handshake.bb = 5 : ui32, handshake.name = "cmpi6"} : <i64>
    %120 = shrui %109#0, %112 {handshake.bb = 5 : ui32, handshake.name = "shrui4"} : <i64>
    %121 = addi %118#1, %120 {handshake.bb = 5 : ui32, handshake.name = "addi7"} : <i64>
    %122 = select %119[%121, %118#0] {handshake.bb = 5 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %123 = mux %index_41 [%12, %falseResult_39, %122] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i2>, [<i64>, <i64>, <i64>] to <i64>
    %124:2 = fork [2] %123 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <i64>
    %result_40, %index_41 = control_merge [%falseResult_3, %falseResult_37, %trueResult_36]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    sink %result_40 {handshake.name = "sink14"} : <>
    %125 = source {handshake.bb = 6 : ui32, handshake.name = "source11"} : <>
    %126 = constant %125 {handshake.bb = 6 : ui32, handshake.name = "constant24", value = 32 : i64} : <>, <i64>
    %127 = shrui %124#1, %126 {handshake.bb = 6 : ui32, handshake.name = "shrui5"} : <i64>
    %128 = xori %124#0, %127 {handshake.bb = 6 : ui32, handshake.name = "xori5"} : <i64>
    %129 = trunci %128 {handshake.bb = 6 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %129, %0#1 : <i32>, <>
  }
}

