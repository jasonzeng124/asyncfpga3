module {
  handshake.func @bit_count(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.16666666999999999 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %31 = buffer %30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i64>
    %32:5 = fork [5] %31 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i64>
    %33 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %34 = constant %33 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 0 : i64} : <>, <i64>
    %35 = cmpi eq, %32#4, %34 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %36 = buffer %35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %37:3 = fork [3] %36 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i1>
    %38 = addi %12#2, %21 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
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
    %49 = select %37#1[%32#1, %44#2] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %50 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %51 = constant %50 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 0 : i64} : <>, <i64>
    %52 = buffer %32#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i64>
    %53 = cmpi ne, %52, %51 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i64>
    %54 = andi %53, %47 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %55 = ori %37#0, %54 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %57:4 = fork [4] %56 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i1>
    %58 = addi %12#1, %23 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %59 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %60 = constant %59 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = -1 : i64} : <>, <i64>
    %61 = addi %44#1, %60 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %62 = andi %44#0, %61 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i64>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i64>
    %64:4 = fork [4] %63 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i64>
    %65 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %66 = constant %65 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 0 : i64} : <>, <i64>
    %67 = cmpi eq, %64#3, %66 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i64>
    %68 = buffer %48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %69 = buffer %58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i32>
    %70 = select %57#3[%68, %69] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %71 = select %57#2[%49, %64#2] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %72 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %73 = constant %72 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = true} : <>, <i1>
    %74 = xori %57#1, %73 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %75 = andi %74, %67 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %76 = ori %57#0, %75 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %77 = buffer %76, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i1>
    %78:4 = fork [4] %77 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %79 = addi %12#0, %25 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %80 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %81 = constant %80 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = -1 : i64} : <>, <i64>
    %82 = addi %64#1, %81 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i64>
    %83 = andi %64#0, %82 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i64>
    %84 = buffer %83, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i64>
    %85:2 = fork [2] %84 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %86 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %87 = constant %86 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 0 : i64} : <>, <i64>
    %88 = cmpi eq, %85#1, %87 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %89 = buffer %78#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i1>
    %90 = buffer %79, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i32>
    %91 = select %89[%70, %90] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %92 = select %78#2[%71, %85#0] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i64>
    %93 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %94 = constant %93 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %95 = xori %78#1, %94 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %96 = andi %95, %88 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %97 = ori %78#0, %96 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %98 = buffer %97, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i1>
    %99:3 = fork [3] %98 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %99#2, %91 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %100 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <>
    %trueResult_6, %falseResult_7 = cond_br %99#1, %100 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %101 = buffer %92, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i64>
    %trueResult_8, %falseResult_9 = cond_br %99#0, %101 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    sink %trueResult_8 {handshake.name = "sink1"} : <i64>
    %102 = mux %index_11 [%8, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %102, %0#1 : <i32>, <>
  }
}

