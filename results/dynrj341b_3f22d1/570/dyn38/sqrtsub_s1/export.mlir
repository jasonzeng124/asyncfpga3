module {
  handshake.func @sqrtsub(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %10 = mux %16#0 [%falseResult_3, %falseResult_11] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %11 = mux %16#1 [%6, %falseResult_7] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %13:4 = fork [4] %12 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %14 = mux %16#2 [%9, %falseResult_13] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %15:5 = fork [5] %14 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_9]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %16:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %18 = constant %17 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 1 : i32} : <>, <i32>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %20 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 6 : i32} : <>, <i32>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %22 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = 3 : i32} : <>, <i32>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %24 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 8 : i32} : <>, <i32>
    %25 = subi %10, %15#4 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i32>
    %26 = buffer %25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %27 = buffer %26, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %28:4 = fork [4] %27 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i32>
    %29 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %30 = constant %29 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 2 : i32} : <>, <i32>
    %31 = addi %15#3, %30 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %34:4 = fork [4] %33 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i32>
    %35 = addi %13#3, %18 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %36 = cmpi slt, %28#3, %34#3 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %37:4 = fork [4] %36 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %38 = subi %28#2, %34#2 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i32>
    %39:3 = fork [3] %38 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %40 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %41 = constant %40 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 4 : i32} : <>, <i32>
    %42 = addi %15#2, %41 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %45:3 = fork [3] %44 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i32>
    %46 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %47 = constant %46 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 2 : i32} : <>, <i32>
    %48 = addi %13#2, %47 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %49 = cmpi slt, %39#2, %45#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %50 = select %37#3[%28#1, %39#1] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %51 = select %37#2[%34#1, %45#1] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %52 = buffer %37#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %53 = select %52[%35, %48] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %54 = cmpi sge, %28#0, %34#0 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i32>
    %55 = andi %54, %49 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %56 = ori %37#0, %55 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %59:5 = fork [5] %58 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %60 = subi %39#0, %45#0 {handshake.bb = 1 : ui32, handshake.name = "subi2"} : <i32>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i32>
    %62:3 = fork [3] %61 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i32>
    %63 = addi %15#1, %20 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %64 = buffer %63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i32>
    %65 = buffer %64, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i32>
    %66:3 = fork [3] %65 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %67 = addi %13#1, %22 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %68 = cmpi slt, %62#2, %66#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %69 = select %59#4[%50, %62#1] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %70 = select %59#3[%51, %66#1] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %71 = select %59#2[%53, %67] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %72 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %73 = constant %72 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = true} : <>, <i1>
    %74 = xori %59#1, %73 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %75 = andi %74, %68 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %76 = ori %59#0, %75 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %77:5 = fork [5] %76 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %78 = subi %62#0, %66#0 {handshake.bb = 1 : ui32, handshake.name = "subi3"} : <i32>
    %79:2 = fork [2] %78 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i32>
    %80 = addi %15#0, %24 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %81 = buffer %80, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i32>
    %82:2 = fork [2] %81 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i32>
    %83 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %84 = constant %83 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 4 : i32} : <>, <i32>
    %85 = addi %13#0, %84 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %86 = cmpi slt, %79#1, %82#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %87 = select %77#4[%69, %79#0] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %88 = select %77#3[%70, %82#0] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %89 = select %77#2[%71, %85] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %90 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %91 = constant %90 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %92 = xori %77#1, %91 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %93 = buffer %86, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i1>
    %94 = buffer %92, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i1>
    %95 = andi %94, %93 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %96 = buffer %77#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i1>
    %97 = ori %96, %95 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %98 = buffer %97, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i1>
    %99 = buffer %98, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i1>
    %100:4 = fork [4] %99 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i1>
    %101 = buffer %89, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i32>
    %102 = buffer %101, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %100#3, %102 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %103 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <>
    %104 = buffer %103, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <>
    %trueResult_8, %falseResult_9 = cond_br %100#2, %104 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %105 = buffer %87, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i32>
    %106 = buffer %105, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %100#1, %106 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink2"} : <i32>
    %107 = buffer %88, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i32>
    %108 = buffer %107, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %100#0, %108 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %109 = mux %index_15 [%7, %trueResult_6] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%trueResult_0, %trueResult_8]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_14 {handshake.name = "sink4"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %109, %0#2 : <i32>, <>
  }
}

