module {
  handshake.func @bit_count(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 2.000000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %10 = mux %17#0 [%8, %falseResult_5] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %13:4 = fork [4] %12 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %14 = mux %17#1 [%falseResult_3, %falseResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %16:2 = fork [2] %15 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i64>
    %result, %index = control_merge [%falseResult_1, %falseResult_7]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %17:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %19 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 1 : i32} : <>, <i32>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %21 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 2 : i32} : <>, <i32>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %23 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = 3 : i32} : <>, <i32>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %25 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 4 : i32} : <>, <i32>
    %26 = addi %13#3, %19 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %28 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = -1 : i64} : <>, <i64>
    %29 = addi %16#1, %28 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i64>
    %30 = andi %16#0, %29 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i64>
    %31 = buffer %30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i64>
    %32:5 = fork [5] %31 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i64>
    %33 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %34 = constant %33 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 0 : i64} : <>, <i64>
    %35 = cmpi eq, %32#4, %34 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %36 = buffer %35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %37:3 = fork [3] %36 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i1>
    %38 = addi %13#2, %21 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %39 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %40 = constant %39 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = -1 : i64} : <>, <i64>
    %41 = addi %32#3, %40 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %42 = andi %32#2, %41 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i64>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i64>
    %44:4 = fork [4] %43 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i64>
    %45 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %46 = constant %45 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 0 : i64} : <>, <i64>
    %47 = cmpi eq, %44#3, %46 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %48 = select %37#2[%26, %38] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %49 = buffer %44#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i64>
    %50 = select %37#1[%32#1, %49] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %51 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %52 = constant %51 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 0 : i64} : <>, <i64>
    %53 = buffer %32#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i64>
    %54 = cmpi ne, %53, %52 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i64>
    %55 = andi %54, %47 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %57 = ori %37#0, %56 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %58:4 = fork [4] %57 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i1>
    %59 = addi %13#1, %23 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %60 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %61 = constant %60 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = -1 : i64} : <>, <i64>
    %62 = addi %44#1, %61 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %63 = andi %44#0, %62 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i64>
    %64 = buffer %63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i64>
    %65:4 = fork [4] %64 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i64>
    %66 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %67 = constant %66 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 0 : i64} : <>, <i64>
    %68 = cmpi eq, %65#3, %67 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i64>
    %69 = select %58#3[%48, %59] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %70 = select %58#2[%50, %65#2] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %71 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %72 = constant %71 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = true} : <>, <i1>
    %73 = xori %58#1, %72 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %74 = andi %73, %68 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %75 = ori %58#0, %74 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %76 = buffer %75, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i1>
    %77:4 = fork [4] %76 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %78 = addi %13#0, %25 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %79 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %80 = constant %79 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = -1 : i64} : <>, <i64>
    %81 = addi %65#1, %80 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i64>
    %82 = andi %65#0, %81 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i64>
    %83 = buffer %82, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i64>
    %84:2 = fork [2] %83 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %85 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %86 = constant %85 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 0 : i64} : <>, <i64>
    %87 = cmpi eq, %84#1, %86 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %88 = buffer %69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i32>
    %89 = buffer %78, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i32>
    %90 = select %77#3[%88, %89] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %91 = select %77#2[%70, %84#0] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i64>
    %92 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %93 = constant %92 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %94 = xori %77#1, %93 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %95 = andi %94, %87 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %96 = ori %77#0, %95 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %97 = buffer %96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i1>
    %98:3 = fork [3] %97 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i1>
    %99 = buffer %90, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %98#2, %99 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %100 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <>
    %trueResult_6, %falseResult_7 = cond_br %98#1, %100 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %101 = buffer %91, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i64>
    %trueResult_8, %falseResult_9 = cond_br %98#0, %101 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    sink %trueResult_8 {handshake.name = "sink1"} : <i64>
    %102 = mux %index_11 [%9, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %102, %0#1 : <i32>, <>
  }
}

