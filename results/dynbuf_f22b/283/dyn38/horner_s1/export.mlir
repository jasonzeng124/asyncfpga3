module {
  handshake.func @horner(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [6 : ui32]}>, resNames = ["out0", "end"]} {
    %0:4 = fork [4] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = constant %0#3 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %3 = cmpi sgt, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %4:4 = fork [4] %3 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %4#3, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %4#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink1"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %4#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %5 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %4#0, %5 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <i1>
    sink %trueResult_4 {handshake.name = "sink2"} : <i1>
    %6 = extui %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %7 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i32>
    %8:3 = fork [3] %7 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %9 = trunci %8#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i2>
    %10 = constant %13#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = -1 : i2} : <>, <i2>
    %11:2 = fork [2] %trueResult_2 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %12 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %13:2 = fork [2] %12 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %14 = constant %13#1 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 3 : i32} : <>, <i32>
    %15 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %16 = constant %15 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = -1 : i32} : <>, <i32>
    %17 = addi %8#2, %16 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %18 = andi %9, %10 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %19 = cmpi ult, %17, %14 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i1>
    %21:5 = fork [5] %20 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %22 = constant %11#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %21#1, %22 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %23 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %24:3 = fork [3] %23 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %21#4, %trueResult {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %21#0, %18 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i2>
    %trueResult_12, %falseResult_13 = cond_br %21#3, %11#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %trueResult_14, %falseResult_15 = cond_br %21#2, %8#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %trueResult_14 {handshake.name = "sink5"} : <i32>
    %25:2 = fork [2] %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i2>
    %26 = extui %25#1 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i2> to <i32>
    %27:2 = fork [2] %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %28 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %29 = constant %28 {handshake.bb = 2 : ui32, handshake.name = "constant11", value = 2 : i32} : <>, <i32>
    %30:2 = fork [2] %29 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %31 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %32 = constant %31 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = -4 : i32} : <>, <i32>
    %33 = subi %falseResult_15, %26 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %34:2 = fork [2] %33 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %35 = addi %34#1, %32 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %36 = shrui %35, %30#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %37 = shli %36, %30#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %38 = constant %27#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %39 = extui %38 {handshake.bb = 2 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %40:2 = fork [2] %39 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i32>
    %41 = mux %53#1 [%40#0, %trueResult_16] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %42 = buffer %41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i32>
    %43:5 = fork [5] %42 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %44 = mux %53#2 [%40#1, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %45 = mux %53#3 [%falseResult_9, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %46:5 = fork [5] %45 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %47 = mux %53#0 [%25#0, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i2>, <i2>] to <i2>
    %48 = mux %53#4 [%34#0, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %51:2 = fork [2] %50 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %52 = mux %53#5 [%37, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%27#1, %trueResult_28]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %53:6 = fork [6] %index {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %54 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %55 = constant %54 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 4 : i32} : <>, <i32>
    %56 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %57 = constant %56 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 1 : i32} : <>, <i32>
    %58 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %59 = constant %58 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 90 : i32} : <>, <i32>
    %60:4 = fork [4] %59 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %61 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %62 = constant %61 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 2 : i32} : <>, <i32>
    %63 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %64 = constant %63 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 3 : i32} : <>, <i32>
    %65 = muli %44, %46#4 {handshake.bb = 3 : ui32, handshake.name = "muli0"} : <i32>
    %66 = xori %43#4, %60#3 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %67 = addi %65, %66 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %68 = addi %43#3, %57 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %69 = buffer %46#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %70 = muli %67, %69 {handshake.bb = 3 : ui32, handshake.name = "muli1"} : <i32>
    %71 = xori %68, %60#2 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %72 = buffer %71, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %73 = addi %70, %72 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %74 = addi %43#2, %62 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %75 = buffer %46#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i32>
    %76 = muli %73, %75 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %77 = xori %74, %60#1 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %78 = buffer %76, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %79 = buffer %78, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %80 = buffer %77, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %81 = addi %79, %80 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %82 = addi %43#1, %64 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %83 = buffer %46#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i32>
    %84 = muli %81, %83 {handshake.bb = 3 : ui32, handshake.name = "muli3"} : <i32>
    %85 = xori %82, %60#0 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %86 = buffer %85, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %87 = addi %84, %86 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %88 = addi %43#0, %55 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %89 = buffer %88, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %90 = buffer %89, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %91:2 = fork [2] %90 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %92 = cmpi ne, %91#1, %51#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %93:7 = fork [7] %92 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %93#6, %91#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_17 {handshake.name = "sink7"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %93#5, %87 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %94 = buffer %46#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i32>
    %95 = buffer %94, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %93#4, %95 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %96 = buffer %47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i2>
    %97 = buffer %96, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i2>
    %trueResult_22, %falseResult_23 = cond_br %93#0, %97 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i2>
    %trueResult_24, %falseResult_25 = cond_br %93#3, %51#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %falseResult_25 {handshake.name = "sink8"} : <i32>
    %98 = buffer %52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %99 = buffer %98, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %93#2, %99 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    %100 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <>
    %101 = buffer %100, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <>
    %trueResult_28, %falseResult_29 = cond_br %93#1, %101 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <>
    %102 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %103 = constant %102 {handshake.bb = 4 : ui32, handshake.name = "constant19", value = 4 : i32} : <>, <i32>
    %104 = addi %falseResult_27, %103 {handshake.bb = 4 : ui32, handshake.name = "addi10"} : <i32>
    %105:2 = fork [2] %falseResult_19 {handshake.bb = 4 : ui32, handshake.name = "fork20"} : <i32>
    %106 = mux %113#1 [%24#0, %105#1] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %107 = mux %113#2 [%24#1, %104] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %108 = mux %113#3 [%24#2, %105#0] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %109 = mux %113#4 [%trueResult_8, %falseResult_21] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %110 = mux %113#0 [%trueResult_10, %falseResult_23] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i2>, <i2>] to <i2>
    %111:2 = fork [2] %110 {handshake.bb = 5 : ui32, handshake.name = "fork21"} : <i2>
    %112 = buffer %trueResult_12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer35"} : <>
    %result_30, %index_31 = control_merge [%112, %falseResult_29]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %113:5 = fork [5] %index_31 {handshake.bb = 5 : ui32, handshake.name = "fork22"} : <i1>
    %114:3 = fork [3] %result_30 {handshake.bb = 5 : ui32, handshake.name = "fork23"} : <>
    %115 = constant %114#0 {handshake.bb = 5 : ui32, handshake.name = "constant5", value = 0 : i2} : <>, <i2>
    %116 = cmpi ne, %111#1, %115 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i2>
    %117 = buffer %116, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer36"} : <i1>
    %118:7 = fork [7] %117 {handshake.bb = 5 : ui32, handshake.name = "fork24"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %118#1, %107 {handshake.bb = 5 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    sink %falseResult_33 {handshake.name = "sink10"} : <i32>
    %trueResult_34, %falseResult_35 = cond_br %118#2, %108 {handshake.bb = 5 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink11"} : <i32>
    %119 = constant %114#1 {handshake.bb = 5 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %trueResult_36, %falseResult_37 = cond_br %118#6, %119 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i1>
    sink %falseResult_37 {handshake.name = "sink12"} : <i1>
    %120 = extui %trueResult_36 {handshake.bb = 5 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %trueResult_38, %falseResult_39 = cond_br %118#3, %109 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink13"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %118#0, %111#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i2>
    sink %falseResult_41 {handshake.name = "sink14"} : <i2>
    %trueResult_42, %falseResult_43 = cond_br %118#4, %114#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %trueResult_44, %falseResult_45 = cond_br %118#5, %106 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %trueResult_44 {handshake.name = "sink15"} : <i32>
    %121 = mux %134#1 [%trueResult_32, %trueResult_48] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %122 = buffer %121, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer21"} : <i32>
    %123 = buffer %122, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer22"} : <i32>
    %124:2 = fork [2] %123 {handshake.bb = 6 : ui32, handshake.name = "fork25"} : <i32>
    %125 = mux %134#2 [%trueResult_34, %trueResult_50] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %126 = mux %134#3 [%120, %trueResult_52] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %127 = mux %134#4 [%trueResult_38, %trueResult_54] {handshake.bb = 6 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %128:2 = fork [2] %127 {handshake.bb = 6 : ui32, handshake.name = "fork26"} : <i32>
    %129 = mux %134#0 [%trueResult_40, %trueResult_56] {handshake.bb = 6 : ui32, handshake.name = "mux15"} : <i1>, [<i2>, <i2>] to <i2>
    %130 = buffer %129, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer27"} : <i2>
    %131 = buffer %130, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer28"} : <i2>
    %132:2 = fork [2] %131 {handshake.bb = 6 : ui32, handshake.name = "fork27"} : <i2>
    %133 = extui %132#1 {handshake.bb = 6 : ui32, handshake.name = "extui5"} : <i2> to <i32>
    %result_46, %index_47 = control_merge [%trueResult_42, %trueResult_58]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %134:5 = fork [5] %index_47 {handshake.bb = 6 : ui32, handshake.name = "fork28"} : <i1>
    %135 = source {handshake.bb = 6 : ui32, handshake.name = "source10"} : <>
    %136 = constant %135 {handshake.bb = 6 : ui32, handshake.name = "constant21", value = 1 : i32} : <>, <i32>
    %137:2 = fork [2] %136 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <i32>
    %138 = source {handshake.bb = 6 : ui32, handshake.name = "source11"} : <>
    %139 = constant %138 {handshake.bb = 6 : ui32, handshake.name = "constant22", value = 90 : i32} : <>, <i32>
    %140 = muli %125, %128#1 {handshake.bb = 6 : ui32, handshake.name = "muli4"} : <i32>
    %141 = xori %124#1, %139 {handshake.bb = 6 : ui32, handshake.name = "xori4"} : <i32>
    %142 = buffer %140, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer31"} : <i32>
    %143 = buffer %142, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer32"} : <i32>
    %144 = addi %143, %141 {handshake.bb = 6 : ui32, handshake.name = "addi11"} : <i32>
    %145 = addi %124#0, %137#1 {handshake.bb = 6 : ui32, handshake.name = "addi12"} : <i32>
    %146 = buffer %126, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer23"} : <i32>
    %147 = buffer %146, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer24"} : <i32>
    %148 = addi %147, %137#0 {handshake.bb = 6 : ui32, handshake.name = "addi13"} : <i32>
    %149:2 = fork [2] %148 {handshake.bb = 6 : ui32, handshake.name = "fork30"} : <i32>
    %150 = cmpi ne, %149#1, %133 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %151:6 = fork [6] %150 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i1>
    %trueResult_48, %falseResult_49 = cond_br %151#5, %145 {handshake.bb = 6 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %falseResult_49 {handshake.name = "sink16"} : <i32>
    %trueResult_50, %falseResult_51 = cond_br %151#4, %144 {handshake.bb = 6 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    %trueResult_52, %falseResult_53 = cond_br %151#3, %149#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    sink %falseResult_53 {handshake.name = "sink17"} : <i32>
    %152 = buffer %128#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer25"} : <i32>
    %153 = buffer %152, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer26"} : <i32>
    %trueResult_54, %falseResult_55 = cond_br %151#2, %153 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_55 {handshake.name = "sink18"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %151#0, %132#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i2>
    sink %falseResult_57 {handshake.name = "sink19"} : <i2>
    %154 = buffer %result_46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer29"} : <>
    %155 = buffer %154, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer30"} : <>
    %trueResult_58, %falseResult_59 = cond_br %151#1, %155 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <>
    %156 = mux %index_61 [%6, %falseResult_45, %falseResult_51] {handshake.bb = 7 : ui32, handshake.name = "mux16"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_60, %index_61 = control_merge [%falseResult_3, %falseResult_43, %falseResult_59]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    sink %result_60 {handshake.name = "sink20"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %156, %0#1 : <i32>, <>
  }
}

