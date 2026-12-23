module {
  handshake.func @bit_count(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.090909090999999997 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i64>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i64} : <>, <i64>
    %4 = cmpi eq, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i64>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer0"} : <i1>
    %6:3 = fork [3] %5 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %7 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %6#0, %7 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    %8 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %9 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %6#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %6#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i64>
    sink %trueResult_2 {handshake.name = "sink0"} : <i64>
    %10 = mux %18#0 [%8, %falseResult_5] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %13:4 = fork [4] %12 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %14 = mux %18#1 [%falseResult_3, %falseResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i64>
    %17:2 = fork [2] %16 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i64>
    %result, %index = control_merge [%falseResult_1, %falseResult_7]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %18:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %20 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 1 : i32} : <>, <i32>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %22 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 2 : i32} : <>, <i32>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %24 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = 3 : i32} : <>, <i32>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %26 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 4 : i32} : <>, <i32>
    %27 = addi %13#3, %20 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %29 = constant %28 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = -1 : i64} : <>, <i64>
    %30 = addi %17#1, %29 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i64>
    %31 = buffer %17#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i64>
    %32 = buffer %30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i64>
    %33 = andi %31, %32 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i64>
    %34 = buffer %33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i64>
    %35:5 = fork [5] %34 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i64>
    %36 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %37 = constant %36 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 0 : i64} : <>, <i64>
    %38 = cmpi eq, %35#4, %37 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %40:3 = fork [3] %39 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i1>
    %41 = addi %13#2, %22 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %42 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %43 = constant %42 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = -1 : i64} : <>, <i64>
    %44 = addi %35#3, %43 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %45 = buffer %35#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i64>
    %46 = buffer %44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i64>
    %47 = andi %45, %46 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i64>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i64>
    %49:4 = fork [4] %48 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i64>
    %50 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %51 = constant %50 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 0 : i64} : <>, <i64>
    %52 = cmpi eq, %49#3, %51 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %53 = buffer %27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %54 = buffer %41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i32>
    %55 = select %40#2[%53, %54] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %56 = buffer %49#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i64>
    %57 = select %40#1[%35#1, %56] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %58 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %59 = constant %58 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 0 : i64} : <>, <i64>
    %60 = cmpi ne, %35#0, %59 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i64>
    %61 = buffer %52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i1>
    %62 = buffer %60, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i1>
    %63 = andi %62, %61 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %64 = ori %40#0, %63 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %65 = buffer %64, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i1>
    %66:4 = fork [4] %65 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i1>
    %67 = addi %13#1, %24 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %68 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %69 = constant %68 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = -1 : i64} : <>, <i64>
    %70 = addi %49#1, %69 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %71 = buffer %49#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i64>
    %72 = buffer %70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i64>
    %73 = andi %71, %72 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i64>
    %74 = buffer %73, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i64>
    %75:4 = fork [4] %74 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i64>
    %76 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %77 = constant %76 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 0 : i64} : <>, <i64>
    %78 = cmpi eq, %75#3, %77 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i64>
    %79 = buffer %67, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i32>
    %80 = select %66#3[%55, %79] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %81 = select %66#2[%57, %75#2] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %82 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %83 = constant %82 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = true} : <>, <i1>
    %84 = xori %66#1, %83 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %85 = buffer %78, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i1>
    %86 = buffer %84, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i1>
    %87 = andi %86, %85 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %88 = buffer %66#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i1>
    %89 = ori %88, %87 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %90 = buffer %89, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i1>
    %91:4 = fork [4] %90 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %92 = addi %13#0, %26 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %93 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %94 = constant %93 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = -1 : i64} : <>, <i64>
    %95 = addi %75#1, %94 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i64>
    %96 = buffer %75#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i64>
    %97 = buffer %95, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i64>
    %98 = andi %96, %97 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i64>
    %99 = buffer %98, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i64>
    %100:2 = fork [2] %99 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %101 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %102 = constant %101 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 0 : i64} : <>, <i64>
    %103 = cmpi eq, %100#1, %102 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %104 = buffer %80, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i32>
    %105 = buffer %91#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i1>
    %106 = buffer %92, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i32>
    %107 = select %105[%104, %106] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %108 = buffer %81, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i64>
    %109 = select %91#2[%108, %100#0] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i64>
    %110 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %111 = constant %110 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %112 = xori %91#1, %111 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %113 = buffer %103, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i1>
    %114 = buffer %112, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i1>
    %115 = andi %114, %113 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %116 = buffer %91#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i1>
    %117 = buffer %115, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i1>
    %118 = ori %116, %117 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %119:3 = fork [3] %118 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %119#2, %107 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %120 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %trueResult_6, %falseResult_7 = cond_br %119#1, %120 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %121 = buffer %109, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i64>
    %trueResult_8, %falseResult_9 = cond_br %119#0, %121 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    sink %trueResult_8 {handshake.name = "sink1"} : <i64>
    %122 = mux %index_11 [%9, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %122, %0#1 : <i32>, <>
  }
}

