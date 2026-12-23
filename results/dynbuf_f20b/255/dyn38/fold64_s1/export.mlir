module {
  handshake.func @fold64(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["v", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.076923077000000006 : f64, "1" = 2.500000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [5 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i64>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = source {handshake.bb = 0 : ui32, handshake.name = "source1"} : <>
    %4 = trunci %1#0 {handshake.bb = 0 : ui32, handshake.name = "trunci2"} : <i64> to <i8>
    %5 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = -1 : i8} : <>, <i8>
    %6 = andi %4, %5 {handshake.bb = 0 : ui32, handshake.name = "andi0"} : <i8>
    %7 = buffer %6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer0"} : <i8>
    %8:2 = fork [2] %7 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i8>
    %9 = constant %3 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = 0 : i8} : <>, <i8>
    %10 = cmpi ugt, %8#1, %9 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i8>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer1"} : <i1>
    %12:4 = fork [4] %11 {handshake.bb = 0 : ui32, handshake.name = "fork3"} : <i1>
    %trueResult, %falseResult = cond_br %12#1, %1#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i64>
    sink %falseResult {handshake.name = "sink0"} : <i64>
    %trueResult_0, %falseResult_1 = cond_br %12#0, %8#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i8>
    sink %falseResult_1 {handshake.name = "sink1"} : <i8>
    %trueResult_2, %falseResult_3 = cond_br %12#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %13 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant5", value = -62129658859368977 : i57} : <>, <i57>
    %trueResult_4, %falseResult_5 = cond_br %12#3, %13 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <i57>
    sink %trueResult_4 {handshake.name = "sink2"} : <i57>
    %14 = extui %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i57> to <i64>
    %15 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i8>
    %16:3 = fork [3] %15 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i8>
    %17 = extui %16#2 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i8> to <i10>
    %18 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i10} : <>, <i10>
    %19 = trunci %16#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i8> to <i2>
    %20 = constant %23#1 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = -1 : i2} : <>, <i2>
    %21:3 = fork [3] %trueResult_2 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %23:2 = fork [2] %22 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %25 = addi %17, %18 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i10>
    %26 = andi %19, %20 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i2>
    %27 = constant %23#0 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 3 : i10} : <>, <i10>
    %28 = buffer %25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i10>
    %29 = cmpi ult, %28, %27 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i10>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i1>
    %31:6 = fork [6] %30 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %32 = constant %21#0 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = false} : <>, <i1>
    %33 = buffer %31#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %33, %32 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %34 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i1> to <i64>
    %trueResult_8, %falseResult_9 = cond_br %31#1, %trueResult {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i64>
    %35 = constant %21#1 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = -62129658859368977 : i57} : <>, <i57>
    %trueResult_10, %falseResult_11 = cond_br %31#3, %35 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i57>
    sink %falseResult_11 {handshake.name = "sink5"} : <i57>
    %36 = extui %trueResult_10 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i57> to <i64>
    %trueResult_12, %falseResult_13 = cond_br %31#5, %26 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i2>
    %trueResult_14, %falseResult_15 = cond_br %31#2, %21#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %trueResult_16, %falseResult_17 = cond_br %31#0, %16#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i8>
    sink %trueResult_16 {handshake.name = "sink6"} : <i8>
    %37 = buffer %falseResult_17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i8>
    %38 = extui %37 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i8> to <i9>
    %39 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i2>
    %40:2 = fork [2] %39 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i2>
    %41 = extui %40#0 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i2> to <i9>
    %42:3 = fork [3] %falseResult_15 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %43 = subi %38, %41 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i9>
    %44 = constant %42#0 {handshake.bb = 2 : ui32, handshake.name = "constant11", value = false} : <>, <i1>
    %45 = extui %44 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %46 = constant %42#1 {handshake.bb = 2 : ui32, handshake.name = "constant28", value = -62129658859368977 : i57} : <>, <i57>
    %47 = extui %46 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i57> to <i64>
    %48 = buffer %43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i9>
    %49 = mux %67#2 [%45, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %50 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i64>
    %51 = buffer %67#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i1>
    %52 = buffer %trueResult_20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer71"} : <i64>
    %53 = mux %51 [%50, %52] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i64>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i64>
    %56:5 = fork [5] %55 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i64>
    %57 = buffer %67#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i1>
    %58 = mux %57 [%47, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i64>
    %60:2 = fork [2] %59 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i64>
    %61 = mux %67#1 [%40#1, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i2>, <i2>] to <i2>
    %62 = mux %67#0 [%48, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i9>, <i9>] to <i9>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i9>
    %64 = buffer %63, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i9>
    %65:2 = fork [2] %64 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i9>
    %66 = extsi %65#1 {handshake.bb = 3 : ui32, handshake.name = "extsi0"} : <i9> to <i32>
    %result, %index = control_merge [%42#2, %trueResult_28]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %67:5 = fork [5] %index {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i1>
    %68 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %69 = constant %68 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 4 : i32} : <>, <i32>
    %70 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %71 = constant %70 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 11 : i64} : <>, <i64>
    %72:4 = fork [4] %71 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i64>
    %73 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %74 = constant %73 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 3 : i64} : <>, <i64>
    %75:4 = fork [4] %74 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i64>
    %76 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %77 = constant %76 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 7 : i64} : <>, <i64>
    %78:4 = fork [4] %77 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %79 = shli %60#1, %78#3 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i64>
    %80 = xori %56#4, %79 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i64>
    %81 = buffer %60#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i64>
    %82 = buffer %80, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i64>
    %83 = addi %81, %82 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i64>
    %84:3 = fork [3] %83 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i64>
    %85 = buffer %56#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i64>
    %86 = buffer %84#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i64>
    %87 = cmpi ult, %86, %85 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i64>
    %88 = buffer %56#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i64>
    %89 = shrui %88, %75#3 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i64>
    %90 = buffer %84#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i64>
    %91 = addi %90, %89 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i64>
    %92 = buffer %84#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i64>
    %93 = buffer %87, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i1>
    %94 = buffer %91, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i64>
    %95 = select %93[%94, %92] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %96:2 = fork [2] %95 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i64>
    %97 = shrui %56#1, %72#3 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i64>
    %98 = xori %56#0, %97 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i64>
    %99:5 = fork [5] %98 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i64>
    %100 = buffer %78#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i64>
    %101 = shli %96#1, %100 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %102 = buffer %99#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i64>
    %103 = xori %102, %101 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i64>
    %104 = buffer %96#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i64>
    %105 = buffer %103, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i64>
    %106 = addi %104, %105 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i64>
    %107:3 = fork [3] %106 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i64>
    %108 = buffer %99#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i64>
    %109 = buffer %107#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <i64>
    %110 = cmpi ult, %109, %108 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i64>
    %111 = buffer %99#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i64>
    %112 = shrui %111, %75#2 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i64>
    %113 = buffer %107#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <i64>
    %114 = addi %113, %112 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i64>
    %115 = buffer %107#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <i64>
    %116 = buffer %110, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer45"} : <i1>
    %117 = buffer %114, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer46"} : <i64>
    %118 = select %116[%117, %115] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %119:2 = fork [2] %118 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i64>
    %120 = shrui %99#1, %72#2 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i64>
    %121 = xori %99#0, %120 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i64>
    %122 = buffer %121, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer48"} : <i64>
    %123:5 = fork [5] %122 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i64>
    %124 = buffer %78#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i64>
    %125 = shli %119#1, %124 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %126 = xori %123#4, %125 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i64>
    %127 = buffer %119#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer47"} : <i64>
    %128 = buffer %126, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer51"} : <i64>
    %129 = addi %127, %128 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i64>
    %130:3 = fork [3] %129 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i64>
    %131 = buffer %123#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer50"} : <i64>
    %132 = buffer %130#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer54"} : <i64>
    %133 = cmpi ult, %132, %131 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i64>
    %134 = buffer %123#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer49"} : <i64>
    %135 = shrui %134, %75#1 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i64>
    %136 = buffer %130#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer53"} : <i64>
    %137 = addi %136, %135 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i64>
    %138 = buffer %130#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer52"} : <i64>
    %139 = buffer %133, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer55"} : <i1>
    %140 = buffer %137, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer56"} : <i64>
    %141 = select %139[%140, %138] {handshake.bb = 3 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %142:2 = fork [2] %141 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i64>
    %143 = buffer %72#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i64>
    %144 = shrui %123#1, %143 {handshake.bb = 3 : ui32, handshake.name = "shrui5"} : <i64>
    %145 = xori %123#0, %144 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i64>
    %146 = buffer %145, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer58"} : <i64>
    %147:5 = fork [5] %146 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i64>
    %148 = buffer %78#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i64>
    %149 = shli %142#1, %148 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i64>
    %150 = xori %147#4, %149 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i64>
    %151 = buffer %142#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer57"} : <i64>
    %152 = buffer %150, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer60"} : <i64>
    %153 = addi %151, %152 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i64>
    %154 = buffer %153, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer61"} : <i64>
    %155:3 = fork [3] %154 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i64>
    %156 = buffer %147#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer59"} : <i64>
    %157 = cmpi ult, %155#2, %156 {handshake.bb = 3 : ui32, handshake.name = "cmpi5"} : <i64>
    %158 = shrui %147#2, %75#0 {handshake.bb = 3 : ui32, handshake.name = "shrui6"} : <i64>
    %159 = buffer %158, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer64"} : <i64>
    %160 = addi %155#1, %159 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i64>
    %161 = buffer %155#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer62"} : <i64>
    %162 = buffer %157, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer63"} : <i1>
    %163 = buffer %160, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer65"} : <i64>
    %164 = select %162[%163, %161] {handshake.bb = 3 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %165 = buffer %72#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i64>
    %166 = shrui %147#1, %165 {handshake.bb = 3 : ui32, handshake.name = "shrui7"} : <i64>
    %167 = xori %147#0, %166 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i64>
    %168 = buffer %49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %169 = buffer %168, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %170 = addi %169, %69 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %171 = buffer %170, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer67"} : <i32>
    %172:2 = fork [2] %171 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %173 = cmpi ne, %172#1, %66 {handshake.bb = 3 : ui32, handshake.name = "cmpi6"} : <i32>
    %174 = buffer %173, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer69"} : <i1>
    %175:6 = fork [6] %174 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i1>
    %176 = buffer %172#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer68"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %175#5, %176 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %175#4, %167 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i64>
    %177 = buffer %164, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer66"} : <i64>
    %178 = buffer %175#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer70"} : <i1>
    %trueResult_22, %falseResult_23 = cond_br %178, %177 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i64>
    %179:2 = fork [2] %falseResult_23 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i64>
    %180 = buffer %61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i2>
    %181 = buffer %180, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i2>
    %trueResult_24, %falseResult_25 = cond_br %175#1, %181 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i2>
    %182 = buffer %65#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i9>
    %trueResult_26, %falseResult_27 = cond_br %175#0, %182 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i9>
    sink %falseResult_27 {handshake.name = "sink9"} : <i9>
    %183 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <>
    %trueResult_28, %falseResult_29 = cond_br %175#2, %183 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <>
    %184 = mux %190#1 [%34, %179#1] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %185 = mux %190#2 [%trueResult_8, %falseResult_21] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i64>, <i64>] to <i64>
    %186 = mux %190#3 [%36, %179#0] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i64>, <i64>] to <i64>
    %187 = mux %190#0 [%trueResult_12, %falseResult_25] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i2>, <i2>] to <i2>
    %188 = buffer %187, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer73"} : <i2>
    %189:2 = fork [2] %188 {handshake.bb = 4 : ui32, handshake.name = "fork30"} : <i2>
    %result_30, %index_31 = control_merge [%trueResult_14, %falseResult_29]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %190:4 = fork [4] %index_31 {handshake.bb = 4 : ui32, handshake.name = "fork31"} : <i1>
    %191:3 = fork [3] %result_30 {handshake.bb = 4 : ui32, handshake.name = "fork32"} : <>
    %192 = constant %191#0 {handshake.bb = 4 : ui32, handshake.name = "constant29", value = 0 : i2} : <>, <i2>
    %193 = cmpi ne, %189#1, %192 {handshake.bb = 4 : ui32, handshake.name = "cmpi7"} : <i2>
    %194:6 = fork [6] %193 {handshake.bb = 4 : ui32, handshake.name = "fork33"} : <i1>
    %195 = buffer %185, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer72"} : <i64>
    %trueResult_32, %falseResult_33 = cond_br %194#1, %195 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <i64>
    sink %falseResult_33 {handshake.name = "sink10"} : <i64>
    %trueResult_34, %falseResult_35 = cond_br %194#2, %186 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i64>
    sink %falseResult_35 {handshake.name = "sink11"} : <i64>
    %196 = constant %191#1 {handshake.bb = 4 : ui32, handshake.name = "constant30", value = false} : <>, <i1>
    %trueResult_36, %falseResult_37 = cond_br %194#5, %196 {handshake.bb = 4 : ui32, handshake.name = "cond_br23"} : <i1>, <i1>
    sink %falseResult_37 {handshake.name = "sink12"} : <i1>
    %197 = extui %trueResult_36 {handshake.bb = 4 : ui32, handshake.name = "extui8"} : <i1> to <i32>
    %trueResult_38, %falseResult_39 = cond_br %194#0, %189#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br24"} : <i1>, <i2>
    sink %falseResult_39 {handshake.name = "sink13"} : <i2>
    %trueResult_40, %falseResult_41 = cond_br %194#3, %191#2 {handshake.bb = 4 : ui32, handshake.name = "cond_br25"} : <i1>, <>
    %trueResult_42, %falseResult_43 = cond_br %194#4, %184 {handshake.bb = 4 : ui32, handshake.name = "cond_br26"} : <i1>, <i64>
    sink %trueResult_42 {handshake.name = "sink14"} : <i64>
    %198 = mux %211#1 [%trueResult_32, %trueResult_46] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i64>, <i64>] to <i64>
    %199 = buffer %198, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer74"} : <i64>
    %200 = buffer %199, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer75"} : <i64>
    %201:5 = fork [5] %200 {handshake.bb = 5 : ui32, handshake.name = "fork34"} : <i64>
    %202 = mux %211#2 [%trueResult_34, %trueResult_48] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i64>, <i64>] to <i64>
    %203 = buffer %202, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer78"} : <i64>
    %204:2 = fork [2] %203 {handshake.bb = 5 : ui32, handshake.name = "fork35"} : <i64>
    %205 = mux %211#3 [%197, %trueResult_50] {handshake.bb = 5 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %206 = mux %211#0 [%trueResult_38, %trueResult_52] {handshake.bb = 5 : ui32, handshake.name = "mux12"} : <i1>, [<i2>, <i2>] to <i2>
    %207 = buffer %206, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer82"} : <i2>
    %208 = buffer %207, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer83"} : <i2>
    %209:2 = fork [2] %208 {handshake.bb = 5 : ui32, handshake.name = "fork36"} : <i2>
    %210 = extui %209#1 {handshake.bb = 5 : ui32, handshake.name = "extui9"} : <i2> to <i32>
    %result_44, %index_45 = control_merge [%trueResult_40, %trueResult_54]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %211:4 = fork [4] %index_45 {handshake.bb = 5 : ui32, handshake.name = "fork37"} : <i1>
    %212 = source {handshake.bb = 5 : ui32, handshake.name = "source8"} : <>
    %213 = constant %212 {handshake.bb = 5 : ui32, handshake.name = "constant23", value = 1 : i32} : <>, <i32>
    %214 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %215 = constant %214 {handshake.bb = 5 : ui32, handshake.name = "constant24", value = 11 : i64} : <>, <i64>
    %216 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %217 = constant %216 {handshake.bb = 5 : ui32, handshake.name = "constant25", value = 3 : i64} : <>, <i64>
    %218 = source {handshake.bb = 5 : ui32, handshake.name = "source11"} : <>
    %219 = constant %218 {handshake.bb = 5 : ui32, handshake.name = "constant26", value = 7 : i64} : <>, <i64>
    %220 = shli %204#1, %219 {handshake.bb = 5 : ui32, handshake.name = "shli4"} : <i64>
    %221 = buffer %220, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer86"} : <i64>
    %222 = xori %201#4, %221 {handshake.bb = 5 : ui32, handshake.name = "xori8"} : <i64>
    %223 = buffer %204#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer79"} : <i64>
    %224 = buffer %222, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer87"} : <i64>
    %225 = addi %223, %224 {handshake.bb = 5 : ui32, handshake.name = "addi10"} : <i64>
    %226 = buffer %225, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer88"} : <i64>
    %227:3 = fork [3] %226 {handshake.bb = 5 : ui32, handshake.name = "fork38"} : <i64>
    %228 = buffer %201#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer77"} : <i64>
    %229 = cmpi ult, %227#2, %228 {handshake.bb = 5 : ui32, handshake.name = "cmpi8"} : <i64>
    %230 = shrui %201#2, %217 {handshake.bb = 5 : ui32, handshake.name = "shrui8"} : <i64>
    %231 = buffer %230, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer91"} : <i64>
    %232 = addi %227#1, %231 {handshake.bb = 5 : ui32, handshake.name = "addi11"} : <i64>
    %233 = buffer %227#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer89"} : <i64>
    %234 = buffer %229, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer90"} : <i1>
    %235 = buffer %232, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer92"} : <i64>
    %236 = select %234[%235, %233] {handshake.bb = 5 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %237 = shrui %201#1, %215 {handshake.bb = 5 : ui32, handshake.name = "shrui9"} : <i64>
    %238 = buffer %201#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer76"} : <i64>
    %239 = buffer %237, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer93"} : <i64>
    %240 = xori %238, %239 {handshake.bb = 5 : ui32, handshake.name = "xori9"} : <i64>
    %241 = buffer %205, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer80"} : <i32>
    %242 = buffer %241, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer81"} : <i32>
    %243 = addi %242, %213 {handshake.bb = 5 : ui32, handshake.name = "addi12"} : <i32>
    %244 = buffer %243, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer94"} : <i32>
    %245:2 = fork [2] %244 {handshake.bb = 5 : ui32, handshake.name = "fork39"} : <i32>
    %246 = cmpi ne, %245#1, %210 {handshake.bb = 5 : ui32, handshake.name = "cmpi9"} : <i32>
    %247 = buffer %246, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer96"} : <i1>
    %248:5 = fork [5] %247 {handshake.bb = 5 : ui32, handshake.name = "fork40"} : <i1>
    %trueResult_46, %falseResult_47 = cond_br %248#4, %240 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i64>
    sink %falseResult_47 {handshake.name = "sink15"} : <i64>
    %trueResult_48, %falseResult_49 = cond_br %248#3, %236 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i64>
    %249 = buffer %245#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer95"} : <i32>
    %trueResult_50, %falseResult_51 = cond_br %248#2, %249 {handshake.bb = 5 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink16"} : <i32>
    %250 = buffer %209#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer84"} : <i2>
    %trueResult_52, %falseResult_53 = cond_br %248#0, %250 {handshake.bb = 5 : ui32, handshake.name = "cond_br30"} : <i1>, <i2>
    sink %falseResult_53 {handshake.name = "sink17"} : <i2>
    %251 = buffer %result_44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer85"} : <>
    %trueResult_54, %falseResult_55 = cond_br %248#1, %251 {handshake.bb = 5 : ui32, handshake.name = "cond_br31"} : <i1>, <>
    %252 = mux %index_57 [%14, %falseResult_43, %falseResult_49] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i2>, [<i64>, <i64>, <i64>] to <i64>
    %253 = buffer %252, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer97"} : <i64>
    %254:2 = fork [2] %253 {handshake.bb = 6 : ui32, handshake.name = "fork41"} : <i64>
    %result_56, %index_57 = control_merge [%falseResult_3, %falseResult_41, %falseResult_55]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    sink %result_56 {handshake.name = "sink18"} : <>
    %255 = source {handshake.bb = 6 : ui32, handshake.name = "source12"} : <>
    %256 = constant %255 {handshake.bb = 6 : ui32, handshake.name = "constant27", value = 32 : i64} : <>, <i64>
    %257 = shrui %254#1, %256 {handshake.bb = 6 : ui32, handshake.name = "shrui10"} : <i64>
    %258 = xori %254#0, %257 {handshake.bb = 6 : ui32, handshake.name = "xori10"} : <i64>
    %259 = trunci %258 {handshake.bb = 6 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %259, %0#1 : <i32>, <>
  }
}

