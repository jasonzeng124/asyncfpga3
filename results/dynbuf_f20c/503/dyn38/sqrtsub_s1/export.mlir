module {
  handshake.func @sqrtsub(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.250000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:5 = fork [5] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = constant %0#4 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 1 : i32} : <>, <i32>
    %3 = cmpi slt, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer0"} : <i1>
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
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %15:4 = fork [4] %14 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %16 = mux %20#2 [%10, %falseResult_13] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %19:5 = fork [5] %18 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_9]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %20:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %22 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 1 : i32} : <>, <i32>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %24 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 6 : i32} : <>, <i32>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %26 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = 3 : i32} : <>, <i32>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %28 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 8 : i32} : <>, <i32>
    %29 = buffer %11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %31 = subi %30, %19#4 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i32>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %33:4 = fork [4] %32 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i32>
    %34 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %35 = constant %34 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 2 : i32} : <>, <i32>
    %36 = addi %19#3, %35 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %37 = buffer %36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %38:4 = fork [4] %37 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i32>
    %39 = addi %15#3, %22 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %40 = cmpi slt, %33#3, %38#3 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %42:4 = fork [4] %41 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %43 = subi %33#2, %38#2 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i32>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i32>
    %45:3 = fork [3] %44 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %46 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %47 = constant %46 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 4 : i32} : <>, <i32>
    %48 = addi %19#2, %47 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i32>
    %50:3 = fork [3] %49 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i32>
    %51 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %52 = constant %51 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 2 : i32} : <>, <i32>
    %53 = addi %15#2, %52 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %54 = cmpi slt, %45#2, %50#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %55 = select %42#3[%33#1, %45#1] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %56 = select %42#2[%38#1, %50#1] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %57 = buffer %39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i32>
    %58 = buffer %53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i32>
    %59 = select %42#1[%57, %58] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %60 = cmpi sge, %33#0, %38#0 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i32>
    %61 = buffer %54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i1>
    %62 = buffer %60, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i1>
    %63 = andi %62, %61 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %64 = buffer %42#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %65 = buffer %63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i1>
    %66 = ori %64, %65 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %67:5 = fork [5] %66 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %68 = subi %45#0, %50#0 {handshake.bb = 1 : ui32, handshake.name = "subi2"} : <i32>
    %69 = buffer %68, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i32>
    %70:3 = fork [3] %69 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i32>
    %71 = addi %19#1, %24 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %72 = buffer %71, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i32>
    %73:3 = fork [3] %72 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %74 = addi %15#1, %26 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %75 = cmpi slt, %70#2, %73#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %76 = select %67#4[%55, %70#1] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %77 = select %67#3[%56, %73#1] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %78 = buffer %74, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i32>
    %79 = select %67#2[%59, %78] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %80 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %81 = constant %80 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = true} : <>, <i1>
    %82 = xori %67#1, %81 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %83 = buffer %75, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i1>
    %84 = buffer %82, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i1>
    %85 = andi %84, %83 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %86 = buffer %67#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i1>
    %87 = ori %86, %85 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %88 = buffer %87, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i1>
    %89:5 = fork [5] %88 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %90 = subi %70#0, %73#0 {handshake.bb = 1 : ui32, handshake.name = "subi3"} : <i32>
    %91 = buffer %90, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i32>
    %92:2 = fork [2] %91 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i32>
    %93 = addi %19#0, %28 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %94 = buffer %93, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i32>
    %95:2 = fork [2] %94 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i32>
    %96 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %97 = constant %96 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 4 : i32} : <>, <i32>
    %98 = addi %15#0, %97 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %99 = cmpi slt, %92#1, %95#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %100 = buffer %76, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i32>
    %101 = buffer %92#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i32>
    %102 = select %89#4[%100, %101] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %103 = buffer %77, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i32>
    %104 = buffer %95#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i32>
    %105 = select %89#3[%103, %104] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %106 = buffer %79, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i32>
    %107 = buffer %98, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i32>
    %108 = select %89#2[%106, %107] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %109 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %110 = constant %109 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %111 = xori %89#1, %110 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %112 = buffer %99, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i1>
    %113 = andi %111, %112 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %114 = buffer %89#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i1>
    %115 = buffer %113, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i1>
    %116 = ori %114, %115 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %117:4 = fork [4] %116 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i1>
    %118 = buffer %108, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %117#3, %118 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %119 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <>
    %trueResult_8, %falseResult_9 = cond_br %117#2, %119 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %120 = buffer %102, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %117#1, %120 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink2"} : <i32>
    %121 = buffer %105, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %117#0, %121 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %122 = mux %index_15 [%8, %trueResult_6] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%trueResult_0, %trueResult_8]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_14 {handshake.name = "sink4"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %122, %0#2 : <i32>, <>
  }
}

