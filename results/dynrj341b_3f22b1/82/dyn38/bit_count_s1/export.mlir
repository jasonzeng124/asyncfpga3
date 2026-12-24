module {
  handshake.func @bit_count(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %9 = mux %17#0 [%7, %falseResult_5] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %12:4 = fork [4] %11 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %13 = mux %17#1 [%falseResult_3, %falseResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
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
    %26 = addi %12#3, %19 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %28 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = -1 : i64} : <>, <i64>
    %29 = addi %16#1, %28 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i64>
    %30 = andi %16#0, %29 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i64>
    %31:5 = fork [5] %30 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i64>
    %32 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %33 = constant %32 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 0 : i64} : <>, <i64>
    %34 = cmpi eq, %31#4, %33 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %35:3 = fork [3] %34 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i1>
    %36 = addi %12#2, %21 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %37 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %38 = constant %37 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = -1 : i64} : <>, <i64>
    %39 = addi %31#3, %38 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %40 = andi %31#2, %39 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i64>
    %41:4 = fork [4] %40 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i64>
    %42 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %43 = constant %42 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 0 : i64} : <>, <i64>
    %44 = cmpi eq, %41#3, %43 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %45 = buffer %35#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i1>
    %46 = select %45[%26, %36] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %47 = select %35#1[%31#1, %41#2] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %48 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %49 = constant %48 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 0 : i64} : <>, <i64>
    %50 = cmpi ne, %31#0, %49 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i64>
    %51 = andi %50, %44 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %52 = ori %35#0, %51 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %55:4 = fork [4] %54 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i1>
    %56 = addi %12#1, %23 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %57 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %58 = constant %57 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = -1 : i64} : <>, <i64>
    %59 = addi %41#1, %58 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %60 = andi %41#0, %59 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i64>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i64>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i64>
    %63:4 = fork [4] %62 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i64>
    %64 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %65 = constant %64 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 0 : i64} : <>, <i64>
    %66 = cmpi eq, %63#3, %65 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i64>
    %67 = select %55#3[%46, %56] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %68 = select %55#2[%47, %63#2] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %69 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %70 = constant %69 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = true} : <>, <i1>
    %71 = xori %55#1, %70 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %72 = andi %71, %66 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %73 = ori %55#0, %72 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %74:4 = fork [4] %73 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %75 = addi %12#0, %25 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %76 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %77 = constant %76 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = -1 : i64} : <>, <i64>
    %78 = addi %63#1, %77 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i64>
    %79 = andi %63#0, %78 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i64>
    %80:2 = fork [2] %79 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %81 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %82 = constant %81 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 0 : i64} : <>, <i64>
    %83 = cmpi eq, %80#1, %82 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %84 = select %74#3[%67, %75] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %85 = select %74#2[%68, %80#0] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i64>
    %86 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %87 = constant %86 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %88 = xori %74#1, %87 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %89 = andi %88, %83 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %90 = ori %74#0, %89 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %91 = buffer %90, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %92:3 = fork [3] %91 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %92#2, %84 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %93 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <>
    %94 = buffer %93, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %trueResult_6, %falseResult_7 = cond_br %92#1, %94 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %92#0, %85 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    sink %trueResult_8 {handshake.name = "sink1"} : <i64>
    %95 = mux %index_11 [%8, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %95, %0#1 : <i32>, <>
  }
}

