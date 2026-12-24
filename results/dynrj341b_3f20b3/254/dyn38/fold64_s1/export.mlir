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
    %14 = buffer %13#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i8>
    %15 = extui %14 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i8> to <i10>
    %16 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i10} : <>, <i10>
    %17 = trunci %13#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i8> to <i2>
    %18 = constant %21#1 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = -1 : i2} : <>, <i2>
    %19:3 = fork [3] %trueResult_2 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %21:2 = fork [2] %20 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %23 = addi %15, %16 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i10>
    %24 = andi %17, %18 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i2>
    %25 = constant %21#0 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 3 : i10} : <>, <i10>
    %26 = cmpi ult, %23, %25 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i10>
    %27:6 = fork [6] %26 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %28 = constant %19#0 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %27#4, %28 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %29 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i1> to <i64>
    %trueResult_8, %falseResult_9 = cond_br %27#1, %trueResult {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i64>
    %30 = constant %19#1 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = -62129658859368977 : i57} : <>, <i57>
    %trueResult_10, %falseResult_11 = cond_br %27#3, %30 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i57>
    sink %falseResult_11 {handshake.name = "sink5"} : <i57>
    %31 = extui %trueResult_10 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i57> to <i64>
    %trueResult_12, %falseResult_13 = cond_br %27#5, %24 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i2>
    %trueResult_14, %falseResult_15 = cond_br %27#2, %19#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %trueResult_16, %falseResult_17 = cond_br %27#0, %13#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i8>
    sink %trueResult_16 {handshake.name = "sink6"} : <i8>
    %32 = extui %falseResult_17 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i8> to <i9>
    %33:2 = fork [2] %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i2>
    %34 = extui %33#0 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i2> to <i9>
    %35 = buffer %falseResult_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <>
    %36:3 = fork [3] %35 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %37 = subi %32, %34 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i9>
    %38 = constant %36#0 {handshake.bb = 2 : ui32, handshake.name = "constant11", value = false} : <>, <i1>
    %39 = extui %38 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %40 = constant %36#1 {handshake.bb = 2 : ui32, handshake.name = "constant28", value = -62129658859368977 : i57} : <>, <i57>
    %41 = extui %40 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i57> to <i64>
    %42 = mux %55#2 [%39, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %43 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i64>
    %44 = mux %55#3 [%43, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i64>
    %46:5 = fork [5] %45 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i64>
    %47 = mux %55#4 [%41, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i64>
    %49:2 = fork [2] %48 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i64>
    %50 = mux %55#1 [%33#1, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i2>, <i2>] to <i2>
    %51 = mux %55#0 [%37, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i9>, <i9>] to <i9>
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
    %67 = buffer %66#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i64>
    %68 = shli %49#1, %67 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i64>
    %69 = xori %46#4, %68 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i64>
    %70 = addi %49#0, %69 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i64>
    %71:3 = fork [3] %70 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i64>
    %72 = cmpi ult, %71#2, %46#3 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i64>
    %73 = shrui %46#2, %63#3 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i64>
    %74 = addi %71#1, %73 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i64>
    %75 = select %72[%74, %71#0] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %76:2 = fork [2] %75 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i64>
    %77 = shrui %46#1, %60#3 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i64>
    %78 = xori %46#0, %77 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i64>
    %79:5 = fork [5] %78 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i64>
    %80 = buffer %66#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i64>
    %81 = shli %76#1, %80 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %82 = xori %79#4, %81 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i64>
    %83 = addi %76#0, %82 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i64>
    %84:3 = fork [3] %83 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i64>
    %85 = cmpi ult, %84#2, %79#3 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i64>
    %86 = shrui %79#2, %63#2 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i64>
    %87 = addi %84#1, %86 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i64>
    %88 = select %85[%87, %84#0] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %89 = buffer %88, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i64>
    %90:2 = fork [2] %89 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i64>
    %91 = shrui %79#1, %60#2 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i64>
    %92 = xori %79#0, %91 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i64>
    %93 = buffer %92, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i64>
    %94:5 = fork [5] %93 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i64>
    %95 = buffer %66#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i64>
    %96 = shli %90#1, %95 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %97 = xori %94#4, %96 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i64>
    %98 = addi %90#0, %97 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i64>
    %99:3 = fork [3] %98 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i64>
    %100 = cmpi ult, %99#2, %94#3 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i64>
    %101 = buffer %63#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i64>
    %102 = shrui %94#2, %101 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i64>
    %103 = addi %99#1, %102 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i64>
    %104 = select %100[%103, %99#0] {handshake.bb = 3 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %105:2 = fork [2] %104 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i64>
    %106 = buffer %60#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i64>
    %107 = shrui %94#1, %106 {handshake.bb = 3 : ui32, handshake.name = "shrui5"} : <i64>
    %108 = xori %94#0, %107 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i64>
    %109:5 = fork [5] %108 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i64>
    %110 = buffer %66#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i64>
    %111 = shli %105#1, %110 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i64>
    %112 = xori %109#4, %111 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i64>
    %113 = addi %105#0, %112 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i64>
    %114:3 = fork [3] %113 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i64>
    %115 = cmpi ult, %114#2, %109#3 {handshake.bb = 3 : ui32, handshake.name = "cmpi5"} : <i64>
    %116 = buffer %63#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i64>
    %117 = shrui %109#2, %116 {handshake.bb = 3 : ui32, handshake.name = "shrui6"} : <i64>
    %118 = buffer %114#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i64>
    %119 = addi %118, %117 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i64>
    %120 = select %115[%119, %114#0] {handshake.bb = 3 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %121 = buffer %60#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i64>
    %122 = shrui %109#1, %121 {handshake.bb = 3 : ui32, handshake.name = "shrui7"} : <i64>
    %123 = xori %109#0, %122 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i64>
    %124 = buffer %42, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i32>
    %125 = addi %124, %57 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %126:2 = fork [2] %125 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %127 = cmpi ne, %126#1, %54 {handshake.bb = 3 : ui32, handshake.name = "cmpi6"} : <i32>
    %128 = buffer %127, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i1>
    %129:6 = fork [6] %128 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i1>
    %130 = buffer %126#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %129#5, %130 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %131 = buffer %123, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i64>
    %trueResult_20, %falseResult_21 = cond_br %129#4, %131 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i64>
    %132 = buffer %120, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i64>
    %trueResult_22, %falseResult_23 = cond_br %129#3, %132 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i64>
    %133:2 = fork [2] %falseResult_23 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i64>
    %134 = buffer %50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i2>
    %135 = buffer %134, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i2>
    %trueResult_24, %falseResult_25 = cond_br %129#1, %135 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i2>
    %136 = buffer %53#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i9>
    %trueResult_26, %falseResult_27 = cond_br %129#0, %136 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i9>
    sink %falseResult_27 {handshake.name = "sink9"} : <i9>
    %137 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <>
    %trueResult_28, %falseResult_29 = cond_br %129#2, %137 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <>
    %138 = mux %143#1 [%29, %133#1] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %139 = mux %143#2 [%trueResult_8, %falseResult_21] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i64>, <i64>] to <i64>
    %140 = mux %143#3 [%31, %133#0] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i64>, <i64>] to <i64>
    %141 = mux %143#0 [%trueResult_12, %falseResult_25] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i2>, <i2>] to <i2>
    %142:2 = fork [2] %141 {handshake.bb = 4 : ui32, handshake.name = "fork30"} : <i2>
    %result_30, %index_31 = control_merge [%trueResult_14, %falseResult_29]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %143:4 = fork [4] %index_31 {handshake.bb = 4 : ui32, handshake.name = "fork31"} : <i1>
    %144:3 = fork [3] %result_30 {handshake.bb = 4 : ui32, handshake.name = "fork32"} : <>
    %145 = constant %144#0 {handshake.bb = 4 : ui32, handshake.name = "constant29", value = 0 : i2} : <>, <i2>
    %146 = cmpi ne, %142#1, %145 {handshake.bb = 4 : ui32, handshake.name = "cmpi7"} : <i2>
    %147:6 = fork [6] %146 {handshake.bb = 4 : ui32, handshake.name = "fork33"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %147#1, %139 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <i64>
    sink %falseResult_33 {handshake.name = "sink10"} : <i64>
    %trueResult_34, %falseResult_35 = cond_br %147#2, %140 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i64>
    sink %falseResult_35 {handshake.name = "sink11"} : <i64>
    %148 = constant %144#1 {handshake.bb = 4 : ui32, handshake.name = "constant30", value = false} : <>, <i1>
    %trueResult_36, %falseResult_37 = cond_br %147#5, %148 {handshake.bb = 4 : ui32, handshake.name = "cond_br23"} : <i1>, <i1>
    sink %falseResult_37 {handshake.name = "sink12"} : <i1>
    %149 = extui %trueResult_36 {handshake.bb = 4 : ui32, handshake.name = "extui8"} : <i1> to <i32>
    %trueResult_38, %falseResult_39 = cond_br %147#0, %142#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br24"} : <i1>, <i2>
    sink %falseResult_39 {handshake.name = "sink13"} : <i2>
    %trueResult_40, %falseResult_41 = cond_br %147#3, %144#2 {handshake.bb = 4 : ui32, handshake.name = "cond_br25"} : <i1>, <>
    %trueResult_42, %falseResult_43 = cond_br %147#4, %138 {handshake.bb = 4 : ui32, handshake.name = "cond_br26"} : <i1>, <i64>
    sink %trueResult_42 {handshake.name = "sink14"} : <i64>
    %150 = mux %161#1 [%trueResult_32, %trueResult_46] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i64>, <i64>] to <i64>
    %151 = buffer %150, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer26"} : <i64>
    %152:5 = fork [5] %151 {handshake.bb = 5 : ui32, handshake.name = "fork34"} : <i64>
    %153 = mux %161#2 [%trueResult_34, %trueResult_48] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i64>, <i64>] to <i64>
    %154 = buffer %153, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer27"} : <i64>
    %155:2 = fork [2] %154 {handshake.bb = 5 : ui32, handshake.name = "fork35"} : <i64>
    %156 = mux %161#3 [%149, %trueResult_50] {handshake.bb = 5 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %157 = mux %161#0 [%trueResult_38, %trueResult_52] {handshake.bb = 5 : ui32, handshake.name = "mux12"} : <i1>, [<i2>, <i2>] to <i2>
    %158 = buffer %157, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer29"} : <i2>
    %159:2 = fork [2] %158 {handshake.bb = 5 : ui32, handshake.name = "fork36"} : <i2>
    %160 = extui %159#1 {handshake.bb = 5 : ui32, handshake.name = "extui9"} : <i2> to <i32>
    %result_44, %index_45 = control_merge [%trueResult_40, %trueResult_54]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %161:4 = fork [4] %index_45 {handshake.bb = 5 : ui32, handshake.name = "fork37"} : <i1>
    %162 = source {handshake.bb = 5 : ui32, handshake.name = "source8"} : <>
    %163 = constant %162 {handshake.bb = 5 : ui32, handshake.name = "constant23", value = 1 : i32} : <>, <i32>
    %164 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %165 = constant %164 {handshake.bb = 5 : ui32, handshake.name = "constant24", value = 11 : i64} : <>, <i64>
    %166 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %167 = constant %166 {handshake.bb = 5 : ui32, handshake.name = "constant25", value = 3 : i64} : <>, <i64>
    %168 = source {handshake.bb = 5 : ui32, handshake.name = "source11"} : <>
    %169 = constant %168 {handshake.bb = 5 : ui32, handshake.name = "constant26", value = 7 : i64} : <>, <i64>
    %170 = shli %155#1, %169 {handshake.bb = 5 : ui32, handshake.name = "shli4"} : <i64>
    %171 = xori %152#4, %170 {handshake.bb = 5 : ui32, handshake.name = "xori8"} : <i64>
    %172 = addi %155#0, %171 {handshake.bb = 5 : ui32, handshake.name = "addi10"} : <i64>
    %173:3 = fork [3] %172 {handshake.bb = 5 : ui32, handshake.name = "fork38"} : <i64>
    %174 = cmpi ult, %173#2, %152#3 {handshake.bb = 5 : ui32, handshake.name = "cmpi8"} : <i64>
    %175 = shrui %152#2, %167 {handshake.bb = 5 : ui32, handshake.name = "shrui8"} : <i64>
    %176 = addi %173#1, %175 {handshake.bb = 5 : ui32, handshake.name = "addi11"} : <i64>
    %177 = select %174[%176, %173#0] {handshake.bb = 5 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %178 = shrui %152#1, %165 {handshake.bb = 5 : ui32, handshake.name = "shrui9"} : <i64>
    %179 = xori %152#0, %178 {handshake.bb = 5 : ui32, handshake.name = "xori9"} : <i64>
    %180 = buffer %156, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer28"} : <i32>
    %181 = addi %180, %163 {handshake.bb = 5 : ui32, handshake.name = "addi12"} : <i32>
    %182 = buffer %181, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer36"} : <i32>
    %183:2 = fork [2] %182 {handshake.bb = 5 : ui32, handshake.name = "fork39"} : <i32>
    %184 = buffer %160, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer31"} : <i32>
    %185 = buffer %184, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer32"} : <i32>
    %186 = cmpi ne, %183#1, %185 {handshake.bb = 5 : ui32, handshake.name = "cmpi9"} : <i32>
    %187:5 = fork [5] %186 {handshake.bb = 5 : ui32, handshake.name = "fork40"} : <i1>
    %188 = buffer %179, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer35"} : <i64>
    %trueResult_46, %falseResult_47 = cond_br %187#4, %188 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i64>
    sink %falseResult_47 {handshake.name = "sink15"} : <i64>
    %189 = buffer %177, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer34"} : <i64>
    %trueResult_48, %falseResult_49 = cond_br %187#3, %189 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i64>
    %trueResult_50, %falseResult_51 = cond_br %187#2, %183#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink16"} : <i32>
    %190 = buffer %159#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer30"} : <i2>
    %trueResult_52, %falseResult_53 = cond_br %187#0, %190 {handshake.bb = 5 : ui32, handshake.name = "cond_br30"} : <i1>, <i2>
    sink %falseResult_53 {handshake.name = "sink17"} : <i2>
    %191 = buffer %result_44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer33"} : <>
    %trueResult_54, %falseResult_55 = cond_br %187#1, %191 {handshake.bb = 5 : ui32, handshake.name = "cond_br31"} : <i1>, <>
    %192 = mux %index_57 [%12, %falseResult_43, %falseResult_49] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i2>, [<i64>, <i64>, <i64>] to <i64>
    %193:2 = fork [2] %192 {handshake.bb = 6 : ui32, handshake.name = "fork41"} : <i64>
    %result_56, %index_57 = control_merge [%falseResult_3, %falseResult_41, %falseResult_55]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    sink %result_56 {handshake.name = "sink18"} : <>
    %194 = source {handshake.bb = 6 : ui32, handshake.name = "source12"} : <>
    %195 = constant %194 {handshake.bb = 6 : ui32, handshake.name = "constant27", value = 32 : i64} : <>, <i64>
    %196 = shrui %193#1, %195 {handshake.bb = 6 : ui32, handshake.name = "shrui10"} : <i64>
    %197 = xori %193#0, %196 {handshake.bb = 6 : ui32, handshake.name = "xori10"} : <i64>
    %198 = trunci %197 {handshake.bb = 6 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %198, %0#1 : <i32>, <>
  }
}

