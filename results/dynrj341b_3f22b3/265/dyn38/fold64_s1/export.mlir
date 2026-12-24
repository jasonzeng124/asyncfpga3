module {
  handshake.func @fold64(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["v", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i64>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = source {handshake.bb = 0 : ui32, handshake.name = "source1"} : <>
    %4 = trunci %1#0 {handshake.bb = 0 : ui32, handshake.name = "trunci2"} : <i64> to <i8>
    %5 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = -1 : i8} : <>, <i8>
    %6 = andi %4, %5 {handshake.bb = 0 : ui32, handshake.name = "andi0"} : <i8>
    %7 = buffer %6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer60"} : <i8>
    %8 = buffer %7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 0 : ui32, handshake.name = "buffer61"} : <i8>
    %9:2 = fork [2] %8 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i8>
    %10 = constant %3 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = 0 : i8} : <>, <i8>
    %11 = cmpi ugt, %9#1, %10 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i8>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer62"} : <i1>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 0 : ui32, handshake.name = "buffer63"} : <i1>
    %14:4 = fork [4] %13 {handshake.bb = 0 : ui32, handshake.name = "fork3"} : <i1>
    %trueResult, %falseResult = cond_br %14#1, %1#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i64>
    sink %falseResult {handshake.name = "sink0"} : <i64>
    %trueResult_0, %falseResult_1 = cond_br %14#0, %9#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i8>
    sink %falseResult_1 {handshake.name = "sink1"} : <i8>
    %trueResult_2, %falseResult_3 = cond_br %14#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %15 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant5", value = -62129658859368977 : i57} : <>, <i57>
    %trueResult_4, %falseResult_5 = cond_br %14#3, %15 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <i57>
    sink %trueResult_4 {handshake.name = "sink2"} : <i57>
    %16 = extui %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i57> to <i64>
    %17 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i8>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer68"} : <i8>
    %19:3 = fork [3] %18 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i8>
    %20 = extui %19#2 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i8> to <i10>
    %21 = constant %29 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i10} : <>, <i10>
    %22 = trunci %19#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i8> to <i1>
    %23 = constant %28#1 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = true} : <>, <i1>
    %24 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer69"} : <>
    %25 = buffer %24, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer70"} : <>
    %26:3 = fork [3] %25 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %28:2 = fork [2] %27 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <>
    %29 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %30 = addi %20, %21 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i10>
    %31 = andi %22, %23 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %32 = constant %28#0 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 1 : i10} : <>, <i10>
    %33 = buffer %30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer71"} : <i10>
    %34 = cmpi ult, %33, %32 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i10>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer73"} : <i1>
    %36 = buffer %35, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer74"} : <i1>
    %37:6 = fork [6] %36 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %38 = constant %26#0 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %37#4, %38 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %39 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i1> to <i64>
    %40 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <i64>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i64>
    %trueResult_8, %falseResult_9 = cond_br %37#1, %41 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i64>
    %42 = constant %26#1 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = -62129658859368977 : i57} : <>, <i57>
    %trueResult_10, %falseResult_11 = cond_br %37#3, %42 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i57>
    sink %falseResult_11 {handshake.name = "sink5"} : <i57>
    %43 = extui %trueResult_10 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i57> to <i64>
    %44 = buffer %31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer72"} : <i1>
    %trueResult_12, %falseResult_13 = cond_br %37#5, %44 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i1>
    %trueResult_14, %falseResult_15 = cond_br %37#2, %26#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %trueResult_16, %falseResult_17 = cond_br %37#0, %19#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i8>
    sink %trueResult_16 {handshake.name = "sink6"} : <i8>
    %45 = buffer %falseResult_17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer82"} : <i8>
    %46 = extui %45 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i8> to <i9>
    %47 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer80"} : <i1>
    %48:2 = fork [2] %47 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %49 = buffer %48#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer84"} : <i1>
    %50 = extui %49 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i1> to <i9>
    %51:3 = fork [3] %falseResult_15 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %52 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer83"} : <i9>
    %53 = subi %52, %50 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i9>
    %54 = constant %51#0 {handshake.bb = 2 : ui32, handshake.name = "constant25", value = false} : <>, <i1>
    %55 = extui %54 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %56 = constant %51#1 {handshake.bb = 2 : ui32, handshake.name = "constant26", value = -62129658859368977 : i57} : <>, <i57>
    %57 = extui %56 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i57> to <i64>
    %58 = mux %75#2 [%55, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %59 = buffer %trueResult_20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer56"} : <i64>
    %60 = buffer %59, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer57"} : <i64>
    %61 = mux %75#3 [%falseResult_9, %60] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i64>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i64>
    %64:5 = fork [5] %63 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i64>
    %65 = buffer %trueResult_22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer58"} : <i64>
    %66 = buffer %65, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer59"} : <i64>
    %67 = mux %75#4 [%57, %66] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %68:2 = fork [2] %67 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i64>
    %69 = mux %75#1 [%48#1, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i1>, <i1>] to <i1>
    %70 = mux %75#0 [%53, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i9>, <i9>] to <i9>
    %71:2 = fork [2] %70 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i9>
    %72 = extsi %71#1 {handshake.bb = 3 : ui32, handshake.name = "extsi0"} : <i9> to <i32>
    %result, %index = control_merge [%51#2, %trueResult_28]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %73 = buffer %index, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i1>
    %74 = buffer %73, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i1>
    %75:5 = fork [5] %74 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i1>
    %76 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %77 = constant %76 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 2 : i32} : <>, <i32>
    %78 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %79 = constant %78 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 11 : i64} : <>, <i64>
    %80:2 = fork [2] %79 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i64>
    %81 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %82 = constant %81 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 3 : i64} : <>, <i64>
    %83:2 = fork [2] %82 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i64>
    %84 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %85 = constant %84 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 7 : i64} : <>, <i64>
    %86:2 = fork [2] %85 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %87 = buffer %68#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i64>
    %88 = buffer %87, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i64>
    %89 = shli %88, %86#1 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i64>
    %90 = xori %64#4, %89 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i64>
    %91 = buffer %68#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i64>
    %92 = buffer %91, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i64>
    %93 = buffer %90, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i64>
    %94 = buffer %93, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i64>
    %95 = addi %92, %94 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i64>
    %96 = buffer %95, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i64>
    %97:3 = fork [3] %96 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i64>
    %98 = buffer %64#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i64>
    %99 = cmpi ult, %97#2, %98 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i64>
    %100 = buffer %64#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i64>
    %101 = shrui %100, %83#1 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i64>
    %102 = buffer %97#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i64>
    %103 = addi %102, %101 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i64>
    %104 = buffer %97#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i64>
    %105 = buffer %99, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i1>
    %106 = buffer %105, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i1>
    %107 = buffer %103, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i64>
    %108 = buffer %107, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i64>
    %109 = select %106[%108, %104] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %110:2 = fork [2] %109 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i64>
    %111 = shrui %64#1, %80#1 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i64>
    %112 = xori %64#0, %111 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i64>
    %113 = buffer %112, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i64>
    %114 = buffer %113, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i64>
    %115:5 = fork [5] %114 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i64>
    %116 = buffer %86#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i64>
    %117 = shli %110#1, %116 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %118 = buffer %117, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i64>
    %119 = buffer %118, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i64>
    %120 = xori %115#4, %119 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i64>
    %121 = buffer %110#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i64>
    %122 = buffer %120, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i64>
    %123 = addi %121, %122 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i64>
    %124 = buffer %123, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i64>
    %125 = buffer %124, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i64>
    %126:3 = fork [3] %125 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i64>
    %127 = buffer %115#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i64>
    %128 = cmpi ult, %126#2, %127 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i64>
    %129 = buffer %115#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i64>
    %130 = shrui %129, %83#0 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i64>
    %131 = addi %126#1, %130 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i64>
    %132 = buffer %126#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i64>
    %133 = buffer %128, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <i1>
    %134 = buffer %133, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <i1>
    %135 = buffer %131, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <i64>
    %136 = buffer %135, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer45"} : <i64>
    %137 = select %134[%136, %132] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %138 = buffer %80#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i64>
    %139 = shrui %115#1, %138 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i64>
    %140 = xori %115#0, %139 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i64>
    %141 = buffer %58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i32>
    %142 = buffer %141, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i32>
    %143 = addi %142, %77 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %144 = buffer %143, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer48"} : <i32>
    %145:2 = fork [2] %144 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %146 = buffer %72, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %147 = buffer %146, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %148 = cmpi ne, %145#1, %147 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %149 = buffer %148, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer51"} : <i1>
    %150 = buffer %149, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer52"} : <i1>
    %151:6 = fork [6] %150 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i1>
    %152 = buffer %145#0, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer49"} : <i32>
    %153 = buffer %152, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer50"} : <i32>
    %154 = buffer %151#5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer55"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %154, %153 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %155 = buffer %140, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer46"} : <i64>
    %156 = buffer %155, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer47"} : <i64>
    %trueResult_20, %falseResult_21 = cond_br %151#4, %156 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i64>
    %trueResult_22, %falseResult_23 = cond_br %151#3, %137 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i64>
    %157:2 = fork [2] %falseResult_23 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i64>
    %158 = buffer %69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i1>
    %159 = buffer %158, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i1>
    %160 = buffer %151#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer54"} : <i1>
    %trueResult_24, %falseResult_25 = cond_br %160, %159 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i1>
    %161 = buffer %71#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i9>
    %162 = buffer %161, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i9>
    %163 = buffer %151#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer53"} : <i1>
    %trueResult_26, %falseResult_27 = cond_br %163, %162 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i9>
    sink %falseResult_27 {handshake.name = "sink9"} : <i9>
    %164 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <>
    %165 = buffer %164, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <>
    %trueResult_28, %falseResult_29 = cond_br %151#2, %165 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <>
    %166 = buffer %39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer75"} : <i64>
    %167 = mux %177#1 [%166, %157#1] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %168 = buffer %trueResult_8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer76"} : <i64>
    %169 = mux %177#2 [%168, %falseResult_21] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i64>, <i64>] to <i64>
    %170 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer77"} : <i64>
    %171 = mux %177#3 [%170, %157#0] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i64>, <i64>] to <i64>
    %172 = buffer %trueResult_12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer78"} : <i1>
    %173 = buffer %172, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer79"} : <i1>
    %174 = mux %177#0 [%173, %falseResult_25] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i1>, <i1>] to <i1>
    %175 = buffer %trueResult_14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer81"} : <>
    %result_30, %index_31 = control_merge [%175, %falseResult_29]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %176 = buffer %index_31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer90"} : <i1>
    %177:4 = fork [4] %176 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i1>
    %178 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %179 = constant %178 {handshake.bb = 4 : ui32, handshake.name = "constant27", value = false} : <>, <i1>
    %180 = cmpi ne, %174, %179 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i1>
    %181 = buffer %180, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer91"} : <i1>
    %182 = buffer %181, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer92"} : <i1>
    %183:4 = fork [4] %182 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i1>
    %184 = buffer %169, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer86"} : <i64>
    %185 = buffer %184, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer87"} : <i64>
    %trueResult_32, %falseResult_33 = cond_br %183#0, %185 {handshake.bb = 4 : ui32, handshake.name = "cond_br20"} : <i1>, <i64>
    sink %falseResult_33 {handshake.name = "sink10"} : <i64>
    %186 = buffer %171, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer88"} : <i64>
    %trueResult_34, %falseResult_35 = cond_br %183#1, %186 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <i64>
    sink %falseResult_35 {handshake.name = "sink11"} : <i64>
    %187 = buffer %result_30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer89"} : <>
    %trueResult_36, %falseResult_37 = cond_br %183#2, %187 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %188 = buffer %167, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer85"} : <i64>
    %trueResult_38, %falseResult_39 = cond_br %183#3, %188 {handshake.bb = 4 : ui32, handshake.name = "cond_br23"} : <i1>, <i64>
    sink %trueResult_38 {handshake.name = "sink12"} : <i64>
    %189 = buffer %trueResult_32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer96"} : <i64>
    %190 = buffer %189, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer97"} : <i64>
    %191:3 = fork [3] %190 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i64>
    %192 = buffer %trueResult_34, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer93"} : <i64>
    %193 = buffer %192, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer98"} : <i64>
    %194:2 = fork [2] %193 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i64>
    %195 = buffer %trueResult_36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer94"} : <>
    %196 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %197 = constant %196 {handshake.bb = 5 : ui32, handshake.name = "constant22", value = 3 : i64} : <>, <i64>
    %198 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %199 = constant %198 {handshake.bb = 5 : ui32, handshake.name = "constant23", value = 7 : i64} : <>, <i64>
    %200 = shli %194#1, %199 {handshake.bb = 5 : ui32, handshake.name = "shli2"} : <i64>
    %201 = buffer %200, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer99"} : <i64>
    %202 = xori %191#2, %201 {handshake.bb = 5 : ui32, handshake.name = "xori4"} : <i64>
    %203 = buffer %202, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer100"} : <i64>
    %204 = addi %194#0, %203 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i64>
    %205 = buffer %204, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer101"} : <i64>
    %206 = buffer %205, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer102"} : <i64>
    %207:3 = fork [3] %206 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i64>
    %208 = cmpi ult, %207#2, %191#1 {handshake.bb = 5 : ui32, handshake.name = "cmpi6"} : <i64>
    %209 = shrui %191#0, %197 {handshake.bb = 5 : ui32, handshake.name = "shrui4"} : <i64>
    %210 = addi %207#1, %209 {handshake.bb = 5 : ui32, handshake.name = "addi7"} : <i64>
    %211 = buffer %208, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer103"} : <i1>
    %212 = buffer %210, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer104"} : <i64>
    %213 = buffer %212, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer105"} : <i64>
    %214 = select %211[%213, %207#0] {handshake.bb = 5 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %215 = buffer %214, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer106"} : <i64>
    %216 = buffer %16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer64"} : <i64>
    %217 = buffer %falseResult_39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer95"} : <i64>
    %218 = buffer %215, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer107"} : <i64>
    %219 = buffer %index_41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer110"} : <i2>
    %220 = mux %219 [%216, %217, %218] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i2>, [<i64>, <i64>, <i64>] to <i64>
    %221 = buffer %220, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer108"} : <i64>
    %222 = buffer %221, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer109"} : <i64>
    %223:2 = fork [2] %222 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <i64>
    %result_40, %index_41 = control_merge [%falseResult_3, %falseResult_37, %195]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    sink %result_40 {handshake.name = "sink14"} : <>
    %224 = source {handshake.bb = 6 : ui32, handshake.name = "source11"} : <>
    %225 = constant %224 {handshake.bb = 6 : ui32, handshake.name = "constant24", value = 32 : i64} : <>, <i64>
    %226 = shrui %223#1, %225 {handshake.bb = 6 : ui32, handshake.name = "shrui5"} : <i64>
    %227 = xori %223#0, %226 {handshake.bb = 6 : ui32, handshake.name = "xori5"} : <i64>
    %228 = trunci %227 {handshake.bb = 6 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %228, %0#1 : <i32>, <>
  }
}

