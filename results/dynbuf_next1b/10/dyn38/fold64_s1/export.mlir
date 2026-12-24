module {
  handshake.func @fold64(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["v", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 5.000000e-01 : f64, "1" = 1.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [5 : ui32]}>, resNames = ["out0", "end"]} {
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
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer0"} : <i1>
    %11:4 = fork [4] %10 {handshake.bb = 0 : ui32, handshake.name = "fork3"} : <i1>
    %trueResult, %falseResult = cond_br %11#1, %1#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i64>
    sink %falseResult {handshake.name = "sink0"} : <i64>
    %trueResult_0, %falseResult_1 = cond_br %11#0, %7#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i8>
    sink %falseResult_1 {handshake.name = "sink1"} : <i8>
    %trueResult_2, %falseResult_3 = cond_br %11#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %12 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant5", value = -62129658859368977 : i57} : <>, <i57>
    %trueResult_4, %falseResult_5 = cond_br %11#3, %12 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <i57>
    sink %trueResult_4 {handshake.name = "sink2"} : <i57>
    %13 = extui %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i57> to <i64>
    %14:3 = fork [3] %trueResult_0 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i8>
    %15 = extui %14#2 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i8> to <i10>
    %16 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i10} : <>, <i10>
    %17 = trunci %14#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i8> to <i2>
    %18 = constant %21#1 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = -1 : i2} : <>, <i2>
    %19:3 = fork [3] %trueResult_2 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %21:2 = fork [2] %20 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %23 = addi %15, %16 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i10>
    %24 = andi %17, %18 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i2>
    %25 = constant %21#0 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 3 : i10} : <>, <i10>
    %26 = cmpi ult, %23, %25 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i10>
    %27 = buffer %26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i1>
    %28:6 = fork [6] %27 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %29 = constant %19#0 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %28#4, %29 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %30 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i1> to <i64>
    %trueResult_8, %falseResult_9 = cond_br %28#1, %trueResult {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i64>
    %31 = constant %19#1 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = -62129658859368977 : i57} : <>, <i57>
    %trueResult_10, %falseResult_11 = cond_br %28#3, %31 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i57>
    sink %falseResult_11 {handshake.name = "sink5"} : <i57>
    %32 = extui %trueResult_10 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i57> to <i64>
    %trueResult_12, %falseResult_13 = cond_br %28#5, %24 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i2>
    %trueResult_14, %falseResult_15 = cond_br %28#2, %19#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %trueResult_16, %falseResult_17 = cond_br %28#0, %14#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i8>
    sink %trueResult_16 {handshake.name = "sink6"} : <i8>
    %33 = extui %falseResult_17 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i8> to <i9>
    %34:2 = fork [2] %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i2>
    %35 = extui %34#0 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i2> to <i9>
    %36:3 = fork [3] %falseResult_15 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %37 = subi %33, %35 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i9>
    %38 = constant %36#0 {handshake.bb = 2 : ui32, handshake.name = "constant11", value = false} : <>, <i1>
    %39 = extui %38 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %40 = constant %36#1 {handshake.bb = 2 : ui32, handshake.name = "constant28", value = -62129658859368977 : i57} : <>, <i57>
    %41 = extui %40 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i57> to <i64>
    %42 = mux %55#2 [%39, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %43 = mux %55#3 [%falseResult_9, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i64>
    %45:5 = fork [5] %44 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i64>
    %46 = mux %55#4 [%41, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i64>
    %48:2 = fork [2] %47 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i64>
    %49 = mux %55#1 [%34#1, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i2>, <i2>] to <i2>
    %50 = mux %55#0 [%37, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i9>, <i9>] to <i9>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i9>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i9>
    %53:2 = fork [2] %52 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i9>
    %54 = extsi %53#1 {handshake.bb = 3 : ui32, handshake.name = "extsi0"} : <i9> to <i32>
    %result, %index = control_merge [%36#2, %trueResult_28]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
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
    %68 = xori %45#4, %67 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i64>
    %69 = addi %48#0, %68 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i64>
    %70:3 = fork [3] %69 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i64>
    %71 = cmpi ult, %70#2, %45#3 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i64>
    %72 = shrui %45#2, %63#3 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i64>
    %73 = addi %70#1, %72 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i64>
    %74 = select %71[%73, %70#0] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %75:2 = fork [2] %74 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i64>
    %76 = shrui %45#1, %60#3 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i64>
    %77 = xori %45#0, %76 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i64>
    %78:5 = fork [5] %77 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i64>
    %79 = shli %75#1, %66#2 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %80 = xori %78#4, %79 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i64>
    %81 = addi %75#0, %80 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i64>
    %82:3 = fork [3] %81 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i64>
    %83 = cmpi ult, %82#2, %78#3 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i64>
    %84 = shrui %78#2, %63#2 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i64>
    %85 = addi %82#1, %84 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i64>
    %86 = select %83[%85, %82#0] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %87:2 = fork [2] %86 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i64>
    %88 = shrui %78#1, %60#2 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i64>
    %89 = xori %78#0, %88 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i64>
    %90:5 = fork [5] %89 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i64>
    %91 = shli %87#1, %66#1 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %92 = xori %90#4, %91 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i64>
    %93 = addi %87#0, %92 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i64>
    %94:3 = fork [3] %93 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i64>
    %95 = cmpi ult, %94#2, %90#3 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i64>
    %96 = shrui %90#2, %63#1 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i64>
    %97 = addi %94#1, %96 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i64>
    %98 = select %95[%97, %94#0] {handshake.bb = 3 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %99 = buffer %98, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i64>
    %100:2 = fork [2] %99 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i64>
    %101 = shrui %90#1, %60#1 {handshake.bb = 3 : ui32, handshake.name = "shrui5"} : <i64>
    %102 = xori %90#0, %101 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i64>
    %103 = buffer %102, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i64>
    %104:5 = fork [5] %103 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i64>
    %105 = buffer %66#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i64>
    %106 = shli %100#1, %105 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i64>
    %107 = xori %104#4, %106 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i64>
    %108 = addi %100#0, %107 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i64>
    %109:3 = fork [3] %108 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i64>
    %110 = cmpi ult, %109#2, %104#3 {handshake.bb = 3 : ui32, handshake.name = "cmpi5"} : <i64>
    %111 = buffer %63#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i64>
    %112 = shrui %104#2, %111 {handshake.bb = 3 : ui32, handshake.name = "shrui6"} : <i64>
    %113 = addi %109#1, %112 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i64>
    %114 = buffer %109#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i64>
    %115 = buffer %110, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i1>
    %116 = buffer %113, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i64>
    %117 = select %115[%116, %114] {handshake.bb = 3 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %118 = buffer %60#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i64>
    %119 = shrui %104#1, %118 {handshake.bb = 3 : ui32, handshake.name = "shrui7"} : <i64>
    %120 = xori %104#0, %119 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i64>
    %121 = buffer %42, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i32>
    %122 = addi %121, %57 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %123 = buffer %122, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %124:2 = fork [2] %123 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %125 = cmpi ne, %124#1, %54 {handshake.bb = 3 : ui32, handshake.name = "cmpi6"} : <i32>
    %126:6 = fork [6] %125 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %126#5, %124#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %127 = buffer %120, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i64>
    %trueResult_20, %falseResult_21 = cond_br %126#4, %127 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i64>
    %trueResult_22, %falseResult_23 = cond_br %126#3, %117 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i64>
    %128:2 = fork [2] %falseResult_23 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i64>
    %129 = buffer %49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i2>
    %130 = buffer %129, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i2>
    %trueResult_24, %falseResult_25 = cond_br %126#1, %130 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i2>
    %trueResult_26, %falseResult_27 = cond_br %126#0, %53#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i9>
    sink %falseResult_27 {handshake.name = "sink9"} : <i9>
    %131 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <>
    %trueResult_28, %falseResult_29 = cond_br %126#2, %131 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <>
    %132 = mux %137#1 [%30, %128#1] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %133 = mux %137#2 [%trueResult_8, %falseResult_21] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i64>, <i64>] to <i64>
    %134 = mux %137#3 [%32, %128#0] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i64>, <i64>] to <i64>
    %135 = mux %137#0 [%trueResult_12, %falseResult_25] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i2>, <i2>] to <i2>
    %136:2 = fork [2] %135 {handshake.bb = 4 : ui32, handshake.name = "fork30"} : <i2>
    %result_30, %index_31 = control_merge [%trueResult_14, %falseResult_29]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %137:4 = fork [4] %index_31 {handshake.bb = 4 : ui32, handshake.name = "fork31"} : <i1>
    %138:3 = fork [3] %result_30 {handshake.bb = 4 : ui32, handshake.name = "fork32"} : <>
    %139 = constant %138#0 {handshake.bb = 4 : ui32, handshake.name = "constant29", value = 0 : i2} : <>, <i2>
    %140 = cmpi ne, %136#1, %139 {handshake.bb = 4 : ui32, handshake.name = "cmpi7"} : <i2>
    %141:6 = fork [6] %140 {handshake.bb = 4 : ui32, handshake.name = "fork33"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %141#1, %133 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <i64>
    sink %falseResult_33 {handshake.name = "sink10"} : <i64>
    %trueResult_34, %falseResult_35 = cond_br %141#2, %134 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i64>
    sink %falseResult_35 {handshake.name = "sink11"} : <i64>
    %142 = constant %138#1 {handshake.bb = 4 : ui32, handshake.name = "constant30", value = false} : <>, <i1>
    %trueResult_36, %falseResult_37 = cond_br %141#5, %142 {handshake.bb = 4 : ui32, handshake.name = "cond_br23"} : <i1>, <i1>
    sink %falseResult_37 {handshake.name = "sink12"} : <i1>
    %143 = extui %trueResult_36 {handshake.bb = 4 : ui32, handshake.name = "extui8"} : <i1> to <i32>
    %trueResult_38, %falseResult_39 = cond_br %141#0, %136#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br24"} : <i1>, <i2>
    sink %falseResult_39 {handshake.name = "sink13"} : <i2>
    %trueResult_40, %falseResult_41 = cond_br %141#3, %138#2 {handshake.bb = 4 : ui32, handshake.name = "cond_br25"} : <i1>, <>
    %trueResult_42, %falseResult_43 = cond_br %141#4, %132 {handshake.bb = 4 : ui32, handshake.name = "cond_br26"} : <i1>, <i64>
    sink %trueResult_42 {handshake.name = "sink14"} : <i64>
    %144 = buffer %trueResult_46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer24"} : <i64>
    %145 = mux %160#1 [%trueResult_32, %144] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i64>, <i64>] to <i64>
    %146 = buffer %145, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer20"} : <i64>
    %147:5 = fork [5] %146 {handshake.bb = 5 : ui32, handshake.name = "fork34"} : <i64>
    %148 = buffer %trueResult_48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer25"} : <i64>
    %149 = mux %160#2 [%trueResult_34, %148] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i64>, <i64>] to <i64>
    %150 = buffer %149, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer21"} : <i64>
    %151:2 = fork [2] %150 {handshake.bb = 5 : ui32, handshake.name = "fork35"} : <i64>
    %152 = buffer %trueResult_50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer26"} : <i32>
    %153 = mux %160#3 [%143, %152] {handshake.bb = 5 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %154 = buffer %trueResult_52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer27"} : <i2>
    %155 = mux %160#0 [%trueResult_38, %154] {handshake.bb = 5 : ui32, handshake.name = "mux12"} : <i1>, [<i2>, <i2>] to <i2>
    %156 = buffer %155, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer23"} : <i2>
    %157:2 = fork [2] %156 {handshake.bb = 5 : ui32, handshake.name = "fork36"} : <i2>
    %158 = extui %157#1 {handshake.bb = 5 : ui32, handshake.name = "extui9"} : <i2> to <i32>
    %159 = buffer %trueResult_54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer28"} : <>
    %result_44, %index_45 = control_merge [%trueResult_40, %159]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %160:4 = fork [4] %index_45 {handshake.bb = 5 : ui32, handshake.name = "fork37"} : <i1>
    %161 = source {handshake.bb = 5 : ui32, handshake.name = "source8"} : <>
    %162 = constant %161 {handshake.bb = 5 : ui32, handshake.name = "constant23", value = 1 : i32} : <>, <i32>
    %163 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %164 = constant %163 {handshake.bb = 5 : ui32, handshake.name = "constant24", value = 11 : i64} : <>, <i64>
    %165 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %166 = constant %165 {handshake.bb = 5 : ui32, handshake.name = "constant25", value = 3 : i64} : <>, <i64>
    %167 = source {handshake.bb = 5 : ui32, handshake.name = "source11"} : <>
    %168 = constant %167 {handshake.bb = 5 : ui32, handshake.name = "constant26", value = 7 : i64} : <>, <i64>
    %169 = shli %151#1, %168 {handshake.bb = 5 : ui32, handshake.name = "shli4"} : <i64>
    %170 = xori %147#4, %169 {handshake.bb = 5 : ui32, handshake.name = "xori8"} : <i64>
    %171 = addi %151#0, %170 {handshake.bb = 5 : ui32, handshake.name = "addi10"} : <i64>
    %172:3 = fork [3] %171 {handshake.bb = 5 : ui32, handshake.name = "fork38"} : <i64>
    %173 = cmpi ult, %172#2, %147#3 {handshake.bb = 5 : ui32, handshake.name = "cmpi8"} : <i64>
    %174 = shrui %147#2, %166 {handshake.bb = 5 : ui32, handshake.name = "shrui8"} : <i64>
    %175 = addi %172#1, %174 {handshake.bb = 5 : ui32, handshake.name = "addi11"} : <i64>
    %176 = select %173[%175, %172#0] {handshake.bb = 5 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %177 = shrui %147#1, %164 {handshake.bb = 5 : ui32, handshake.name = "shrui9"} : <i64>
    %178 = xori %147#0, %177 {handshake.bb = 5 : ui32, handshake.name = "xori9"} : <i64>
    %179 = buffer %153, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer22"} : <i32>
    %180 = addi %179, %162 {handshake.bb = 5 : ui32, handshake.name = "addi12"} : <i32>
    %181:2 = fork [2] %180 {handshake.bb = 5 : ui32, handshake.name = "fork39"} : <i32>
    %182 = cmpi ne, %181#1, %158 {handshake.bb = 5 : ui32, handshake.name = "cmpi9"} : <i32>
    %183:5 = fork [5] %182 {handshake.bb = 5 : ui32, handshake.name = "fork40"} : <i1>
    %trueResult_46, %falseResult_47 = cond_br %183#4, %178 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i64>
    sink %falseResult_47 {handshake.name = "sink15"} : <i64>
    %trueResult_48, %falseResult_49 = cond_br %183#3, %176 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i64>
    %trueResult_50, %falseResult_51 = cond_br %183#2, %181#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink16"} : <i32>
    %trueResult_52, %falseResult_53 = cond_br %183#0, %157#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br30"} : <i1>, <i2>
    sink %falseResult_53 {handshake.name = "sink17"} : <i2>
    %trueResult_54, %falseResult_55 = cond_br %183#1, %result_44 {handshake.bb = 5 : ui32, handshake.name = "cond_br31"} : <i1>, <>
    %184 = mux %index_57 [%13, %falseResult_43, %falseResult_49] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i2>, [<i64>, <i64>, <i64>] to <i64>
    %185:2 = fork [2] %184 {handshake.bb = 6 : ui32, handshake.name = "fork41"} : <i64>
    %result_56, %index_57 = control_merge [%falseResult_3, %falseResult_41, %falseResult_55]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    sink %result_56 {handshake.name = "sink18"} : <>
    %186 = source {handshake.bb = 6 : ui32, handshake.name = "source12"} : <>
    %187 = constant %186 {handshake.bb = 6 : ui32, handshake.name = "constant27", value = 32 : i64} : <>, <i64>
    %188 = shrui %185#1, %187 {handshake.bb = 6 : ui32, handshake.name = "shrui10"} : <i64>
    %189 = xori %185#0, %188 {handshake.bb = 6 : ui32, handshake.name = "xori10"} : <i64>
    %190 = trunci %189 {handshake.bb = 6 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %190, %0#1 : <i32>, <>
  }
}

