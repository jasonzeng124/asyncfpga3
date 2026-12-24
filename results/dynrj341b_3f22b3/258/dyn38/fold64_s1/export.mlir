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
    %40 = mux %55#2 [%37, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %41 = mux %55#3 [%falseResult_9, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %42 = buffer %41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i64>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i64>
    %44:5 = fork [5] %43 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i64>
    %45 = mux %55#4 [%39, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %46 = buffer %45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i64>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i64>
    %48:2 = fork [2] %47 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i64>
    %49 = mux %55#1 [%32#1, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i2>, <i2>] to <i2>
    %50 = mux %55#0 [%35, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i9>, <i9>] to <i9>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i9>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i9>
    %53:2 = fork [2] %52 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i9>
    %54 = extsi %53#1 {handshake.bb = 3 : ui32, handshake.name = "extsi0"} : <i9> to <i32>
    %result, %index = control_merge [%34#2, %trueResult_28]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %55:5 = fork [5] %index {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i1>
    %56 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %57 = constant %56 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 4 : i32} : <>, <i32>
    %58 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %59 = constant %58 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 11 : i64} : <>, <i64>
    %60:4 = fork [4] %59 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i64>
    %61 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %62 = constant %61 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 3 : i64} : <>, <i64>
    %63:4 = fork [4] %62 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i64>
    %64 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %65 = constant %64 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 7 : i64} : <>, <i64>
    %66:4 = fork [4] %65 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %67 = shli %48#1, %66#3 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i64>
    %68 = xori %44#4, %67 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i64>
    %69 = addi %48#0, %68 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i64>
    %70:3 = fork [3] %69 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i64>
    %71 = cmpi ult, %70#2, %44#3 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i64>
    %72 = shrui %44#2, %63#3 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i64>
    %73 = addi %70#1, %72 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i64>
    %74 = select %71[%73, %70#0] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %75:2 = fork [2] %74 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i64>
    %76 = shrui %44#1, %60#3 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i64>
    %77 = xori %44#0, %76 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i64>
    %78:5 = fork [5] %77 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i64>
    %79 = shli %75#1, %66#2 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %80 = xori %78#4, %79 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i64>
    %81 = addi %75#0, %80 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i64>
    %82:3 = fork [3] %81 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i64>
    %83 = cmpi ult, %82#2, %78#3 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i64>
    %84 = shrui %78#2, %63#2 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i64>
    %85 = addi %82#1, %84 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i64>
    %86 = select %83[%85, %82#0] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %87 = buffer %86, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i64>
    %88:2 = fork [2] %87 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i64>
    %89 = shrui %78#1, %60#2 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i64>
    %90 = xori %78#0, %89 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i64>
    %91:5 = fork [5] %90 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i64>
    %92 = shli %88#1, %66#1 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %93 = xori %91#4, %92 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i64>
    %94 = addi %88#0, %93 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i64>
    %95:3 = fork [3] %94 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i64>
    %96 = cmpi ult, %95#2, %91#3 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i64>
    %97 = shrui %91#2, %63#1 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i64>
    %98 = addi %95#1, %97 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i64>
    %99 = select %96[%98, %95#0] {handshake.bb = 3 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %100:2 = fork [2] %99 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i64>
    %101 = shrui %91#1, %60#1 {handshake.bb = 3 : ui32, handshake.name = "shrui5"} : <i64>
    %102 = xori %91#0, %101 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i64>
    %103:5 = fork [5] %102 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i64>
    %104 = shli %100#1, %66#0 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i64>
    %105 = xori %103#4, %104 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i64>
    %106 = addi %100#0, %105 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i64>
    %107:3 = fork [3] %106 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i64>
    %108 = cmpi ult, %107#2, %103#3 {handshake.bb = 3 : ui32, handshake.name = "cmpi5"} : <i64>
    %109 = shrui %103#2, %63#0 {handshake.bb = 3 : ui32, handshake.name = "shrui6"} : <i64>
    %110 = addi %107#1, %109 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i64>
    %111 = select %108[%110, %107#0] {handshake.bb = 3 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %112 = shrui %103#1, %60#0 {handshake.bb = 3 : ui32, handshake.name = "shrui7"} : <i64>
    %113 = xori %103#0, %112 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i64>
    %114 = addi %40, %57 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %115 = buffer %114, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %116 = buffer %115, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %117:2 = fork [2] %116 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %118 = cmpi ne, %117#1, %54 {handshake.bb = 3 : ui32, handshake.name = "cmpi6"} : <i32>
    %119:6 = fork [6] %118 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %119#5, %117#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %119#4, %113 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i64>
    %trueResult_22, %falseResult_23 = cond_br %119#3, %111 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i64>
    %120:2 = fork [2] %falseResult_23 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i64>
    %121 = buffer %49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i2>
    %122 = buffer %121, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i2>
    %trueResult_24, %falseResult_25 = cond_br %119#1, %122 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i2>
    %trueResult_26, %falseResult_27 = cond_br %119#0, %53#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i9>
    sink %falseResult_27 {handshake.name = "sink9"} : <i9>
    %123 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <>
    %124 = buffer %123, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <>
    %trueResult_28, %falseResult_29 = cond_br %119#2, %124 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <>
    %125 = mux %130#1 [%28, %120#1] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %126 = mux %130#2 [%trueResult_8, %falseResult_21] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i64>, <i64>] to <i64>
    %127 = mux %130#3 [%30, %120#0] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i64>, <i64>] to <i64>
    %128 = mux %130#0 [%trueResult_12, %falseResult_25] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i2>, <i2>] to <i2>
    %129:2 = fork [2] %128 {handshake.bb = 4 : ui32, handshake.name = "fork30"} : <i2>
    %result_30, %index_31 = control_merge [%trueResult_14, %falseResult_29]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %130:4 = fork [4] %index_31 {handshake.bb = 4 : ui32, handshake.name = "fork31"} : <i1>
    %131:3 = fork [3] %result_30 {handshake.bb = 4 : ui32, handshake.name = "fork32"} : <>
    %132 = constant %131#0 {handshake.bb = 4 : ui32, handshake.name = "constant29", value = 0 : i2} : <>, <i2>
    %133 = cmpi ne, %129#1, %132 {handshake.bb = 4 : ui32, handshake.name = "cmpi7"} : <i2>
    %134:6 = fork [6] %133 {handshake.bb = 4 : ui32, handshake.name = "fork33"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %134#1, %126 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <i64>
    sink %falseResult_33 {handshake.name = "sink10"} : <i64>
    %trueResult_34, %falseResult_35 = cond_br %134#2, %127 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i64>
    sink %falseResult_35 {handshake.name = "sink11"} : <i64>
    %135 = constant %131#1 {handshake.bb = 4 : ui32, handshake.name = "constant30", value = false} : <>, <i1>
    %trueResult_36, %falseResult_37 = cond_br %134#5, %135 {handshake.bb = 4 : ui32, handshake.name = "cond_br23"} : <i1>, <i1>
    sink %falseResult_37 {handshake.name = "sink12"} : <i1>
    %136 = extui %trueResult_36 {handshake.bb = 4 : ui32, handshake.name = "extui8"} : <i1> to <i32>
    %trueResult_38, %falseResult_39 = cond_br %134#0, %129#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br24"} : <i1>, <i2>
    sink %falseResult_39 {handshake.name = "sink13"} : <i2>
    %trueResult_40, %falseResult_41 = cond_br %134#3, %131#2 {handshake.bb = 4 : ui32, handshake.name = "cond_br25"} : <i1>, <>
    %trueResult_42, %falseResult_43 = cond_br %134#4, %125 {handshake.bb = 4 : ui32, handshake.name = "cond_br26"} : <i1>, <i64>
    sink %trueResult_42 {handshake.name = "sink14"} : <i64>
    %137 = mux %151#1 [%trueResult_32, %trueResult_46] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i64>, <i64>] to <i64>
    %138 = buffer %137, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer13"} : <i64>
    %139 = buffer %138, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer14"} : <i64>
    %140:5 = fork [5] %139 {handshake.bb = 5 : ui32, handshake.name = "fork34"} : <i64>
    %141 = mux %151#2 [%trueResult_34, %trueResult_48] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i64>, <i64>] to <i64>
    %142 = buffer %141, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer15"} : <i64>
    %143 = buffer %142, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer16"} : <i64>
    %144:2 = fork [2] %143 {handshake.bb = 5 : ui32, handshake.name = "fork35"} : <i64>
    %145 = mux %151#3 [%136, %trueResult_50] {handshake.bb = 5 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %146 = mux %151#0 [%trueResult_38, %trueResult_52] {handshake.bb = 5 : ui32, handshake.name = "mux12"} : <i1>, [<i2>, <i2>] to <i2>
    %147 = buffer %146, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer17"} : <i2>
    %148 = buffer %147, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer18"} : <i2>
    %149:2 = fork [2] %148 {handshake.bb = 5 : ui32, handshake.name = "fork36"} : <i2>
    %150 = extui %149#1 {handshake.bb = 5 : ui32, handshake.name = "extui9"} : <i2> to <i32>
    %result_44, %index_45 = control_merge [%trueResult_40, %trueResult_54]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %151:4 = fork [4] %index_45 {handshake.bb = 5 : ui32, handshake.name = "fork37"} : <i1>
    %152 = source {handshake.bb = 5 : ui32, handshake.name = "source8"} : <>
    %153 = constant %152 {handshake.bb = 5 : ui32, handshake.name = "constant23", value = 1 : i32} : <>, <i32>
    %154 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %155 = constant %154 {handshake.bb = 5 : ui32, handshake.name = "constant24", value = 11 : i64} : <>, <i64>
    %156 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %157 = constant %156 {handshake.bb = 5 : ui32, handshake.name = "constant25", value = 3 : i64} : <>, <i64>
    %158 = source {handshake.bb = 5 : ui32, handshake.name = "source11"} : <>
    %159 = constant %158 {handshake.bb = 5 : ui32, handshake.name = "constant26", value = 7 : i64} : <>, <i64>
    %160 = shli %144#1, %159 {handshake.bb = 5 : ui32, handshake.name = "shli4"} : <i64>
    %161 = xori %140#4, %160 {handshake.bb = 5 : ui32, handshake.name = "xori8"} : <i64>
    %162 = addi %144#0, %161 {handshake.bb = 5 : ui32, handshake.name = "addi10"} : <i64>
    %163:3 = fork [3] %162 {handshake.bb = 5 : ui32, handshake.name = "fork38"} : <i64>
    %164 = cmpi ult, %163#2, %140#3 {handshake.bb = 5 : ui32, handshake.name = "cmpi8"} : <i64>
    %165 = shrui %140#2, %157 {handshake.bb = 5 : ui32, handshake.name = "shrui8"} : <i64>
    %166 = addi %163#1, %165 {handshake.bb = 5 : ui32, handshake.name = "addi11"} : <i64>
    %167 = select %164[%166, %163#0] {handshake.bb = 5 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %168 = shrui %140#1, %155 {handshake.bb = 5 : ui32, handshake.name = "shrui9"} : <i64>
    %169 = xori %140#0, %168 {handshake.bb = 5 : ui32, handshake.name = "xori9"} : <i64>
    %170 = addi %145, %153 {handshake.bb = 5 : ui32, handshake.name = "addi12"} : <i32>
    %171 = buffer %170, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer21"} : <i32>
    %172 = buffer %171, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer22"} : <i32>
    %173:2 = fork [2] %172 {handshake.bb = 5 : ui32, handshake.name = "fork39"} : <i32>
    %174 = cmpi ne, %173#1, %150 {handshake.bb = 5 : ui32, handshake.name = "cmpi9"} : <i32>
    %175:5 = fork [5] %174 {handshake.bb = 5 : ui32, handshake.name = "fork40"} : <i1>
    %trueResult_46, %falseResult_47 = cond_br %175#4, %169 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i64>
    sink %falseResult_47 {handshake.name = "sink15"} : <i64>
    %trueResult_48, %falseResult_49 = cond_br %175#3, %167 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i64>
    %trueResult_50, %falseResult_51 = cond_br %175#2, %173#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink16"} : <i32>
    %trueResult_52, %falseResult_53 = cond_br %175#0, %149#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br30"} : <i1>, <i2>
    sink %falseResult_53 {handshake.name = "sink17"} : <i2>
    %176 = buffer %result_44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer19"} : <>
    %177 = buffer %176, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer20"} : <>
    %trueResult_54, %falseResult_55 = cond_br %175#1, %177 {handshake.bb = 5 : ui32, handshake.name = "cond_br31"} : <i1>, <>
    %178 = mux %index_57 [%12, %falseResult_43, %falseResult_49] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i2>, [<i64>, <i64>, <i64>] to <i64>
    %179:2 = fork [2] %178 {handshake.bb = 6 : ui32, handshake.name = "fork41"} : <i64>
    %result_56, %index_57 = control_merge [%falseResult_3, %falseResult_41, %falseResult_55]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    sink %result_56 {handshake.name = "sink18"} : <>
    %180 = source {handshake.bb = 6 : ui32, handshake.name = "source12"} : <>
    %181 = constant %180 {handshake.bb = 6 : ui32, handshake.name = "constant27", value = 32 : i64} : <>, <i64>
    %182 = shrui %179#1, %181 {handshake.bb = 6 : ui32, handshake.name = "shrui10"} : <i64>
    %183 = xori %179#0, %182 {handshake.bb = 6 : ui32, handshake.name = "xori10"} : <i64>
    %184 = trunci %183 {handshake.bb = 6 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %184, %0#1 : <i32>, <>
  }
}

