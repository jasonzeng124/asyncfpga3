module {
  handshake.func @fold64(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["v", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.000000e+00 : f64, "1" = 1.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [5 : ui32]}>, resNames = ["out0", "end"]} {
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
    %40 = buffer %trueResult_18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %41 = mux %58#2 [%37, %40] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %42 = buffer %trueResult_20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i64>
    %43 = mux %58#3 [%falseResult_9, %42] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i64>
    %45:5 = fork [5] %44 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i64>
    %46 = buffer %trueResult_22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i64>
    %47 = mux %58#4 [%39, %46] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i64>
    %49:2 = fork [2] %48 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i64>
    %50 = buffer %trueResult_24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i2>
    %51 = mux %58#1 [%32#1, %50] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i2>, <i2>] to <i2>
    %52 = buffer %trueResult_26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i9>
    %53 = mux %58#0 [%35, %52] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i9>, <i9>] to <i9>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i9>
    %55:2 = fork [2] %54 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i9>
    %56 = extsi %55#1 {handshake.bb = 3 : ui32, handshake.name = "extsi0"} : <i9> to <i32>
    %57 = buffer %trueResult_28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <>
    %result, %index = control_merge [%34#2, %57]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %58:5 = fork [5] %index {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i1>
    %59 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %60 = constant %59 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 4 : i32} : <>, <i32>
    %61 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %62 = constant %61 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 11 : i64} : <>, <i64>
    %63:4 = fork [4] %62 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i64>
    %64 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %65 = constant %64 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 3 : i64} : <>, <i64>
    %66:4 = fork [4] %65 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i64>
    %67 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %68 = constant %67 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 7 : i64} : <>, <i64>
    %69:4 = fork [4] %68 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %70 = shli %49#1, %69#3 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i64>
    %71 = xori %45#4, %70 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i64>
    %72 = addi %49#0, %71 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i64>
    %73:3 = fork [3] %72 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i64>
    %74 = cmpi ult, %73#2, %45#3 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i64>
    %75 = shrui %45#2, %66#3 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i64>
    %76 = addi %73#1, %75 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i64>
    %77 = select %74[%76, %73#0] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %78:2 = fork [2] %77 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i64>
    %79 = shrui %45#1, %63#3 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i64>
    %80 = xori %45#0, %79 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i64>
    %81:5 = fork [5] %80 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i64>
    %82 = shli %78#1, %69#2 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %83 = xori %81#4, %82 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i64>
    %84 = addi %78#0, %83 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i64>
    %85:3 = fork [3] %84 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i64>
    %86 = cmpi ult, %85#2, %81#3 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i64>
    %87 = shrui %81#2, %66#2 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i64>
    %88 = addi %85#1, %87 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i64>
    %89 = select %86[%88, %85#0] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %90:2 = fork [2] %89 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i64>
    %91 = shrui %81#1, %63#2 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i64>
    %92 = xori %81#0, %91 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i64>
    %93:5 = fork [5] %92 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i64>
    %94 = shli %90#1, %69#1 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %95 = xori %93#4, %94 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i64>
    %96 = addi %90#0, %95 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i64>
    %97:3 = fork [3] %96 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i64>
    %98 = cmpi ult, %97#2, %93#3 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i64>
    %99 = shrui %93#2, %66#1 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i64>
    %100 = addi %97#1, %99 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i64>
    %101 = select %98[%100, %97#0] {handshake.bb = 3 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %102:2 = fork [2] %101 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i64>
    %103 = shrui %93#1, %63#1 {handshake.bb = 3 : ui32, handshake.name = "shrui5"} : <i64>
    %104 = xori %93#0, %103 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i64>
    %105:5 = fork [5] %104 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i64>
    %106 = shli %102#1, %69#0 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i64>
    %107 = xori %105#4, %106 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i64>
    %108 = addi %102#0, %107 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i64>
    %109:3 = fork [3] %108 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i64>
    %110 = cmpi ult, %109#2, %105#3 {handshake.bb = 3 : ui32, handshake.name = "cmpi5"} : <i64>
    %111 = shrui %105#2, %66#0 {handshake.bb = 3 : ui32, handshake.name = "shrui6"} : <i64>
    %112 = addi %109#1, %111 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i64>
    %113 = select %110[%112, %109#0] {handshake.bb = 3 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %114 = shrui %105#1, %63#0 {handshake.bb = 3 : ui32, handshake.name = "shrui7"} : <i64>
    %115 = xori %105#0, %114 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i64>
    %116 = buffer %41, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i32>
    %117 = addi %116, %60 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %118:2 = fork [2] %117 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %119 = cmpi ne, %118#1, %56 {handshake.bb = 3 : ui32, handshake.name = "cmpi6"} : <i32>
    %120:6 = fork [6] %119 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %120#5, %118#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %120#4, %115 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i64>
    %trueResult_22, %falseResult_23 = cond_br %120#3, %113 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i64>
    %121:2 = fork [2] %falseResult_23 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i64>
    %122 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i2>
    %trueResult_24, %falseResult_25 = cond_br %120#1, %122 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i2>
    %trueResult_26, %falseResult_27 = cond_br %120#0, %55#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i9>
    sink %falseResult_27 {handshake.name = "sink9"} : <i9>
    %trueResult_28, %falseResult_29 = cond_br %120#2, %result {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <>
    %123 = mux %128#1 [%28, %121#1] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %124 = mux %128#2 [%trueResult_8, %falseResult_21] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i64>, <i64>] to <i64>
    %125 = mux %128#3 [%30, %121#0] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i64>, <i64>] to <i64>
    %126 = mux %128#0 [%trueResult_12, %falseResult_25] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i2>, <i2>] to <i2>
    %127:2 = fork [2] %126 {handshake.bb = 4 : ui32, handshake.name = "fork30"} : <i2>
    %result_30, %index_31 = control_merge [%trueResult_14, %falseResult_29]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %128:4 = fork [4] %index_31 {handshake.bb = 4 : ui32, handshake.name = "fork31"} : <i1>
    %129:3 = fork [3] %result_30 {handshake.bb = 4 : ui32, handshake.name = "fork32"} : <>
    %130 = constant %129#0 {handshake.bb = 4 : ui32, handshake.name = "constant29", value = 0 : i2} : <>, <i2>
    %131 = cmpi ne, %127#1, %130 {handshake.bb = 4 : ui32, handshake.name = "cmpi7"} : <i2>
    %132:6 = fork [6] %131 {handshake.bb = 4 : ui32, handshake.name = "fork33"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %132#1, %124 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <i64>
    sink %falseResult_33 {handshake.name = "sink10"} : <i64>
    %trueResult_34, %falseResult_35 = cond_br %132#2, %125 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i64>
    sink %falseResult_35 {handshake.name = "sink11"} : <i64>
    %133 = constant %129#1 {handshake.bb = 4 : ui32, handshake.name = "constant30", value = false} : <>, <i1>
    %trueResult_36, %falseResult_37 = cond_br %132#5, %133 {handshake.bb = 4 : ui32, handshake.name = "cond_br23"} : <i1>, <i1>
    sink %falseResult_37 {handshake.name = "sink12"} : <i1>
    %134 = extui %trueResult_36 {handshake.bb = 4 : ui32, handshake.name = "extui8"} : <i1> to <i32>
    %trueResult_38, %falseResult_39 = cond_br %132#0, %127#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br24"} : <i1>, <i2>
    sink %falseResult_39 {handshake.name = "sink13"} : <i2>
    %trueResult_40, %falseResult_41 = cond_br %132#3, %129#2 {handshake.bb = 4 : ui32, handshake.name = "cond_br25"} : <i1>, <>
    %trueResult_42, %falseResult_43 = cond_br %132#4, %123 {handshake.bb = 4 : ui32, handshake.name = "cond_br26"} : <i1>, <i64>
    sink %trueResult_42 {handshake.name = "sink14"} : <i64>
    %135 = buffer %trueResult_46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer15"} : <i64>
    %136 = mux %151#1 [%trueResult_32, %135] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i64>, <i64>] to <i64>
    %137 = buffer %136, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer11"} : <i64>
    %138:5 = fork [5] %137 {handshake.bb = 5 : ui32, handshake.name = "fork34"} : <i64>
    %139 = buffer %trueResult_48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer16"} : <i64>
    %140 = mux %151#2 [%trueResult_34, %139] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i64>, <i64>] to <i64>
    %141 = buffer %140, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer12"} : <i64>
    %142:2 = fork [2] %141 {handshake.bb = 5 : ui32, handshake.name = "fork35"} : <i64>
    %143 = buffer %trueResult_50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer17"} : <i32>
    %144 = mux %151#3 [%134, %143] {handshake.bb = 5 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %145 = buffer %trueResult_52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer18"} : <i2>
    %146 = mux %151#0 [%trueResult_38, %145] {handshake.bb = 5 : ui32, handshake.name = "mux12"} : <i1>, [<i2>, <i2>] to <i2>
    %147 = buffer %146, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer14"} : <i2>
    %148:2 = fork [2] %147 {handshake.bb = 5 : ui32, handshake.name = "fork36"} : <i2>
    %149 = extui %148#1 {handshake.bb = 5 : ui32, handshake.name = "extui9"} : <i2> to <i32>
    %150 = buffer %trueResult_54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer19"} : <>
    %result_44, %index_45 = control_merge [%trueResult_40, %150]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %151:4 = fork [4] %index_45 {handshake.bb = 5 : ui32, handshake.name = "fork37"} : <i1>
    %152 = source {handshake.bb = 5 : ui32, handshake.name = "source8"} : <>
    %153 = constant %152 {handshake.bb = 5 : ui32, handshake.name = "constant23", value = 1 : i32} : <>, <i32>
    %154 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %155 = constant %154 {handshake.bb = 5 : ui32, handshake.name = "constant24", value = 11 : i64} : <>, <i64>
    %156 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %157 = constant %156 {handshake.bb = 5 : ui32, handshake.name = "constant25", value = 3 : i64} : <>, <i64>
    %158 = source {handshake.bb = 5 : ui32, handshake.name = "source11"} : <>
    %159 = constant %158 {handshake.bb = 5 : ui32, handshake.name = "constant26", value = 7 : i64} : <>, <i64>
    %160 = shli %142#1, %159 {handshake.bb = 5 : ui32, handshake.name = "shli4"} : <i64>
    %161 = xori %138#4, %160 {handshake.bb = 5 : ui32, handshake.name = "xori8"} : <i64>
    %162 = addi %142#0, %161 {handshake.bb = 5 : ui32, handshake.name = "addi10"} : <i64>
    %163:3 = fork [3] %162 {handshake.bb = 5 : ui32, handshake.name = "fork38"} : <i64>
    %164 = cmpi ult, %163#2, %138#3 {handshake.bb = 5 : ui32, handshake.name = "cmpi8"} : <i64>
    %165 = shrui %138#2, %157 {handshake.bb = 5 : ui32, handshake.name = "shrui8"} : <i64>
    %166 = addi %163#1, %165 {handshake.bb = 5 : ui32, handshake.name = "addi11"} : <i64>
    %167 = select %164[%166, %163#0] {handshake.bb = 5 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %168 = shrui %138#1, %155 {handshake.bb = 5 : ui32, handshake.name = "shrui9"} : <i64>
    %169 = xori %138#0, %168 {handshake.bb = 5 : ui32, handshake.name = "xori9"} : <i64>
    %170 = buffer %144, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer13"} : <i32>
    %171 = addi %170, %153 {handshake.bb = 5 : ui32, handshake.name = "addi12"} : <i32>
    %172:2 = fork [2] %171 {handshake.bb = 5 : ui32, handshake.name = "fork39"} : <i32>
    %173 = cmpi ne, %172#1, %149 {handshake.bb = 5 : ui32, handshake.name = "cmpi9"} : <i32>
    %174:5 = fork [5] %173 {handshake.bb = 5 : ui32, handshake.name = "fork40"} : <i1>
    %trueResult_46, %falseResult_47 = cond_br %174#4, %169 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i64>
    sink %falseResult_47 {handshake.name = "sink15"} : <i64>
    %trueResult_48, %falseResult_49 = cond_br %174#3, %167 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i64>
    %trueResult_50, %falseResult_51 = cond_br %174#2, %172#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink16"} : <i32>
    %trueResult_52, %falseResult_53 = cond_br %174#0, %148#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br30"} : <i1>, <i2>
    sink %falseResult_53 {handshake.name = "sink17"} : <i2>
    %trueResult_54, %falseResult_55 = cond_br %174#1, %result_44 {handshake.bb = 5 : ui32, handshake.name = "cond_br31"} : <i1>, <>
    %175 = mux %index_57 [%12, %falseResult_43, %falseResult_49] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i2>, [<i64>, <i64>, <i64>] to <i64>
    %176:2 = fork [2] %175 {handshake.bb = 6 : ui32, handshake.name = "fork41"} : <i64>
    %result_56, %index_57 = control_merge [%falseResult_3, %falseResult_41, %falseResult_55]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    sink %result_56 {handshake.name = "sink18"} : <>
    %177 = source {handshake.bb = 6 : ui32, handshake.name = "source12"} : <>
    %178 = constant %177 {handshake.bb = 6 : ui32, handshake.name = "constant27", value = 32 : i64} : <>, <i64>
    %179 = shrui %176#1, %178 {handshake.bb = 6 : ui32, handshake.name = "shrui10"} : <i64>
    %180 = xori %176#0, %179 {handshake.bb = 6 : ui32, handshake.name = "xori10"} : <i64>
    %181 = trunci %180 {handshake.bb = 6 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %181, %0#1 : <i32>, <>
  }
}

