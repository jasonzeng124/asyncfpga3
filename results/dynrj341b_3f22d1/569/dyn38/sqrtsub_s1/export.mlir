module {
  handshake.func @sqrtsub(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:5 = fork [5] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = constant %0#4 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 1 : i32} : <>, <i32>
    %3 = cmpi slt, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer39"} : <i1>
    %5:4 = fork [4] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %5#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    %7 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %8 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#3, %0#3 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %5#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    sink %trueResult_2 {handshake.name = "sink0"} : <i32>
    %9 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %5#1, %9 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i1>
    sink %trueResult_4 {handshake.name = "sink1"} : <i1>
    %10 = extui %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %11 = mux %20#0 [%falseResult_3, %falseResult_11] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %12 = mux %20#1 [%7, %falseResult_7] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %15:4 = fork [4] %14 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %16 = mux %20#2 [%10, %falseResult_13] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %18:5 = fork [5] %17 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_9]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %19 = buffer %index, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %20:3 = fork [3] %19 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %22 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 1 : i32} : <>, <i32>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %24 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 6 : i32} : <>, <i32>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %26 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = 3 : i32} : <>, <i32>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %28 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 8 : i32} : <>, <i32>
    %29 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %30 = subi %29, %18#4 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i32>
    %31 = buffer %30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %33:4 = fork [4] %32 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i32>
    %34 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %35 = constant %34 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 2 : i32} : <>, <i32>
    %36 = addi %18#3, %35 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %37:4 = fork [4] %36 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i32>
    %38 = addi %15#3, %22 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %39 = buffer %37#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i32>
    %40 = buffer %39, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i32>
    %41 = cmpi slt, %33#3, %40 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %42:4 = fork [4] %41 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %43 = buffer %37#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i32>
    %44 = subi %33#2, %43 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i32>
    %45:3 = fork [3] %44 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %46 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %47 = constant %46 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 4 : i32} : <>, <i32>
    %48 = addi %18#2, %47 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i32>
    %50:3 = fork [3] %49 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i32>
    %51 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %52 = constant %51 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 2 : i32} : <>, <i32>
    %53 = addi %15#2, %52 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %54 = cmpi slt, %45#2, %50#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %55 = select %42#3[%33#1, %45#1] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %56 = buffer %37#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i32>
    %57 = select %42#2[%56, %50#1] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %58 = buffer %42#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i1>
    %59 = select %58[%38, %53] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %60 = buffer %37#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i32>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i32>
    %62 = cmpi sge, %33#0, %61 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i32>
    %63 = buffer %54, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i1>
    %64 = andi %62, %63 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %65 = ori %42#0, %64 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %66 = buffer %65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i1>
    %67 = buffer %66, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i1>
    %68:5 = fork [5] %67 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %69 = subi %45#0, %50#0 {handshake.bb = 1 : ui32, handshake.name = "subi2"} : <i32>
    %70:3 = fork [3] %69 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i32>
    %71 = addi %18#1, %24 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %72 = buffer %71, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i32>
    %73:3 = fork [3] %72 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %74 = addi %15#1, %26 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %75 = cmpi slt, %70#2, %73#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %76 = buffer %70#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i32>
    %77 = select %68#4[%55, %76] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %78 = buffer %73#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i32>
    %79 = select %68#3[%57, %78] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %80 = select %68#2[%59, %74] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %81 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %82 = constant %81 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = true} : <>, <i1>
    %83 = xori %68#1, %82 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %84 = buffer %75, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i1>
    %85 = buffer %84, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i1>
    %86 = andi %83, %85 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %87 = ori %68#0, %86 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %88 = buffer %87, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i1>
    %89:5 = fork [5] %88 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %90 = subi %70#0, %73#0 {handshake.bb = 1 : ui32, handshake.name = "subi3"} : <i32>
    %91 = buffer %90, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i32>
    %92 = buffer %91, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i32>
    %93:2 = fork [2] %92 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i32>
    %94 = buffer %18#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %95 = addi %94, %28 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %96:2 = fork [2] %95 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i32>
    %97 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %98 = constant %97 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 4 : i32} : <>, <i32>
    %99 = addi %15#0, %98 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %100 = cmpi slt, %93#1, %96#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %101 = select %89#4[%77, %93#0] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %102 = select %89#3[%79, %96#0] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %103 = select %89#2[%80, %99] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %104 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %105 = constant %104 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %106 = buffer %89#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i1>
    %107 = xori %106, %105 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %108 = buffer %100, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i1>
    %109 = andi %107, %108 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %110 = buffer %89#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i1>
    %111 = buffer %109, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i1>
    %112 = ori %110, %111 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %113:4 = fork [4] %112 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i1>
    %114 = buffer %103, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i32>
    %115 = buffer %114, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %113#3, %115 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %116 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %117 = buffer %116, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %trueResult_8, %falseResult_9 = cond_br %113#2, %117 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %118 = buffer %101, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i32>
    %119 = buffer %118, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %113#1, %119 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink2"} : <i32>
    %120 = buffer %102, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i32>
    %121 = buffer %120, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %113#0, %121 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %122 = mux %index_15 [%8, %trueResult_6] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%trueResult_0, %trueResult_8]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_14 {handshake.name = "sink4"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %122, %0#2 : <i32>, <>
  }
}

