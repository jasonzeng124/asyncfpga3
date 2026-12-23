module {
  handshake.func @fold64(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["v", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.14285713999999999 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32]}>, resNames = ["out0", "end"]} {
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
    %trueResult, %falseResult = cond_br %12#1, %1#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i64>
    sink %falseResult {handshake.name = "sink0"} : <i64>
    %trueResult_0, %falseResult_1 = cond_br %12#0, %8#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i8>
    sink %falseResult_1 {handshake.name = "sink1"} : <i8>
    %trueResult_2, %falseResult_3 = cond_br %12#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %13 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant5", value = -62129658859368977 : i57} : <>, <i57>
    %trueResult_4, %falseResult_5 = cond_br %12#3, %13 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <i57>
    sink %trueResult_4 {handshake.name = "sink2"} : <i57>
    %14 = extui %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i57> to <i64>
    %15 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i8>
    %16:3 = fork [3] %15 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i8>
    %17 = extui %16#2 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i8> to <i10>
    %18 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i10} : <>, <i10>
    %19 = trunci %16#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i8> to <i1>
    %20 = constant %23#1 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = true} : <>, <i1>
    %21:3 = fork [3] %trueResult_2 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %23:2 = fork [2] %22 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %25 = addi %17, %18 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i10>
    %26 = andi %19, %20 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %27 = constant %23#0 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 1 : i10} : <>, <i10>
    %28 = buffer %25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i10>
    %29 = cmpi ult, %28, %27 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i10>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i1>
    %31:6 = fork [6] %30 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %32 = constant %21#0 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %31#4, %32 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %33 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i1> to <i64>
    %34 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
    %trueResult_8, %falseResult_9 = cond_br %31#1, %34 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i64>
    %35 = constant %21#1 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = -62129658859368977 : i57} : <>, <i57>
    %trueResult_10, %falseResult_11 = cond_br %31#3, %35 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i57>
    sink %falseResult_11 {handshake.name = "sink5"} : <i57>
    %36 = extui %trueResult_10 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i57> to <i64>
    %trueResult_12, %falseResult_13 = cond_br %31#5, %26 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i1>
    %trueResult_14, %falseResult_15 = cond_br %31#2, %21#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %trueResult_16, %falseResult_17 = cond_br %31#0, %16#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i8>
    sink %trueResult_16 {handshake.name = "sink6"} : <i8>
    %37 = buffer %falseResult_17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i8>
    %38 = extui %37 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i8> to <i9>
    %39 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i1>
    %40:2 = fork [2] %39 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %41 = extui %40#0 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i1> to <i9>
    %42:3 = fork [3] %falseResult_15 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %43 = subi %38, %41 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i9>
    %44 = constant %42#0 {handshake.bb = 2 : ui32, handshake.name = "constant25", value = false} : <>, <i1>
    %45 = extui %44 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %46 = constant %42#1 {handshake.bb = 2 : ui32, handshake.name = "constant26", value = -62129658859368977 : i57} : <>, <i57>
    %47 = extui %46 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i57> to <i64>
    %48 = buffer %43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i9>
    %49 = mux %64#2 [%45, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %50 = mux %64#3 [%falseResult_9, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i64>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i64>
    %53:5 = fork [5] %52 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i64>
    %54 = mux %64#4 [%47, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i64>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i64>
    %57:2 = fork [2] %56 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i64>
    %58 = mux %64#1 [%40#1, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i1>, <i1>] to <i1>
    %59 = mux %64#0 [%48, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i9>, <i9>] to <i9>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i9>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i9>
    %62:2 = fork [2] %61 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i9>
    %63 = extsi %62#1 {handshake.bb = 3 : ui32, handshake.name = "extsi0"} : <i9> to <i32>
    %result, %index = control_merge [%42#2, %trueResult_28]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %64:5 = fork [5] %index {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i1>
    %65 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %66 = constant %65 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 2 : i32} : <>, <i32>
    %67 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %68 = constant %67 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 11 : i64} : <>, <i64>
    %69:2 = fork [2] %68 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i64>
    %70 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %71 = constant %70 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 3 : i64} : <>, <i64>
    %72:2 = fork [2] %71 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i64>
    %73 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %74 = constant %73 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 7 : i64} : <>, <i64>
    %75:2 = fork [2] %74 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %76 = shli %57#1, %75#1 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i64>
    %77 = xori %53#4, %76 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i64>
    %78 = buffer %57#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i64>
    %79 = buffer %77, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i64>
    %80 = addi %78, %79 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i64>
    %81 = buffer %80, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i64>
    %82:3 = fork [3] %81 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i64>
    %83 = buffer %53#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i64>
    %84 = cmpi ult, %82#2, %83 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i64>
    %85 = shrui %53#2, %72#1 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i64>
    %86 = buffer %85, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i64>
    %87 = addi %82#1, %86 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i64>
    %88 = buffer %82#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i64>
    %89 = buffer %84, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i1>
    %90 = buffer %87, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i64>
    %91 = select %89[%90, %88] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %92:2 = fork [2] %91 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i64>
    %93 = shrui %53#1, %69#1 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i64>
    %94 = xori %53#0, %93 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i64>
    %95:5 = fork [5] %94 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i64>
    %96 = buffer %75#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i64>
    %97 = shli %92#1, %96 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %98 = buffer %95#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i64>
    %99 = xori %98, %97 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i64>
    %100 = buffer %92#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i64>
    %101 = buffer %99, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i64>
    %102 = addi %100, %101 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i64>
    %103 = buffer %102, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i64>
    %104:3 = fork [3] %103 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i64>
    %105 = buffer %95#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i64>
    %106 = cmpi ult, %104#2, %105 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i64>
    %107 = shrui %95#2, %72#0 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i64>
    %108 = buffer %107, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i64>
    %109 = addi %104#1, %108 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i64>
    %110 = buffer %104#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i64>
    %111 = buffer %106, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i1>
    %112 = buffer %109, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i64>
    %113 = select %111[%112, %110] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %114 = shrui %95#1, %69#0 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i64>
    %115 = xori %95#0, %114 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i64>
    %116 = buffer %49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %117 = buffer %116, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %118 = addi %117, %66 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %119 = buffer %118, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i32>
    %120:2 = fork [2] %119 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %121 = cmpi ne, %120#1, %63 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %122 = buffer %121, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <i1>
    %123:6 = fork [6] %122 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i1>
    %124 = buffer %120#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %123#5, %124 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %125 = buffer %115, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i64>
    %trueResult_20, %falseResult_21 = cond_br %123#4, %125 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i64>
    %trueResult_22, %falseResult_23 = cond_br %123#3, %113 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i64>
    %126 = buffer %falseResult_23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <i64>
    %127:2 = fork [2] %126 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i64>
    %128 = buffer %58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i1>
    %129 = buffer %128, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i1>
    %trueResult_24, %falseResult_25 = cond_br %123#1, %129 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i1>
    %130 = buffer %62#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i9>
    %trueResult_26, %falseResult_27 = cond_br %123#0, %130 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i9>
    sink %falseResult_27 {handshake.name = "sink9"} : <i9>
    %131 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <>
    %trueResult_28, %falseResult_29 = cond_br %123#2, %131 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <>
    %132 = mux %136#1 [%33, %127#1] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %133 = mux %136#2 [%trueResult_8, %falseResult_21] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i64>, <i64>] to <i64>
    %134 = mux %136#3 [%36, %127#0] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i64>, <i64>] to <i64>
    %135 = mux %136#0 [%trueResult_12, %falseResult_25] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i1>, <i1>] to <i1>
    %result_30, %index_31 = control_merge [%trueResult_14, %falseResult_29]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %136:4 = fork [4] %index_31 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i1>
    %137 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %138 = constant %137 {handshake.bb = 4 : ui32, handshake.name = "constant27", value = false} : <>, <i1>
    %139 = buffer %135, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer44"} : <i1>
    %140 = cmpi ne, %139, %138 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i1>
    %141:4 = fork [4] %140 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %141#0, %133 {handshake.bb = 4 : ui32, handshake.name = "cond_br20"} : <i1>, <i64>
    sink %falseResult_33 {handshake.name = "sink10"} : <i64>
    %trueResult_34, %falseResult_35 = cond_br %141#1, %134 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <i64>
    sink %falseResult_35 {handshake.name = "sink11"} : <i64>
    %trueResult_36, %falseResult_37 = cond_br %141#2, %result_30 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %trueResult_38, %falseResult_39 = cond_br %141#3, %132 {handshake.bb = 4 : ui32, handshake.name = "cond_br23"} : <i1>, <i64>
    sink %trueResult_38 {handshake.name = "sink12"} : <i64>
    %142 = buffer %trueResult_32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer45"} : <i64>
    %143:3 = fork [3] %142 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i64>
    %144 = buffer %trueResult_34, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer46"} : <i64>
    %145:2 = fork [2] %144 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i64>
    %146 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %147 = constant %146 {handshake.bb = 5 : ui32, handshake.name = "constant22", value = 3 : i64} : <>, <i64>
    %148 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %149 = constant %148 {handshake.bb = 5 : ui32, handshake.name = "constant23", value = 7 : i64} : <>, <i64>
    %150 = shli %145#1, %149 {handshake.bb = 5 : ui32, handshake.name = "shli2"} : <i64>
    %151 = xori %143#2, %150 {handshake.bb = 5 : ui32, handshake.name = "xori4"} : <i64>
    %152 = buffer %151, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer47"} : <i64>
    %153 = addi %145#0, %152 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i64>
    %154 = buffer %153, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer48"} : <i64>
    %155:3 = fork [3] %154 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i64>
    %156 = cmpi ult, %155#2, %143#1 {handshake.bb = 5 : ui32, handshake.name = "cmpi6"} : <i64>
    %157 = shrui %143#0, %147 {handshake.bb = 5 : ui32, handshake.name = "shrui4"} : <i64>
    %158 = addi %155#1, %157 {handshake.bb = 5 : ui32, handshake.name = "addi7"} : <i64>
    %159 = buffer %156, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer49"} : <i1>
    %160 = buffer %158, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer50"} : <i64>
    %161 = select %159[%160, %155#0] {handshake.bb = 5 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %162 = mux %index_41 [%14, %falseResult_39, %161] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i2>, [<i64>, <i64>, <i64>] to <i64>
    %163 = buffer %162, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer51"} : <i64>
    %164:2 = fork [2] %163 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <i64>
    %result_40, %index_41 = control_merge [%falseResult_3, %falseResult_37, %trueResult_36]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    sink %result_40 {handshake.name = "sink14"} : <>
    %165 = source {handshake.bb = 6 : ui32, handshake.name = "source11"} : <>
    %166 = constant %165 {handshake.bb = 6 : ui32, handshake.name = "constant24", value = 32 : i64} : <>, <i64>
    %167 = shrui %164#1, %166 {handshake.bb = 6 : ui32, handshake.name = "shrui5"} : <i64>
    %168 = xori %164#0, %167 {handshake.bb = 6 : ui32, handshake.name = "xori5"} : <i64>
    %169 = trunci %168 {handshake.bb = 6 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %169, %0#1 : <i32>, <>
  }
}

