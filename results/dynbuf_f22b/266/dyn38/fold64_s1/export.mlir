module {
  handshake.func @fold64(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["v", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i64>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = source {handshake.bb = 0 : ui32, handshake.name = "source1"} : <>
    %4 = trunci %1#0 {handshake.bb = 0 : ui32, handshake.name = "trunci2"} : <i64> to <i8>
    %5 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = -1 : i8} : <>, <i8>
    %6 = andi %4, %5 {handshake.bb = 0 : ui32, handshake.name = "andi0"} : <i8>
    %7 = buffer %6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 0 : ui32, handshake.name = "buffer57"} : <i8>
    %8:2 = fork [2] %7 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i8>
    %9 = constant %3 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = 0 : i8} : <>, <i8>
    %10 = cmpi ugt, %8#1, %9 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i8>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer58"} : <i1>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 0 : ui32, handshake.name = "buffer59"} : <i1>
    %13:4 = fork [4] %12 {handshake.bb = 0 : ui32, handshake.name = "fork3"} : <i1>
    %trueResult, %falseResult = cond_br %13#1, %1#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i64>
    sink %falseResult {handshake.name = "sink0"} : <i64>
    %trueResult_0, %falseResult_1 = cond_br %13#0, %8#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i8>
    sink %falseResult_1 {handshake.name = "sink1"} : <i8>
    %trueResult_2, %falseResult_3 = cond_br %13#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %14 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant5", value = -62129658859368977 : i57} : <>, <i57>
    %trueResult_4, %falseResult_5 = cond_br %13#3, %14 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <i57>
    sink %trueResult_4 {handshake.name = "sink2"} : <i57>
    %15 = extui %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i57> to <i64>
    %16 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i8>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <i8>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <i8>
    %19:3 = fork [3] %18 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i8>
    %20 = extui %19#2 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i8> to <i10>
    %21 = constant %28 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i10} : <>, <i10>
    %22 = trunci %19#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i8> to <i1>
    %23 = constant %27#1 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = true} : <>, <i1>
    %24 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <>
    %25:3 = fork [3] %24 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %27:2 = fork [2] %26 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %29 = addi %20, %21 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i10>
    %30 = andi %22, %23 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %31 = constant %27#0 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 1 : i10} : <>, <i10>
    %32 = buffer %29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i10>
    %33 = cmpi ult, %32, %31 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i10>
    %34 = buffer %33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer69"} : <i1>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer70"} : <i1>
    %36:6 = fork [6] %35 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %37 = constant %25#0 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %36#4, %37 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %38 = buffer %trueResult_6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer71"} : <i1>
    %39 = extui %38 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i1> to <i64>
    %40 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i64>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i64>
    %trueResult_8, %falseResult_9 = cond_br %36#1, %41 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i64>
    %42 = constant %25#1 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = -62129658859368977 : i57} : <>, <i57>
    %trueResult_10, %falseResult_11 = cond_br %36#3, %42 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i57>
    sink %falseResult_11 {handshake.name = "sink5"} : <i57>
    %43 = extui %trueResult_10 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i57> to <i64>
    %44 = buffer %30, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer68"} : <i1>
    %trueResult_12, %falseResult_13 = cond_br %36#5, %44 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i1>
    %trueResult_14, %falseResult_15 = cond_br %36#2, %25#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %trueResult_16, %falseResult_17 = cond_br %36#0, %19#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i8>
    sink %trueResult_16 {handshake.name = "sink6"} : <i8>
    %45 = extui %falseResult_17 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i8> to <i9>
    %46 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer75"} : <i1>
    %47:2 = fork [2] %46 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %48 = extui %47#0 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i1> to <i9>
    %49:3 = fork [3] %falseResult_15 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %50 = buffer %45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer77"} : <i9>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer78"} : <i9>
    %52 = buffer %48, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer79"} : <i9>
    %53 = subi %51, %52 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i9>
    %54 = constant %49#0 {handshake.bb = 2 : ui32, handshake.name = "constant25", value = false} : <>, <i1>
    %55 = extui %54 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %56 = constant %49#1 {handshake.bb = 2 : ui32, handshake.name = "constant26", value = -62129658859368977 : i57} : <>, <i57>
    %57 = extui %56 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i57> to <i64>
    %58 = buffer %trueResult_18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer50"} : <i32>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer51"} : <i32>
    %60 = mux %82#2 [%55, %59] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %61 = mux %82#3 [%falseResult_9, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i64>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i64>
    %64:5 = fork [5] %63 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i64>
    %65 = mux %82#4 [%57, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %66 = buffer %65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i64>
    %67 = buffer %66, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i64>
    %68:2 = fork [2] %67 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i64>
    %69 = buffer %trueResult_24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer52"} : <i1>
    %70 = buffer %69, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer53"} : <i1>
    %71 = mux %82#1 [%47#1, %70] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i1>, <i1>] to <i1>
    %72 = buffer %trueResult_26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer54"} : <i9>
    %73 = buffer %72, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer55"} : <i9>
    %74 = mux %82#0 [%53, %73] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i9>, <i9>] to <i9>
    %75 = buffer %74, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i9>
    %76 = buffer %75, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i9>
    %77:2 = fork [2] %76 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i9>
    %78 = extsi %77#1 {handshake.bb = 3 : ui32, handshake.name = "extsi0"} : <i9> to <i32>
    %79 = buffer %trueResult_28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer56"} : <>
    %result, %index = control_merge [%49#2, %79]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %80 = buffer %index, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i1>
    %81 = buffer %80, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i1>
    %82:5 = fork [5] %81 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i1>
    %83 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %84 = constant %83 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 2 : i32} : <>, <i32>
    %85 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %86 = constant %85 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 11 : i64} : <>, <i64>
    %87:2 = fork [2] %86 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i64>
    %88 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %89 = constant %88 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 3 : i64} : <>, <i64>
    %90:2 = fork [2] %89 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i64>
    %91 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %92 = constant %91 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 7 : i64} : <>, <i64>
    %93:2 = fork [2] %92 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %94 = shli %68#1, %93#1 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i64>
    %95 = xori %64#4, %94 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i64>
    %96 = buffer %68#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i64>
    %97 = buffer %96, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i64>
    %98 = buffer %95, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i64>
    %99 = buffer %98, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i64>
    %100 = addi %97, %99 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i64>
    %101:3 = fork [3] %100 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i64>
    %102 = buffer %64#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i64>
    %103 = buffer %101#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i64>
    %104 = buffer %103, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i64>
    %105 = cmpi ult, %104, %102 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i64>
    %106 = buffer %64#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i64>
    %107 = shrui %106, %90#1 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i64>
    %108 = buffer %101#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i64>
    %109 = buffer %108, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i64>
    %110 = addi %109, %107 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i64>
    %111 = buffer %101#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i64>
    %112 = buffer %110, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i64>
    %113 = buffer %112, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i64>
    %114 = select %105[%113, %111] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %115 = buffer %114, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i64>
    %116 = buffer %115, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i64>
    %117:2 = fork [2] %116 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i64>
    %118 = shrui %64#1, %87#1 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i64>
    %119 = xori %64#0, %118 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i64>
    %120 = buffer %119, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i64>
    %121 = buffer %120, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i64>
    %122:5 = fork [5] %121 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i64>
    %123 = buffer %93#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i64>
    %124 = shli %117#1, %123 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %125 = xori %122#4, %124 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i64>
    %126 = buffer %117#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i64>
    %127 = buffer %125, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i64>
    %128 = buffer %127, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i64>
    %129 = addi %126, %128 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i64>
    %130 = buffer %129, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i64>
    %131 = buffer %130, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i64>
    %132:3 = fork [3] %131 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i64>
    %133 = buffer %122#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i64>
    %134 = cmpi ult, %132#2, %133 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i64>
    %135 = buffer %122#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i64>
    %136 = shrui %135, %90#0 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i64>
    %137 = addi %132#1, %136 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i64>
    %138 = buffer %137, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i64>
    %139 = buffer %138, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i64>
    %140 = select %134[%139, %132#0] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %141 = buffer %87#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i64>
    %142 = shrui %122#1, %141 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i64>
    %143 = xori %122#0, %142 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i64>
    %144 = addi %60, %84 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %145 = buffer %144, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <i32>
    %146 = buffer %145, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer45"} : <i32>
    %147:2 = fork [2] %146 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %148 = cmpi ne, %147#1, %78 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %149:6 = fork [6] %148 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %149#5, %147#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %150 = buffer %143, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <i64>
    %151 = buffer %150, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <i64>
    %152 = buffer %149#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer48"} : <i1>
    %153 = buffer %152, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer49"} : <i1>
    %trueResult_20, %falseResult_21 = cond_br %153, %151 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i64>
    %154 = buffer %140, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i64>
    %155 = buffer %154, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i64>
    %156 = buffer %149#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer46"} : <i1>
    %157 = buffer %156, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer47"} : <i1>
    %trueResult_22, %falseResult_23 = cond_br %157, %155 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i64>
    %158:2 = fork [2] %falseResult_23 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i64>
    %159 = buffer %71, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i1>
    %trueResult_24, %falseResult_25 = cond_br %149#1, %159 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i1>
    %160 = buffer %77#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i9>
    %trueResult_26, %falseResult_27 = cond_br %149#0, %160 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i9>
    sink %falseResult_27 {handshake.name = "sink9"} : <i9>
    %161 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <>
    %162 = buffer %161, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <>
    %trueResult_28, %falseResult_29 = cond_br %149#2, %162 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <>
    %163 = mux %172#1 [%39, %158#1] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %164 = buffer %trueResult_8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer72"} : <i64>
    %165 = mux %172#2 [%164, %falseResult_21] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i64>, <i64>] to <i64>
    %166 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer73"} : <i64>
    %167 = mux %172#3 [%166, %158#0] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i64>, <i64>] to <i64>
    %168 = buffer %trueResult_12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer74"} : <i1>
    %169 = mux %172#0 [%168, %falseResult_25] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i1>, <i1>] to <i1>
    %170 = buffer %trueResult_14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer76"} : <>
    %result_30, %index_31 = control_merge [%170, %falseResult_29]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %171 = buffer %index_31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer85"} : <i1>
    %172:4 = fork [4] %171 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i1>
    %173 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %174 = constant %173 {handshake.bb = 4 : ui32, handshake.name = "constant27", value = false} : <>, <i1>
    %175 = buffer %169, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer83"} : <i1>
    %176 = cmpi ne, %175, %174 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i1>
    %177 = buffer %176, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer86"} : <i1>
    %178:4 = fork [4] %177 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i1>
    %179 = buffer %165, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer81"} : <i64>
    %trueResult_32, %falseResult_33 = cond_br %178#0, %179 {handshake.bb = 4 : ui32, handshake.name = "cond_br20"} : <i1>, <i64>
    sink %falseResult_33 {handshake.name = "sink10"} : <i64>
    %180 = buffer %167, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer82"} : <i64>
    %trueResult_34, %falseResult_35 = cond_br %178#1, %180 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <i64>
    sink %falseResult_35 {handshake.name = "sink11"} : <i64>
    %181 = buffer %result_30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer84"} : <>
    %trueResult_36, %falseResult_37 = cond_br %178#2, %181 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %182 = buffer %163, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer80"} : <i64>
    %trueResult_38, %falseResult_39 = cond_br %178#3, %182 {handshake.bb = 4 : ui32, handshake.name = "cond_br23"} : <i1>, <i64>
    sink %trueResult_38 {handshake.name = "sink12"} : <i64>
    %183 = buffer %trueResult_32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer87"} : <i64>
    %184 = buffer %183, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer90"} : <i64>
    %185 = buffer %184, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer91"} : <i64>
    %186:3 = fork [3] %185 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i64>
    %187 = buffer %trueResult_34, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer88"} : <i64>
    %188 = buffer %187, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer92"} : <i64>
    %189:2 = fork [2] %188 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i64>
    %190 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %191 = constant %190 {handshake.bb = 5 : ui32, handshake.name = "constant22", value = 3 : i64} : <>, <i64>
    %192 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %193 = constant %192 {handshake.bb = 5 : ui32, handshake.name = "constant23", value = 7 : i64} : <>, <i64>
    %194 = shli %189#1, %193 {handshake.bb = 5 : ui32, handshake.name = "shli2"} : <i64>
    %195 = buffer %194, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer94"} : <i64>
    %196 = xori %186#2, %195 {handshake.bb = 5 : ui32, handshake.name = "xori4"} : <i64>
    %197 = buffer %196, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer95"} : <i64>
    %198 = addi %189#0, %197 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i64>
    %199 = buffer %198, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer96"} : <i64>
    %200 = buffer %199, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer97"} : <i64>
    %201:3 = fork [3] %200 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i64>
    %202 = cmpi ult, %201#2, %186#1 {handshake.bb = 5 : ui32, handshake.name = "cmpi6"} : <i64>
    %203 = shrui %186#0, %191 {handshake.bb = 5 : ui32, handshake.name = "shrui4"} : <i64>
    %204 = buffer %203, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer99"} : <i64>
    %205 = addi %201#1, %204 {handshake.bb = 5 : ui32, handshake.name = "addi7"} : <i64>
    %206 = buffer %202, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer98"} : <i1>
    %207 = buffer %205, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer100"} : <i64>
    %208 = select %206[%207, %201#0] {handshake.bb = 5 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %209 = buffer %208, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer101"} : <i64>
    %210 = buffer %trueResult_36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer93"} : <>
    %211 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer61"} : <i64>
    %212 = buffer %falseResult_39, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer89"} : <i64>
    %213 = buffer %index_41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer104"} : <i2>
    %214 = buffer %213, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer105"} : <i2>
    %215 = mux %214 [%211, %212, %209] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i2>, [<i64>, <i64>, <i64>] to <i64>
    %216 = buffer %215, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer102"} : <i64>
    %217 = buffer %216, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer103"} : <i64>
    %218:2 = fork [2] %217 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <i64>
    %result_40, %index_41 = control_merge [%falseResult_3, %falseResult_37, %210]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    sink %result_40 {handshake.name = "sink14"} : <>
    %219 = source {handshake.bb = 6 : ui32, handshake.name = "source11"} : <>
    %220 = constant %219 {handshake.bb = 6 : ui32, handshake.name = "constant24", value = 32 : i64} : <>, <i64>
    %221 = shrui %218#1, %220 {handshake.bb = 6 : ui32, handshake.name = "shrui5"} : <i64>
    %222 = xori %218#0, %221 {handshake.bb = 6 : ui32, handshake.name = "xori5"} : <i64>
    %223 = trunci %222 {handshake.bb = 6 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %223, %0#1 : <i32>, <>
  }
}

