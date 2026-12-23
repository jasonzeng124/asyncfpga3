module {
  handshake.func @sqrtsub(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.14285713999999999 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %11 = mux %19#0 [%falseResult_3, %falseResult_11] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %12 = mux %19#1 [%7, %falseResult_7] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %15:4 = fork [4] %14 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %16 = mux %19#2 [%10, %falseResult_13] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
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
    %28 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %29 = subi %28, %18#4 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i32>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %31:4 = fork [4] %30 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i32>
    %32 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %33 = constant %32 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 2 : i32} : <>, <i32>
    %34 = addi %18#3, %33 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %36:4 = fork [4] %35 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i32>
    %37 = addi %15#3, %21 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %38 = cmpi slt, %31#3, %36#3 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %40:4 = fork [4] %39 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %41 = subi %31#2, %36#2 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i32>
    %42 = buffer %41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i32>
    %43:3 = fork [3] %42 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %44 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %45 = constant %44 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 4 : i32} : <>, <i32>
    %46 = addi %18#2, %45 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i32>
    %48:3 = fork [3] %47 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i32>
    %49 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %50 = constant %49 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 2 : i32} : <>, <i32>
    %51 = addi %15#2, %50 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %52 = cmpi slt, %43#2, %48#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %53 = select %40#3[%31#1, %43#1] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %54 = select %40#2[%36#1, %48#1] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %55 = select %40#1[%37, %51] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %56 = cmpi sge, %31#0, %36#0 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i32>
    %57 = buffer %52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i1>
    %58 = buffer %56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i1>
    %59 = andi %58, %57 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %60 = buffer %40#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %61 = ori %60, %59 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i1>
    %63:5 = fork [5] %62 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %64 = subi %43#0, %48#0 {handshake.bb = 1 : ui32, handshake.name = "subi2"} : <i32>
    %65 = buffer %64, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i32>
    %66:3 = fork [3] %65 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i32>
    %67 = addi %18#1, %23 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i32>
    %69:3 = fork [3] %68 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %70 = addi %15#1, %25 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %71 = cmpi slt, %66#2, %69#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %72 = buffer %53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i32>
    %73 = select %63#4[%72, %66#1] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %74 = buffer %54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i32>
    %75 = select %63#3[%74, %69#1] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %76 = buffer %55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i32>
    %77 = buffer %70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i32>
    %78 = select %63#2[%76, %77] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %79 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %80 = constant %79 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = true} : <>, <i1>
    %81 = xori %63#1, %80 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %82 = andi %81, %71 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %83 = buffer %63#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i1>
    %84 = buffer %82, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i1>
    %85 = ori %83, %84 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %86:5 = fork [5] %85 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %87 = subi %66#0, %69#0 {handshake.bb = 1 : ui32, handshake.name = "subi3"} : <i32>
    %88 = buffer %87, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i32>
    %89:2 = fork [2] %88 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i32>
    %90 = addi %18#0, %27 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %91 = buffer %90, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i32>
    %92:2 = fork [2] %91 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i32>
    %93 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %94 = constant %93 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 4 : i32} : <>, <i32>
    %95 = buffer %15#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %96 = addi %95, %94 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %97 = cmpi slt, %89#1, %92#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %98 = select %86#4[%73, %89#0] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %99 = select %86#3[%75, %92#0] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %100 = select %86#2[%78, %96] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %101 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %102 = constant %101 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %103 = xori %86#1, %102 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %104 = buffer %97, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i1>
    %105 = buffer %103, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i1>
    %106 = andi %105, %104 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %107 = buffer %86#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i1>
    %108 = ori %107, %106 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %109 = buffer %108, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i1>
    %110:4 = fork [4] %109 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i1>
    %111 = buffer %100, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %110#3, %111 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %112 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %trueResult_8, %falseResult_9 = cond_br %110#2, %112 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %113 = buffer %98, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %110#1, %113 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink2"} : <i32>
    %114 = buffer %99, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %110#0, %114 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %115 = mux %index_15 [%8, %trueResult_6] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%trueResult_0, %trueResult_8]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_14 {handshake.name = "sink4"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %115, %0#2 : <i32>, <>
  }
}

