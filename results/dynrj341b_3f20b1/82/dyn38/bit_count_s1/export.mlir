module {
  handshake.func @bit_count(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.000000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i64>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i64} : <>, <i64>
    %4 = cmpi eq, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i64>
    %5:3 = fork [3] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %5#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    %7 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %8 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %5#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i64>
    sink %trueResult_2 {handshake.name = "sink0"} : <i64>
    %9 = mux %16#0 [%7, %falseResult_5] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %12:4 = fork [4] %11 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %13 = mux %16#1 [%falseResult_3, %falseResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %15:2 = fork [2] %14 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i64>
    %result, %index = control_merge [%falseResult_1, %falseResult_7]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %16:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %18 = constant %17 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 1 : i32} : <>, <i32>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %20 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 2 : i32} : <>, <i32>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %22 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = 3 : i32} : <>, <i32>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %24 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 4 : i32} : <>, <i32>
    %25 = addi %12#3, %18 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %27 = constant %26 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = -1 : i64} : <>, <i64>
    %28 = buffer %15#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i64>
    %29 = addi %28, %27 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i64>
    %30 = buffer %15#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i64>
    %31 = buffer %29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i64>
    %32 = andi %30, %31 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i64>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i64>
    %34:5 = fork [5] %33 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i64>
    %35 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %36 = constant %35 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 0 : i64} : <>, <i64>
    %37 = buffer %34#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i64>
    %38 = cmpi eq, %37, %36 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %39:3 = fork [3] %38 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i1>
    %40 = addi %12#2, %20 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %41 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %42 = constant %41 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = -1 : i64} : <>, <i64>
    %43 = addi %34#3, %42 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %44 = buffer %34#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i64>
    %45 = buffer %43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i64>
    %46 = andi %44, %45 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i64>
    %47:4 = fork [4] %46 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i64>
    %48 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %49 = constant %48 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 0 : i64} : <>, <i64>
    %50 = cmpi eq, %47#3, %49 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %51 = select %39#2[%25, %40] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %52 = select %39#1[%34#1, %47#2] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %53 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %54 = constant %53 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 0 : i64} : <>, <i64>
    %55 = cmpi ne, %34#0, %54 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i64>
    %56 = buffer %50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i1>
    %57 = buffer %55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i1>
    %58 = andi %57, %56 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %59 = buffer %39#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %60 = ori %59, %58 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i1>
    %62:4 = fork [4] %61 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i1>
    %63 = addi %12#1, %22 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %64 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %65 = constant %64 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = -1 : i64} : <>, <i64>
    %66 = buffer %47#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i64>
    %67 = addi %66, %65 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %68 = buffer %47#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i64>
    %69 = buffer %67, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i64>
    %70 = andi %68, %69 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i64>
    %71 = buffer %70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i64>
    %72:4 = fork [4] %71 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i64>
    %73 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %74 = constant %73 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 0 : i64} : <>, <i64>
    %75 = cmpi eq, %72#3, %74 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i64>
    %76 = buffer %51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i32>
    %77 = buffer %63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i32>
    %78 = select %62#3[%76, %77] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %79 = buffer %52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i64>
    %80 = select %62#2[%79, %72#2] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %81 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %82 = constant %81 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = true} : <>, <i1>
    %83 = xori %62#1, %82 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %84 = andi %83, %75 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %85 = buffer %62#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i1>
    %86 = buffer %84, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i1>
    %87 = ori %85, %86 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %88:4 = fork [4] %87 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %89 = buffer %12#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %90 = addi %89, %24 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %91 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %92 = constant %91 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = -1 : i64} : <>, <i64>
    %93 = addi %72#1, %92 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i64>
    %94 = buffer %72#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i64>
    %95 = buffer %93, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i64>
    %96 = andi %94, %95 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i64>
    %97:2 = fork [2] %96 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %98 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %99 = constant %98 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 0 : i64} : <>, <i64>
    %100 = cmpi eq, %97#1, %99 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %101 = select %88#3[%78, %90] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %102 = select %88#2[%80, %97#0] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i64>
    %103 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %104 = constant %103 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %105 = xori %88#1, %104 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %106 = buffer %100, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i1>
    %107 = buffer %105, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i1>
    %108 = andi %107, %106 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %109 = buffer %88#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i1>
    %110 = ori %109, %108 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %111 = buffer %110, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i1>
    %112:3 = fork [3] %111 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i1>
    %113 = buffer %101, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %112#2, %113 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %114 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %trueResult_6, %falseResult_7 = cond_br %112#1, %114 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %115 = buffer %102, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i64>
    %trueResult_8, %falseResult_9 = cond_br %112#0, %115 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    sink %trueResult_8 {handshake.name = "sink1"} : <i64>
    %116 = mux %index_11 [%8, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %116, %0#1 : <i32>, <>
  }
}

