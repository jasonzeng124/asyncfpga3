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
    %13 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i8>
    %14:3 = fork [3] %13 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i8>
    %15 = extui %14#2 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i8> to <i10>
    %16 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i10} : <>, <i10>
    %17 = trunci %14#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i8> to <i2>
    %18 = constant %22#1 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = -1 : i2} : <>, <i2>
    %19 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <>
    %20:3 = fork [3] %19 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %22:2 = fork [2] %21 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %24 = addi %15, %16 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i10>
    %25 = andi %17, %18 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i2>
    %26 = constant %22#0 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 3 : i10} : <>, <i10>
    %27 = cmpi ult, %24, %26 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i10>
    %28 = buffer %27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i1>
    %29:6 = fork [6] %28 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %30 = constant %20#0 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %29#4, %30 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %31 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i1> to <i64>
    %trueResult_8, %falseResult_9 = cond_br %29#1, %trueResult {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i64>
    %32 = constant %20#1 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = -62129658859368977 : i57} : <>, <i57>
    %trueResult_10, %falseResult_11 = cond_br %29#3, %32 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i57>
    sink %falseResult_11 {handshake.name = "sink5"} : <i57>
    %33 = extui %trueResult_10 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i57> to <i64>
    %trueResult_12, %falseResult_13 = cond_br %29#5, %25 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i2>
    %trueResult_14, %falseResult_15 = cond_br %29#2, %20#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %trueResult_16, %falseResult_17 = cond_br %29#0, %14#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i8>
    sink %trueResult_16 {handshake.name = "sink6"} : <i8>
    %34 = extui %falseResult_17 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i8> to <i9>
    %35:2 = fork [2] %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i2>
    %36 = extui %35#0 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i2> to <i9>
    %37:3 = fork [3] %falseResult_15 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %38 = subi %34, %36 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i9>
    %39 = constant %37#0 {handshake.bb = 2 : ui32, handshake.name = "constant11", value = false} : <>, <i1>
    %40 = extui %39 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %41 = constant %37#1 {handshake.bb = 2 : ui32, handshake.name = "constant28", value = -62129658859368977 : i57} : <>, <i57>
    %42 = extui %41 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i57> to <i64>
    %43 = mux %58#2 [%40, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %44 = buffer %58#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i1>
    %45 = buffer %44, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i1>
    %46 = buffer %trueResult_20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i64>
    %47 = mux %45 [%falseResult_9, %46] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %48:5 = fork [5] %47 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i64>
    %49 = mux %58#4 [%42, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i64>
    %51:2 = fork [2] %50 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i64>
    %52 = mux %58#1 [%35#1, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i2>, <i2>] to <i2>
    %53 = mux %58#0 [%38, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i9>, <i9>] to <i9>
    %54:2 = fork [2] %53 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i9>
    %55 = buffer %54#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i9>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i9>
    %57 = extsi %56 {handshake.bb = 3 : ui32, handshake.name = "extsi0"} : <i9> to <i32>
    %result, %index = control_merge [%37#2, %trueResult_28]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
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
    %70 = shli %51#1, %69#3 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i64>
    %71 = xori %48#4, %70 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i64>
    %72 = buffer %71, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i64>
    %73 = addi %51#0, %72 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i64>
    %74 = buffer %73, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i64>
    %75:3 = fork [3] %74 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i64>
    %76 = buffer %48#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i64>
    %77 = cmpi ult, %75#2, %76 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i64>
    %78 = shrui %48#2, %66#3 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i64>
    %79 = buffer %78, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i64>
    %80 = addi %75#1, %79 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i64>
    %81 = select %77[%80, %75#0] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %82:2 = fork [2] %81 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i64>
    %83 = shrui %48#1, %63#3 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i64>
    %84 = xori %48#0, %83 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i64>
    %85 = buffer %84, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i64>
    %86:5 = fork [5] %85 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i64>
    %87 = buffer %82#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i64>
    %88 = shli %87, %69#2 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %89 = xori %86#4, %88 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i64>
    %90 = addi %82#0, %89 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i64>
    %91:3 = fork [3] %90 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i64>
    %92 = cmpi ult, %91#2, %86#3 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i64>
    %93 = shrui %86#2, %66#2 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i64>
    %94 = addi %91#1, %93 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i64>
    %95 = select %92[%94, %91#0] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %96:2 = fork [2] %95 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i64>
    %97 = shrui %86#1, %63#2 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i64>
    %98 = buffer %97, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i64>
    %99 = xori %86#0, %98 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i64>
    %100:5 = fork [5] %99 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i64>
    %101 = shli %96#1, %69#1 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %102 = xori %100#4, %101 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i64>
    %103 = buffer %96#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i64>
    %104 = buffer %102, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i64>
    %105 = addi %103, %104 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i64>
    %106 = buffer %105, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i64>
    %107:3 = fork [3] %106 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i64>
    %108 = buffer %100#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i64>
    %109 = cmpi ult, %107#2, %108 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i64>
    %110 = shrui %100#2, %66#1 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i64>
    %111 = buffer %110, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i64>
    %112 = buffer %111, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i64>
    %113 = addi %107#1, %112 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i64>
    %114 = select %109[%113, %107#0] {handshake.bb = 3 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %115:2 = fork [2] %114 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i64>
    %116 = buffer %63#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i64>
    %117 = buffer %100#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i64>
    %118 = buffer %117, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i64>
    %119 = shrui %118, %116 {handshake.bb = 3 : ui32, handshake.name = "shrui5"} : <i64>
    %120 = buffer %100#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i64>
    %121 = buffer %120, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i64>
    %122 = xori %121, %119 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i64>
    %123:5 = fork [5] %122 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i64>
    %124 = buffer %69#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i64>
    %125 = shli %115#1, %124 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i64>
    %126 = xori %123#4, %125 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i64>
    %127 = addi %115#0, %126 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i64>
    %128:3 = fork [3] %127 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i64>
    %129 = cmpi ult, %128#2, %123#3 {handshake.bb = 3 : ui32, handshake.name = "cmpi5"} : <i64>
    %130 = buffer %66#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i64>
    %131 = shrui %123#2, %130 {handshake.bb = 3 : ui32, handshake.name = "shrui6"} : <i64>
    %132 = addi %128#1, %131 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i64>
    %133 = select %129[%132, %128#0] {handshake.bb = 3 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %134 = buffer %63#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i64>
    %135 = shrui %123#1, %134 {handshake.bb = 3 : ui32, handshake.name = "shrui7"} : <i64>
    %136 = xori %123#0, %135 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i64>
    %137 = buffer %43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i32>
    %138 = buffer %137, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i32>
    %139 = addi %138, %60 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %140:2 = fork [2] %139 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %141 = cmpi ne, %140#1, %57 {handshake.bb = 3 : ui32, handshake.name = "cmpi6"} : <i32>
    %142:6 = fork [6] %141 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %142#5, %140#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %142#4, %136 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i64>
    %trueResult_22, %falseResult_23 = cond_br %142#3, %133 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i64>
    %143:2 = fork [2] %falseResult_23 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i64>
    %144 = buffer %52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i2>
    %145 = buffer %144, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i2>
    %trueResult_24, %falseResult_25 = cond_br %142#1, %145 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i2>
    %146 = buffer %54#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i9>
    %147 = buffer %146, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i9>
    %trueResult_26, %falseResult_27 = cond_br %142#0, %147 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i9>
    sink %falseResult_27 {handshake.name = "sink9"} : <i9>
    %148 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <>
    %149 = buffer %148, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <>
    %trueResult_28, %falseResult_29 = cond_br %142#2, %149 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <>
    %150 = mux %156#1 [%31, %143#1] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %151 = mux %156#2 [%trueResult_8, %falseResult_21] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i64>, <i64>] to <i64>
    %152 = mux %156#3 [%33, %143#0] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i64>, <i64>] to <i64>
    %153 = mux %156#0 [%trueResult_12, %falseResult_25] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i2>, <i2>] to <i2>
    %154 = buffer %153, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer48"} : <i2>
    %155:2 = fork [2] %154 {handshake.bb = 4 : ui32, handshake.name = "fork30"} : <i2>
    %result_30, %index_31 = control_merge [%trueResult_14, %falseResult_29]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %156:4 = fork [4] %index_31 {handshake.bb = 4 : ui32, handshake.name = "fork31"} : <i1>
    %157:3 = fork [3] %result_30 {handshake.bb = 4 : ui32, handshake.name = "fork32"} : <>
    %158 = constant %157#0 {handshake.bb = 4 : ui32, handshake.name = "constant29", value = 0 : i2} : <>, <i2>
    %159 = cmpi ne, %155#1, %158 {handshake.bb = 4 : ui32, handshake.name = "cmpi7"} : <i2>
    %160:6 = fork [6] %159 {handshake.bb = 4 : ui32, handshake.name = "fork33"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %160#1, %151 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <i64>
    sink %falseResult_33 {handshake.name = "sink10"} : <i64>
    %trueResult_34, %falseResult_35 = cond_br %160#2, %152 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i64>
    sink %falseResult_35 {handshake.name = "sink11"} : <i64>
    %161 = constant %157#1 {handshake.bb = 4 : ui32, handshake.name = "constant30", value = false} : <>, <i1>
    %trueResult_36, %falseResult_37 = cond_br %160#5, %161 {handshake.bb = 4 : ui32, handshake.name = "cond_br23"} : <i1>, <i1>
    sink %falseResult_37 {handshake.name = "sink12"} : <i1>
    %162 = extui %trueResult_36 {handshake.bb = 4 : ui32, handshake.name = "extui8"} : <i1> to <i32>
    %trueResult_38, %falseResult_39 = cond_br %160#0, %155#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br24"} : <i1>, <i2>
    sink %falseResult_39 {handshake.name = "sink13"} : <i2>
    %trueResult_40, %falseResult_41 = cond_br %160#3, %157#2 {handshake.bb = 4 : ui32, handshake.name = "cond_br25"} : <i1>, <>
    %trueResult_42, %falseResult_43 = cond_br %160#4, %150 {handshake.bb = 4 : ui32, handshake.name = "cond_br26"} : <i1>, <i64>
    sink %trueResult_42 {handshake.name = "sink14"} : <i64>
    %163 = buffer %trueResult_46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer35"} : <i64>
    %164 = buffer %163, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer36"} : <i64>
    %165 = mux %181#1 [%trueResult_32, %164] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i64>, <i64>] to <i64>
    %166:5 = fork [5] %165 {handshake.bb = 5 : ui32, handshake.name = "fork34"} : <i64>
    %167 = buffer %trueResult_48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer37"} : <i64>
    %168 = buffer %167, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer38"} : <i64>
    %169 = mux %181#2 [%trueResult_34, %168] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i64>, <i64>] to <i64>
    %170:2 = fork [2] %169 {handshake.bb = 5 : ui32, handshake.name = "fork35"} : <i64>
    %171 = buffer %trueResult_50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer39"} : <i32>
    %172 = buffer %171, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer40"} : <i32>
    %173 = mux %181#3 [%162, %172] {handshake.bb = 5 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %174 = buffer %trueResult_52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer41"} : <i2>
    %175 = buffer %174, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer42"} : <i2>
    %176 = mux %181#0 [%trueResult_38, %175] {handshake.bb = 5 : ui32, handshake.name = "mux12"} : <i1>, [<i2>, <i2>] to <i2>
    %177:2 = fork [2] %176 {handshake.bb = 5 : ui32, handshake.name = "fork36"} : <i2>
    %178 = extui %177#1 {handshake.bb = 5 : ui32, handshake.name = "extui9"} : <i2> to <i32>
    %179 = buffer %trueResult_54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer43"} : <>
    %180 = buffer %179, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer44"} : <>
    %result_44, %index_45 = control_merge [%trueResult_40, %180]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %181:4 = fork [4] %index_45 {handshake.bb = 5 : ui32, handshake.name = "fork37"} : <i1>
    %182 = source {handshake.bb = 5 : ui32, handshake.name = "source8"} : <>
    %183 = constant %182 {handshake.bb = 5 : ui32, handshake.name = "constant23", value = 1 : i32} : <>, <i32>
    %184 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %185 = constant %184 {handshake.bb = 5 : ui32, handshake.name = "constant24", value = 11 : i64} : <>, <i64>
    %186 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %187 = constant %186 {handshake.bb = 5 : ui32, handshake.name = "constant25", value = 3 : i64} : <>, <i64>
    %188 = source {handshake.bb = 5 : ui32, handshake.name = "source11"} : <>
    %189 = constant %188 {handshake.bb = 5 : ui32, handshake.name = "constant26", value = 7 : i64} : <>, <i64>
    %190 = shli %170#1, %189 {handshake.bb = 5 : ui32, handshake.name = "shli4"} : <i64>
    %191 = xori %166#4, %190 {handshake.bb = 5 : ui32, handshake.name = "xori8"} : <i64>
    %192 = addi %170#0, %191 {handshake.bb = 5 : ui32, handshake.name = "addi10"} : <i64>
    %193:3 = fork [3] %192 {handshake.bb = 5 : ui32, handshake.name = "fork38"} : <i64>
    %194 = cmpi ult, %193#2, %166#3 {handshake.bb = 5 : ui32, handshake.name = "cmpi8"} : <i64>
    %195 = shrui %166#2, %187 {handshake.bb = 5 : ui32, handshake.name = "shrui8"} : <i64>
    %196 = addi %193#1, %195 {handshake.bb = 5 : ui32, handshake.name = "addi11"} : <i64>
    %197 = select %194[%196, %193#0] {handshake.bb = 5 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %198 = shrui %166#1, %185 {handshake.bb = 5 : ui32, handshake.name = "shrui9"} : <i64>
    %199 = xori %166#0, %198 {handshake.bb = 5 : ui32, handshake.name = "xori9"} : <i64>
    %200 = addi %173, %183 {handshake.bb = 5 : ui32, handshake.name = "addi12"} : <i32>
    %201:2 = fork [2] %200 {handshake.bb = 5 : ui32, handshake.name = "fork39"} : <i32>
    %202 = cmpi ne, %201#1, %178 {handshake.bb = 5 : ui32, handshake.name = "cmpi9"} : <i32>
    %203:5 = fork [5] %202 {handshake.bb = 5 : ui32, handshake.name = "fork40"} : <i1>
    %trueResult_46, %falseResult_47 = cond_br %203#4, %199 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i64>
    sink %falseResult_47 {handshake.name = "sink15"} : <i64>
    %trueResult_48, %falseResult_49 = cond_br %203#3, %197 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i64>
    %trueResult_50, %falseResult_51 = cond_br %203#2, %201#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink16"} : <i32>
    %trueResult_52, %falseResult_53 = cond_br %203#0, %177#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br30"} : <i1>, <i2>
    sink %falseResult_53 {handshake.name = "sink17"} : <i2>
    %trueResult_54, %falseResult_55 = cond_br %203#1, %result_44 {handshake.bb = 5 : ui32, handshake.name = "cond_br31"} : <i1>, <>
    %204 = mux %index_57 [%12, %falseResult_43, %falseResult_49] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i2>, [<i64>, <i64>, <i64>] to <i64>
    %205 = buffer %204, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer49"} : <i64>
    %206:2 = fork [2] %205 {handshake.bb = 6 : ui32, handshake.name = "fork41"} : <i64>
    %result_56, %index_57 = control_merge [%falseResult_3, %falseResult_41, %falseResult_55]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    sink %result_56 {handshake.name = "sink18"} : <>
    %207 = source {handshake.bb = 6 : ui32, handshake.name = "source12"} : <>
    %208 = constant %207 {handshake.bb = 6 : ui32, handshake.name = "constant27", value = 32 : i64} : <>, <i64>
    %209 = shrui %206#1, %208 {handshake.bb = 6 : ui32, handshake.name = "shrui10"} : <i64>
    %210 = xori %206#0, %209 {handshake.bb = 6 : ui32, handshake.name = "xori10"} : <i64>
    %211 = trunci %210 {handshake.bb = 6 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %211, %0#1 : <i32>, <>
  }
}

