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
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer36"} : <i1>
    %11:4 = fork [4] %10 {handshake.bb = 0 : ui32, handshake.name = "fork3"} : <i1>
    %trueResult, %falseResult = cond_br %11#1, %1#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i64>
    sink %falseResult {handshake.name = "sink0"} : <i64>
    %trueResult_0, %falseResult_1 = cond_br %11#0, %7#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i8>
    sink %falseResult_1 {handshake.name = "sink1"} : <i8>
    %trueResult_2, %falseResult_3 = cond_br %11#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %12 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant5", value = -62129658859368977 : i57} : <>, <i57>
    %trueResult_4, %falseResult_5 = cond_br %11#3, %12 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <i57>
    sink %trueResult_4 {handshake.name = "sink2"} : <i57>
    %13 = extui %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i57> to <i64>
    %14 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i8>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i8>
    %16:3 = fork [3] %15 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i8>
    %17 = extui %16#2 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i8> to <i10>
    %18 = constant %26 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i10} : <>, <i10>
    %19 = trunci %16#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i8> to <i1>
    %20 = constant %25#1 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = true} : <>, <i1>
    %21 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <>
    %22 = buffer %21, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <>
    %23:3 = fork [3] %22 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %25:2 = fork [2] %24 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %27 = addi %17, %18 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i10>
    %28 = andi %19, %20 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %29 = constant %25#0 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 1 : i10} : <>, <i10>
    %30 = cmpi ult, %27, %29 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i10>
    %31 = buffer %30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i1>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i1>
    %33:6 = fork [6] %32 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %34 = constant %23#0 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %33#4, %34 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %35 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i1> to <i64>
    %36 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i64>
    %37 = buffer %36, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i64>
    %trueResult_8, %falseResult_9 = cond_br %33#1, %37 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i64>
    %38 = constant %23#1 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = -62129658859368977 : i57} : <>, <i57>
    %trueResult_10, %falseResult_11 = cond_br %33#3, %38 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i57>
    sink %falseResult_11 {handshake.name = "sink5"} : <i57>
    %39 = extui %trueResult_10 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i57> to <i64>
    %trueResult_12, %falseResult_13 = cond_br %33#5, %28 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i1>
    %trueResult_14, %falseResult_15 = cond_br %33#2, %23#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %trueResult_16, %falseResult_17 = cond_br %33#0, %16#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i8>
    sink %trueResult_16 {handshake.name = "sink6"} : <i8>
    %40 = buffer %falseResult_17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer48"} : <i8>
    %41 = extui %40 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i8> to <i9>
    %42 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer49"} : <i1>
    %43:2 = fork [2] %42 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %44 = extui %43#0 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i1> to <i9>
    %45:3 = fork [3] %falseResult_15 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %46 = subi %41, %44 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i9>
    %47 = constant %45#0 {handshake.bb = 2 : ui32, handshake.name = "constant25", value = false} : <>, <i1>
    %48 = extui %47 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %49 = constant %45#1 {handshake.bb = 2 : ui32, handshake.name = "constant26", value = -62129658859368977 : i57} : <>, <i57>
    %50 = extui %49 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i57> to <i64>
    %51 = buffer %trueResult_18, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i32>
    %52 = mux %73#2 [%48, %51] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %53 = buffer %trueResult_20, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i64>
    %54 = mux %73#3 [%falseResult_9, %53] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i64>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i64>
    %57:5 = fork [5] %56 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i64>
    %58 = mux %73#4 [%50, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i64>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i64>
    %61:2 = fork [2] %60 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i64>
    %62 = buffer %73#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i1>
    %63 = buffer %trueResult_24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i1>
    %64 = buffer %63, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i1>
    %65 = mux %62 [%43#1, %64] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i1>, <i1>] to <i1>
    %66 = buffer %trueResult_26, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i9>
    %67 = mux %73#0 [%46, %66] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i9>, <i9>] to <i9>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i9>
    %69 = buffer %68, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i9>
    %70:2 = fork [2] %69 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i9>
    %71 = extsi %70#1 {handshake.bb = 3 : ui32, handshake.name = "extsi0"} : <i9> to <i32>
    %72 = buffer %trueResult_28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <>
    %result, %index = control_merge [%45#2, %72]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %73:5 = fork [5] %index {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i1>
    %74 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %75 = constant %74 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 2 : i32} : <>, <i32>
    %76 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %77 = constant %76 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 11 : i64} : <>, <i64>
    %78:2 = fork [2] %77 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i64>
    %79 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %80 = constant %79 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 3 : i64} : <>, <i64>
    %81:2 = fork [2] %80 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i64>
    %82 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %83 = constant %82 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 7 : i64} : <>, <i64>
    %84:2 = fork [2] %83 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %85 = buffer %84#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i64>
    %86 = shli %61#1, %85 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i64>
    %87 = xori %57#4, %86 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i64>
    %88 = addi %61#0, %87 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i64>
    %89 = buffer %88, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i64>
    %90 = buffer %89, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i64>
    %91:3 = fork [3] %90 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i64>
    %92 = buffer %57#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i64>
    %93 = cmpi ult, %91#2, %92 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i64>
    %94 = buffer %57#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i64>
    %95 = shrui %94, %81#1 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i64>
    %96 = addi %91#1, %95 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i64>
    %97 = select %93[%96, %91#0] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %98 = buffer %97, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i64>
    %99 = buffer %98, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i64>
    %100:2 = fork [2] %99 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i64>
    %101 = shrui %57#1, %78#1 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i64>
    %102 = xori %57#0, %101 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i64>
    %103 = buffer %102, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i64>
    %104 = buffer %103, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i64>
    %105:5 = fork [5] %104 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i64>
    %106 = buffer %84#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i64>
    %107 = shli %100#1, %106 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %108 = buffer %107, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i64>
    %109 = xori %105#4, %108 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i64>
    %110 = buffer %100#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i64>
    %111 = addi %110, %109 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i64>
    %112 = buffer %111, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i64>
    %113 = buffer %112, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i64>
    %114:3 = fork [3] %113 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i64>
    %115 = buffer %105#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i64>
    %116 = cmpi ult, %114#2, %115 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i64>
    %117 = buffer %81#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i64>
    %118 = shrui %105#2, %117 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i64>
    %119 = buffer %118, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i64>
    %120 = buffer %119, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i64>
    %121 = addi %114#1, %120 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i64>
    %122 = select %116[%121, %114#0] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %123 = buffer %78#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i64>
    %124 = shrui %105#1, %123 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i64>
    %125 = xori %105#0, %124 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i64>
    %126 = addi %52, %75 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %127 = buffer %126, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i32>
    %128 = buffer %127, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %129:2 = fork [2] %128 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %130 = cmpi ne, %129#1, %71 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %131:6 = fork [6] %130 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %131#5, %129#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %131#4, %125 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i64>
    %132 = buffer %131#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i1>
    %trueResult_22, %falseResult_23 = cond_br %132, %122 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i64>
    %133:2 = fork [2] %falseResult_23 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i64>
    %trueResult_24, %falseResult_25 = cond_br %131#1, %65 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i1>
    %trueResult_26, %falseResult_27 = cond_br %131#0, %70#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i9>
    sink %falseResult_27 {handshake.name = "sink9"} : <i9>
    %134 = buffer %result, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <>
    %trueResult_28, %falseResult_29 = cond_br %131#2, %134 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <>
    %135 = mux %141#1 [%35, %133#1] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %136 = mux %141#2 [%trueResult_8, %falseResult_21] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i64>, <i64>] to <i64>
    %137 = mux %141#3 [%39, %133#0] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i64>, <i64>] to <i64>
    %138 = buffer %trueResult_12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer46"} : <i1>
    %139 = mux %141#0 [%138, %falseResult_25] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i1>, <i1>] to <i1>
    %140 = buffer %trueResult_14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer47"} : <>
    %result_30, %index_31 = control_merge [%140, %falseResult_29]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %141:4 = fork [4] %index_31 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i1>
    %142 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %143 = constant %142 {handshake.bb = 4 : ui32, handshake.name = "constant27", value = false} : <>, <i1>
    %144 = cmpi ne, %139, %143 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i1>
    %145 = buffer %144, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer50"} : <i1>
    %146 = buffer %145, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer51"} : <i1>
    %147:4 = fork [4] %146 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %147#0, %136 {handshake.bb = 4 : ui32, handshake.name = "cond_br20"} : <i1>, <i64>
    sink %falseResult_33 {handshake.name = "sink10"} : <i64>
    %trueResult_34, %falseResult_35 = cond_br %147#1, %137 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <i64>
    sink %falseResult_35 {handshake.name = "sink11"} : <i64>
    %trueResult_36, %falseResult_37 = cond_br %147#2, %result_30 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %trueResult_38, %falseResult_39 = cond_br %147#3, %135 {handshake.bb = 4 : ui32, handshake.name = "cond_br23"} : <i1>, <i64>
    sink %trueResult_38 {handshake.name = "sink12"} : <i64>
    %148 = buffer %trueResult_32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer54"} : <i64>
    %149 = buffer %148, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer55"} : <i64>
    %150:3 = fork [3] %149 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i64>
    %151 = buffer %trueResult_34, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer52"} : <i64>
    %152 = buffer %151, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer56"} : <i64>
    %153:2 = fork [2] %152 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i64>
    %154 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %155 = constant %154 {handshake.bb = 5 : ui32, handshake.name = "constant22", value = 3 : i64} : <>, <i64>
    %156 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %157 = constant %156 {handshake.bb = 5 : ui32, handshake.name = "constant23", value = 7 : i64} : <>, <i64>
    %158 = shli %153#1, %157 {handshake.bb = 5 : ui32, handshake.name = "shli2"} : <i64>
    %159 = xori %150#2, %158 {handshake.bb = 5 : ui32, handshake.name = "xori4"} : <i64>
    %160 = buffer %159, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer57"} : <i64>
    %161 = addi %153#0, %160 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i64>
    %162 = buffer %161, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer58"} : <i64>
    %163:3 = fork [3] %162 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i64>
    %164 = cmpi ult, %163#2, %150#1 {handshake.bb = 5 : ui32, handshake.name = "cmpi6"} : <i64>
    %165 = shrui %150#0, %155 {handshake.bb = 5 : ui32, handshake.name = "shrui4"} : <i64>
    %166 = addi %163#1, %165 {handshake.bb = 5 : ui32, handshake.name = "addi7"} : <i64>
    %167 = select %164[%166, %163#0] {handshake.bb = 5 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %168 = buffer %167, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer59"} : <i64>
    %169 = buffer %13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer37"} : <i64>
    %170 = buffer %falseResult_39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer53"} : <i64>
    %171 = buffer %index_41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer61"} : <i2>
    %172 = mux %171 [%169, %170, %168] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i2>, [<i64>, <i64>, <i64>] to <i64>
    %173 = buffer %172, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer60"} : <i64>
    %174:2 = fork [2] %173 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <i64>
    %result_40, %index_41 = control_merge [%falseResult_3, %falseResult_37, %trueResult_36]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    sink %result_40 {handshake.name = "sink14"} : <>
    %175 = source {handshake.bb = 6 : ui32, handshake.name = "source11"} : <>
    %176 = constant %175 {handshake.bb = 6 : ui32, handshake.name = "constant24", value = 32 : i64} : <>, <i64>
    %177 = shrui %174#1, %176 {handshake.bb = 6 : ui32, handshake.name = "shrui5"} : <i64>
    %178 = xori %174#0, %177 {handshake.bb = 6 : ui32, handshake.name = "xori5"} : <i64>
    %179 = trunci %178 {handshake.bb = 6 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %179, %0#1 : <i32>, <>
  }
}

