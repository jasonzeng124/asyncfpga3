module {
  handshake.func @branchloop(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.16666666999999999 : f64, "1" = 1.000000e-01 : f64, "2" = 0.076923077000000006 : f64, "3" = 0.33333332999999998 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [5 : ui32, 6 : ui32, 1 : ui32], "1" = [2 : ui32, 4 : ui32, 6 : ui32, 1 : ui32], "2" = [2 : ui32, 3 : ui32, 4 : ui32, 6 : ui32, 1 : ui32], "3" = [3 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 1 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer0"} : <i1>
    %6:3 = fork [3] %5 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %6#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %7 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult_0, %falseResult_1 = cond_br %6#0, %7 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i1>
    %8 = extui %falseResult_1 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %9 = extui %trueResult_0 {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_2, %falseResult_3 = cond_br %6#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %10 = mux %17#0 [%trueResult, %trueResult_28] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %12:2 = fork [2] %11 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %13 = buffer %12#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %14 = trunci %13 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %15 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = true} : <>, <i1>
    %16 = mux %17#1 [%9, %trueResult_30] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%trueResult_2, %trueResult_32]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %17:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %20 = andi %14, %15 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %21 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = false} : <>, <i1>
    %22 = buffer %20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %23 = cmpi eq, %22, %21 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %24 = buffer %23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %25:3 = fork [3] %24 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %26 = buffer %12#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %25#0, %26 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %27 = buffer %16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %28 = buffer %27, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %25#1, %28 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %29 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %trueResult_8, %falseResult_9 = cond_br %25#2, %29 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %30 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i32>
    %31:2 = fork [2] %30 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %32 = trunci %31#0 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i32> to <i2>
    %33 = constant %36#1 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = -1 : i2} : <>, <i2>
    %34 = buffer %falseResult_9, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <>
    %35 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %36:2 = fork [2] %35 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <>
    %37 = andi %32, %33 {handshake.bb = 2 : ui32, handshake.name = "andi1"} : <i2>
    %38 = buffer %36#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <>
    %39 = constant %38 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = -1 : i2} : <>, <i2>
    %40 = buffer %37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i2>
    %41 = cmpi eq, %40, %39 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i2>
    %42 = buffer %41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i1>
    %43:3 = fork [3] %42 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %44 = buffer %31#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %43#0, %44 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %45 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %43#1, %45 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_14, %falseResult_15 = cond_br %43#2, %34 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %46 = mux %48#0 [%trueResult_10, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %47 = mux %48#1 [%trueResult_12, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_16, %index_17 = control_merge [%trueResult_14, %trueResult_22]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %48:2 = fork [2] %index_17 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i1>
    %49 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %50:2 = fork [2] %49 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <>
    %51 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %52 = constant %51 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 1 : i32} : <>, <i32>
    %53:2 = fork [2] %52 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i32>
    %54 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %56 = shrsi %55, %53#1 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %57:2 = fork [2] %56 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %58 = trunci %57#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %59 = constant %50#1 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = -1 : i2} : <>, <i2>
    %60 = buffer %47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %62 = addi %61, %53#0 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i32>
    %63 = andi %58, %59 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i2>
    %64 = constant %50#0 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = -1 : i2} : <>, <i2>
    %65 = buffer %63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i2>
    %66 = buffer %64, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i2>
    %67 = cmpi eq, %65, %66 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i2>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i1>
    %69:3 = fork [3] %68 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i1>
    %70 = buffer %57#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %69#0, %70 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %71 = buffer %62, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %69#1, %71 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %72 = buffer %result_16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <>
    %trueResult_22, %falseResult_23 = cond_br %69#2, %72 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %73 = mux %75#0 [%falseResult_13, %falseResult_21] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %74 = mux %75#1 [%falseResult_11, %falseResult_19] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result_24, %index_25 = control_merge [%falseResult_15, %falseResult_23]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %75:2 = fork [2] %index_25 {handshake.bb = 4 : ui32, handshake.name = "fork14"} : <i1>
    %76 = source {handshake.bb = 4 : ui32, handshake.name = "source6"} : <>
    %77 = constant %76 {handshake.bb = 4 : ui32, handshake.name = "constant8", value = 1 : i32} : <>, <i32>
    %78 = buffer %74, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer28"} : <i32>
    %79 = buffer %78, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer29"} : <i32>
    %80 = addi %79, %77 {handshake.bb = 4 : ui32, handshake.name = "addi1"} : <i32>
    %81 = buffer %73, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer26"} : <i32>
    %82 = buffer %81, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer27"} : <i32>
    %83 = buffer %80, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer30"} : <i32>
    %84 = source {handshake.bb = 5 : ui32, handshake.name = "source7"} : <>
    %85 = constant %84 {handshake.bb = 5 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %86 = shrsi %trueResult_4, %85 {handshake.bb = 5 : ui32, handshake.name = "shrsi1"} : <i32>
    %87 = buffer %trueResult_6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer31"} : <i32>
    %88 = mux %95#0 [%82, %87] {handshake.bb = 6 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %89 = buffer %86, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer32"} : <i32>
    %90 = mux %95#1 [%83, %89] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %91 = buffer %90, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer36"} : <i32>
    %92:2 = fork [2] %91 {handshake.bb = 6 : ui32, handshake.name = "fork15"} : <i32>
    %93 = buffer %trueResult_8, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer33"} : <>
    %result_26, %index_27 = control_merge [%result_24, %93]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %94 = buffer %index_27, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer40"} : <i1>
    %95:2 = fork [2] %94 {handshake.bb = 6 : ui32, handshake.name = "fork16"} : <i1>
    %96 = source {handshake.bb = 6 : ui32, handshake.name = "source8"} : <>
    %97 = constant %96 {handshake.bb = 6 : ui32, handshake.name = "constant10", value = 1 : i32} : <>, <i32>
    %98:2 = fork [2] %97 {handshake.bb = 6 : ui32, handshake.name = "fork17"} : <i32>
    %99 = buffer %88, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer34"} : <i32>
    %100 = buffer %99, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer35"} : <i32>
    %101 = addi %100, %98#1 {handshake.bb = 6 : ui32, handshake.name = "addi2"} : <i32>
    %102 = buffer %92#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer38"} : <i32>
    %103 = cmpi sgt, %102, %98#0 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %104 = buffer %103, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer42"} : <i1>
    %105:3 = fork [3] %104 {handshake.bb = 6 : ui32, handshake.name = "fork18"} : <i1>
    %106 = buffer %92#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer37"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %105#2, %106 {handshake.bb = 6 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink3"} : <i32>
    %107 = buffer %101, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer41"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %105#1, %107 {handshake.bb = 6 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %108 = buffer %result_26, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer39"} : <>
    %trueResult_32, %falseResult_33 = cond_br %105#0, %108 {handshake.bb = 6 : ui32, handshake.name = "cond_br19"} : <i1>, <>
    %109 = mux %index_35 [%8, %falseResult_31] {handshake.bb = 7 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_34, %index_35 = control_merge [%falseResult_3, %falseResult_33]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>] to <>, <i1>
    sink %result_34 {handshake.name = "sink4"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %109, %0#1 : <i32>, <>
  }
}

