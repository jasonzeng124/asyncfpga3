module {
  handshake.func @fold64(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["v", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [5 : ui32]}>, resNames = ["out0", "end"]} {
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
    %trueResult, %falseResult = cond_br %10#1, %1#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i64>
    sink %falseResult {handshake.name = "sink0"} : <i64>
    %trueResult_0, %falseResult_1 = cond_br %10#0, %7#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i8>
    sink %falseResult_1 {handshake.name = "sink1"} : <i8>
    %trueResult_2, %falseResult_3 = cond_br %10#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %11 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant5", value = -62129658859368977 : i57} : <>, <i57>
    %trueResult_4, %falseResult_5 = cond_br %10#3, %11 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <i57>
    sink %trueResult_4 {handshake.name = "sink2"} : <i57>
    %12 = extui %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i57> to <i64>
    %13:3 = fork [3] %trueResult_0 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i8>
    %14 = extui %13#2 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i8> to <i10>
    %15 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i10} : <>, <i10>
    %16 = trunci %13#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i8> to <i2>
    %17 = constant %20#1 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = -1 : i2} : <>, <i2>
    %18:3 = fork [3] %trueResult_2 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %20:2 = fork [2] %19 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %22 = addi %14, %15 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i10>
    %23 = andi %16, %17 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i2>
    %24 = constant %20#0 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 3 : i10} : <>, <i10>
    %25 = cmpi ult, %22, %24 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i10>
    %26:6 = fork [6] %25 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %27 = constant %18#0 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %26#4, %27 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %28 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i1> to <i64>
    %trueResult_8, %falseResult_9 = cond_br %26#1, %trueResult {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i64>
    %29 = constant %18#1 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = -62129658859368977 : i57} : <>, <i57>
    %trueResult_10, %falseResult_11 = cond_br %26#3, %29 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i57>
    sink %falseResult_11 {handshake.name = "sink5"} : <i57>
    %30 = extui %trueResult_10 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i57> to <i64>
    %trueResult_12, %falseResult_13 = cond_br %26#5, %23 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i2>
    %trueResult_14, %falseResult_15 = cond_br %26#2, %18#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %trueResult_16, %falseResult_17 = cond_br %26#0, %13#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i8>
    sink %trueResult_16 {handshake.name = "sink6"} : <i8>
    %31 = extui %falseResult_17 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i8> to <i9>
    %32:2 = fork [2] %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i2>
    %33 = extui %32#0 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i2> to <i9>
    %34:3 = fork [3] %falseResult_15 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %35 = subi %31, %33 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i9>
    %36 = constant %34#0 {handshake.bb = 2 : ui32, handshake.name = "constant11", value = false} : <>, <i1>
    %37 = extui %36 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %38 = constant %34#1 {handshake.bb = 2 : ui32, handshake.name = "constant28", value = -62129658859368977 : i57} : <>, <i57>
    %39 = extui %38 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i57> to <i64>
    %40 = buffer %trueResult_18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i32>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i32>
    %42 = mux %61#2 [%37, %41] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %43 = buffer %trueResult_20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i64>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i64>
    %45 = mux %61#3 [%falseResult_9, %44] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %46:5 = fork [5] %45 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i64>
    %47 = buffer %trueResult_22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i64>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i64>
    %49 = mux %61#4 [%39, %48] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %50:2 = fork [2] %49 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i64>
    %51 = buffer %trueResult_24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i2>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i2>
    %53 = mux %61#1 [%32#1, %52] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i2>, <i2>] to <i2>
    %54 = buffer %trueResult_26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i9>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i9>
    %56 = mux %61#0 [%35, %55] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i9>, <i9>] to <i9>
    %57:2 = fork [2] %56 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i9>
    %58 = extsi %57#1 {handshake.bb = 3 : ui32, handshake.name = "extsi0"} : <i9> to <i32>
    %59 = buffer %trueResult_28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <>
    %result, %index = control_merge [%34#2, %60]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %61:5 = fork [5] %index {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i1>
    %62 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %63 = constant %62 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 4 : i32} : <>, <i32>
    %64 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %65 = constant %64 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 11 : i64} : <>, <i64>
    %66:4 = fork [4] %65 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i64>
    %67 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %68 = constant %67 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 3 : i64} : <>, <i64>
    %69:4 = fork [4] %68 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i64>
    %70 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %71 = constant %70 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 7 : i64} : <>, <i64>
    %72:4 = fork [4] %71 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %73 = shli %50#1, %72#3 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i64>
    %74 = xori %46#4, %73 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i64>
    %75 = addi %50#0, %74 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i64>
    %76:3 = fork [3] %75 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i64>
    %77 = cmpi ult, %76#2, %46#3 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i64>
    %78 = shrui %46#2, %69#3 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i64>
    %79 = addi %76#1, %78 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i64>
    %80 = select %77[%79, %76#0] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %81:2 = fork [2] %80 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i64>
    %82 = shrui %46#1, %66#3 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i64>
    %83 = xori %46#0, %82 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i64>
    %84:5 = fork [5] %83 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i64>
    %85 = shli %81#1, %72#2 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %86 = xori %84#4, %85 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i64>
    %87 = addi %81#0, %86 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i64>
    %88:3 = fork [3] %87 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i64>
    %89 = cmpi ult, %88#2, %84#3 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i64>
    %90 = shrui %84#2, %69#2 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i64>
    %91 = addi %88#1, %90 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i64>
    %92 = select %89[%91, %88#0] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %93:2 = fork [2] %92 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i64>
    %94 = shrui %84#1, %66#2 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i64>
    %95 = xori %84#0, %94 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i64>
    %96:5 = fork [5] %95 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i64>
    %97 = shli %93#1, %72#1 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %98 = xori %96#4, %97 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i64>
    %99 = addi %93#0, %98 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i64>
    %100:3 = fork [3] %99 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i64>
    %101 = cmpi ult, %100#2, %96#3 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i64>
    %102 = shrui %96#2, %69#1 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i64>
    %103 = addi %100#1, %102 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i64>
    %104 = select %101[%103, %100#0] {handshake.bb = 3 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %105:2 = fork [2] %104 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i64>
    %106 = shrui %96#1, %66#1 {handshake.bb = 3 : ui32, handshake.name = "shrui5"} : <i64>
    %107 = xori %96#0, %106 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i64>
    %108:5 = fork [5] %107 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i64>
    %109 = shli %105#1, %72#0 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i64>
    %110 = xori %108#4, %109 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i64>
    %111 = addi %105#0, %110 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i64>
    %112:3 = fork [3] %111 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i64>
    %113 = cmpi ult, %112#2, %108#3 {handshake.bb = 3 : ui32, handshake.name = "cmpi5"} : <i64>
    %114 = shrui %108#2, %69#0 {handshake.bb = 3 : ui32, handshake.name = "shrui6"} : <i64>
    %115 = addi %112#1, %114 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i64>
    %116 = select %113[%115, %112#0] {handshake.bb = 3 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %117 = shrui %108#1, %66#0 {handshake.bb = 3 : ui32, handshake.name = "shrui7"} : <i64>
    %118 = xori %108#0, %117 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i64>
    %119 = addi %42, %63 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %120:2 = fork [2] %119 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %121 = cmpi ne, %120#1, %58 {handshake.bb = 3 : ui32, handshake.name = "cmpi6"} : <i32>
    %122:6 = fork [6] %121 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %122#5, %120#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %122#4, %118 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i64>
    %trueResult_22, %falseResult_23 = cond_br %122#3, %116 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i64>
    %123:2 = fork [2] %falseResult_23 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i64>
    %trueResult_24, %falseResult_25 = cond_br %122#1, %53 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i2>
    %trueResult_26, %falseResult_27 = cond_br %122#0, %57#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i9>
    sink %falseResult_27 {handshake.name = "sink9"} : <i9>
    %trueResult_28, %falseResult_29 = cond_br %122#2, %result {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <>
    %124 = mux %129#1 [%28, %123#1] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %125 = mux %129#2 [%trueResult_8, %falseResult_21] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i64>, <i64>] to <i64>
    %126 = mux %129#3 [%30, %123#0] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i64>, <i64>] to <i64>
    %127 = mux %129#0 [%trueResult_12, %falseResult_25] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i2>, <i2>] to <i2>
    %128:2 = fork [2] %127 {handshake.bb = 4 : ui32, handshake.name = "fork30"} : <i2>
    %result_30, %index_31 = control_merge [%trueResult_14, %falseResult_29]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %129:4 = fork [4] %index_31 {handshake.bb = 4 : ui32, handshake.name = "fork31"} : <i1>
    %130:3 = fork [3] %result_30 {handshake.bb = 4 : ui32, handshake.name = "fork32"} : <>
    %131 = constant %130#0 {handshake.bb = 4 : ui32, handshake.name = "constant29", value = 0 : i2} : <>, <i2>
    %132 = cmpi ne, %128#1, %131 {handshake.bb = 4 : ui32, handshake.name = "cmpi7"} : <i2>
    %133:6 = fork [6] %132 {handshake.bb = 4 : ui32, handshake.name = "fork33"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %133#1, %125 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <i64>
    sink %falseResult_33 {handshake.name = "sink10"} : <i64>
    %trueResult_34, %falseResult_35 = cond_br %133#2, %126 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i64>
    sink %falseResult_35 {handshake.name = "sink11"} : <i64>
    %134 = constant %130#1 {handshake.bb = 4 : ui32, handshake.name = "constant30", value = false} : <>, <i1>
    %trueResult_36, %falseResult_37 = cond_br %133#5, %134 {handshake.bb = 4 : ui32, handshake.name = "cond_br23"} : <i1>, <i1>
    sink %falseResult_37 {handshake.name = "sink12"} : <i1>
    %135 = extui %trueResult_36 {handshake.bb = 4 : ui32, handshake.name = "extui8"} : <i1> to <i32>
    %trueResult_38, %falseResult_39 = cond_br %133#0, %128#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br24"} : <i1>, <i2>
    sink %falseResult_39 {handshake.name = "sink13"} : <i2>
    %trueResult_40, %falseResult_41 = cond_br %133#3, %130#2 {handshake.bb = 4 : ui32, handshake.name = "cond_br25"} : <i1>, <>
    %trueResult_42, %falseResult_43 = cond_br %133#4, %124 {handshake.bb = 4 : ui32, handshake.name = "cond_br26"} : <i1>, <i64>
    sink %trueResult_42 {handshake.name = "sink14"} : <i64>
    %136 = mux %146#1 [%trueResult_32, %trueResult_46] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i64>, <i64>] to <i64>
    %137:5 = fork [5] %136 {handshake.bb = 5 : ui32, handshake.name = "fork34"} : <i64>
    %138 = mux %146#2 [%trueResult_34, %trueResult_48] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i64>, <i64>] to <i64>
    %139:2 = fork [2] %138 {handshake.bb = 5 : ui32, handshake.name = "fork35"} : <i64>
    %140 = mux %146#3 [%135, %trueResult_50] {handshake.bb = 5 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %141 = mux %146#0 [%trueResult_38, %trueResult_52] {handshake.bb = 5 : ui32, handshake.name = "mux12"} : <i1>, [<i2>, <i2>] to <i2>
    %142 = buffer %141, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer14"} : <i2>
    %143 = buffer %142, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer15"} : <i2>
    %144:2 = fork [2] %143 {handshake.bb = 5 : ui32, handshake.name = "fork36"} : <i2>
    %145 = extui %144#1 {handshake.bb = 5 : ui32, handshake.name = "extui9"} : <i2> to <i32>
    %result_44, %index_45 = control_merge [%trueResult_40, %trueResult_54]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %146:4 = fork [4] %index_45 {handshake.bb = 5 : ui32, handshake.name = "fork37"} : <i1>
    %147 = source {handshake.bb = 5 : ui32, handshake.name = "source8"} : <>
    %148 = constant %147 {handshake.bb = 5 : ui32, handshake.name = "constant23", value = 1 : i32} : <>, <i32>
    %149 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %150 = constant %149 {handshake.bb = 5 : ui32, handshake.name = "constant24", value = 11 : i64} : <>, <i64>
    %151 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %152 = constant %151 {handshake.bb = 5 : ui32, handshake.name = "constant25", value = 3 : i64} : <>, <i64>
    %153 = source {handshake.bb = 5 : ui32, handshake.name = "source11"} : <>
    %154 = constant %153 {handshake.bb = 5 : ui32, handshake.name = "constant26", value = 7 : i64} : <>, <i64>
    %155 = shli %139#1, %154 {handshake.bb = 5 : ui32, handshake.name = "shli4"} : <i64>
    %156 = xori %137#4, %155 {handshake.bb = 5 : ui32, handshake.name = "xori8"} : <i64>
    %157 = addi %139#0, %156 {handshake.bb = 5 : ui32, handshake.name = "addi10"} : <i64>
    %158:3 = fork [3] %157 {handshake.bb = 5 : ui32, handshake.name = "fork38"} : <i64>
    %159 = cmpi ult, %158#2, %137#3 {handshake.bb = 5 : ui32, handshake.name = "cmpi8"} : <i64>
    %160 = shrui %137#2, %152 {handshake.bb = 5 : ui32, handshake.name = "shrui8"} : <i64>
    %161 = addi %158#1, %160 {handshake.bb = 5 : ui32, handshake.name = "addi11"} : <i64>
    %162 = select %159[%161, %158#0] {handshake.bb = 5 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %163 = shrui %137#1, %150 {handshake.bb = 5 : ui32, handshake.name = "shrui9"} : <i64>
    %164 = xori %137#0, %163 {handshake.bb = 5 : ui32, handshake.name = "xori9"} : <i64>
    %165 = buffer %140, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer12"} : <i32>
    %166 = buffer %165, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer13"} : <i32>
    %167 = addi %166, %148 {handshake.bb = 5 : ui32, handshake.name = "addi12"} : <i32>
    %168:2 = fork [2] %167 {handshake.bb = 5 : ui32, handshake.name = "fork39"} : <i32>
    %169 = cmpi ne, %168#1, %145 {handshake.bb = 5 : ui32, handshake.name = "cmpi9"} : <i32>
    %170:5 = fork [5] %169 {handshake.bb = 5 : ui32, handshake.name = "fork40"} : <i1>
    %171 = buffer %164, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer20"} : <i64>
    %172 = buffer %171, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer21"} : <i64>
    %trueResult_46, %falseResult_47 = cond_br %170#4, %172 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i64>
    sink %falseResult_47 {handshake.name = "sink15"} : <i64>
    %173 = buffer %162, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer18"} : <i64>
    %174 = buffer %173, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer19"} : <i64>
    %trueResult_48, %falseResult_49 = cond_br %170#3, %174 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i64>
    %trueResult_50, %falseResult_51 = cond_br %170#2, %168#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink16"} : <i32>
    %trueResult_52, %falseResult_53 = cond_br %170#0, %144#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br30"} : <i1>, <i2>
    sink %falseResult_53 {handshake.name = "sink17"} : <i2>
    %175 = buffer %result_44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer16"} : <>
    %176 = buffer %175, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer17"} : <>
    %trueResult_54, %falseResult_55 = cond_br %170#1, %176 {handshake.bb = 5 : ui32, handshake.name = "cond_br31"} : <i1>, <>
    %177 = mux %index_57 [%12, %falseResult_43, %falseResult_49] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i2>, [<i64>, <i64>, <i64>] to <i64>
    %178:2 = fork [2] %177 {handshake.bb = 6 : ui32, handshake.name = "fork41"} : <i64>
    %result_56, %index_57 = control_merge [%falseResult_3, %falseResult_41, %falseResult_55]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    sink %result_56 {handshake.name = "sink18"} : <>
    %179 = source {handshake.bb = 6 : ui32, handshake.name = "source12"} : <>
    %180 = constant %179 {handshake.bb = 6 : ui32, handshake.name = "constant27", value = 32 : i64} : <>, <i64>
    %181 = shrui %178#1, %180 {handshake.bb = 6 : ui32, handshake.name = "shrui10"} : <i64>
    %182 = xori %178#0, %181 {handshake.bb = 6 : ui32, handshake.name = "xori10"} : <i64>
    %183 = trunci %182 {handshake.bb = 6 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %183, %0#1 : <i32>, <>
  }
}

