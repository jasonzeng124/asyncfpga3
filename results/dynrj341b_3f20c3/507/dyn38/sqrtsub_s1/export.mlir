module {
  handshake.func @sqrtsub(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.33333332999999998 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:5 = fork [5] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = constant %0#4 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 1 : i32} : <>, <i32>
    %3 = cmpi slt, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %4:4 = fork [4] %3 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %5 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %4#0, %5 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    %6 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %7 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %4#3, %0#3 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %4#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    sink %trueResult_2 {handshake.name = "sink0"} : <i32>
    %8 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %4#1, %8 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i1>
    sink %trueResult_4 {handshake.name = "sink1"} : <i1>
    %9 = extui %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %10 = mux %19#0 [%falseResult_3, %falseResult_11] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %11 = mux %19#1 [%6, %falseResult_7] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %14:4 = fork [4] %13 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %15 = mux %19#2 [%9, %falseResult_13] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %18:5 = fork [5] %17 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_9]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %19:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %21 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 1 : i32} : <>, <i32>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %23 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 6 : i32} : <>, <i32>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %25 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = 3 : i32} : <>, <i32>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %27 = constant %26 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 8 : i32} : <>, <i32>
    %28 = buffer %10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %30 = subi %29, %18#4 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i32>
    %31:4 = fork [4] %30 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i32>
    %32 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %33 = constant %32 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 2 : i32} : <>, <i32>
    %34 = addi %18#3, %33 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %35:4 = fork [4] %34 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i32>
    %36 = addi %14#3, %21 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %37 = cmpi slt, %31#3, %35#3 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %38:4 = fork [4] %37 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %39 = subi %31#2, %35#2 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i32>
    %40:3 = fork [3] %39 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %41 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %42 = constant %41 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 4 : i32} : <>, <i32>
    %43 = addi %18#2, %42 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %44:3 = fork [3] %43 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i32>
    %45 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %46 = constant %45 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 2 : i32} : <>, <i32>
    %47 = addi %14#2, %46 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %48 = cmpi slt, %40#2, %44#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %49 = select %38#3[%31#1, %40#1] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %50 = select %38#2[%35#1, %44#1] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %51 = buffer %38#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %52 = select %51[%36, %47] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %53 = cmpi sge, %31#0, %35#0 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i32>
    %54 = buffer %48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %55 = buffer %53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %56 = andi %55, %54 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %57 = buffer %38#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %58 = ori %57, %56 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %59:5 = fork [5] %58 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %60 = subi %40#0, %44#0 {handshake.bb = 1 : ui32, handshake.name = "subi2"} : <i32>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i32>
    %62:3 = fork [3] %61 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i32>
    %63 = buffer %18#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %64 = addi %63, %23 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %65:3 = fork [3] %64 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %66 = addi %14#1, %25 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %67 = cmpi slt, %62#2, %65#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %68 = select %59#4[%49, %62#1] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %69 = select %59#3[%50, %65#1] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %70 = select %59#2[%52, %66] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %71 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %72 = constant %71 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = true} : <>, <i1>
    %73 = xori %59#1, %72 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %74 = andi %73, %67 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %75 = ori %59#0, %74 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %76 = buffer %75, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i1>
    %77:5 = fork [5] %76 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %78 = subi %62#0, %65#0 {handshake.bb = 1 : ui32, handshake.name = "subi3"} : <i32>
    %79:2 = fork [2] %78 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i32>
    %80 = addi %18#0, %27 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %81 = buffer %80, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i32>
    %82:2 = fork [2] %81 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i32>
    %83 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %84 = constant %83 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 4 : i32} : <>, <i32>
    %85 = addi %14#0, %84 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %86 = cmpi slt, %79#1, %82#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %87 = buffer %68, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i32>
    %88 = buffer %79#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i32>
    %89 = select %77#4[%87, %88] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %90 = buffer %69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i32>
    %91 = buffer %82#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i32>
    %92 = select %77#3[%90, %91] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %93 = buffer %70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i32>
    %94 = buffer %85, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i32>
    %95 = select %77#2[%93, %94] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %96 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %97 = constant %96 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %98 = xori %77#1, %97 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %99 = buffer %86, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i1>
    %100 = andi %98, %99 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %101 = ori %77#0, %100 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %102:4 = fork [4] %101 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %102#3, %95 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %103 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <>
    %trueResult_8, %falseResult_9 = cond_br %102#2, %103 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %trueResult_10, %falseResult_11 = cond_br %102#1, %89 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink2"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %102#0, %92 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %104 = mux %index_15 [%7, %trueResult_6] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%trueResult_0, %trueResult_8]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_14 {handshake.name = "sink4"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %104, %0#2 : <i32>, <>
  }
}

