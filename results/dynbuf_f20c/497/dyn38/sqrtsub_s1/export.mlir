module {
  handshake.func @sqrtsub(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.090909090999999997 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %14:8 = fork [8] %13 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %15 = mux %19#2 [%9, %falseResult_13] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %18:9 = fork [9] %17 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_9]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %19:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %21 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 1 : i32} : <>, <i32>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %23 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = 3 : i32} : <>, <i32>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %25 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant21", value = 10 : i32} : <>, <i32>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source8"} : <>
    %27 = constant %26 {handshake.bb = 1 : ui32, handshake.name = "constant22", value = 5 : i32} : <>, <i32>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source9"} : <>
    %29 = constant %28 {handshake.bb = 1 : ui32, handshake.name = "constant23", value = 12 : i32} : <>, <i32>
    %30 = source {handshake.bb = 1 : ui32, handshake.name = "source10"} : <>
    %31 = constant %30 {handshake.bb = 1 : ui32, handshake.name = "constant24", value = 14 : i32} : <>, <i32>
    %32 = source {handshake.bb = 1 : ui32, handshake.name = "source11"} : <>
    %33 = constant %32 {handshake.bb = 1 : ui32, handshake.name = "constant25", value = 7 : i32} : <>, <i32>
    %34 = source {handshake.bb = 1 : ui32, handshake.name = "source12"} : <>
    %35 = constant %34 {handshake.bb = 1 : ui32, handshake.name = "constant26", value = 16 : i32} : <>, <i32>
    %36 = buffer %10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %37 = buffer %36, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %38 = subi %37, %18#8 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i32>
    %39:4 = fork [4] %38 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i32>
    %40 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %41 = constant %40 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 2 : i32} : <>, <i32>
    %42 = addi %18#7, %41 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %43 = buffer %42, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %44:4 = fork [4] %43 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %45 = addi %14#7, %21 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %46 = cmpi slt, %39#3, %44#3 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %48:4 = fork [4] %47 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %49 = subi %39#2, %44#2 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i32>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i32>
    %51:3 = fork [3] %50 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i32>
    %52 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %53 = constant %52 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 4 : i32} : <>, <i32>
    %54 = addi %18#6, %53 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %55:3 = fork [3] %54 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i32>
    %56 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %57 = constant %56 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 2 : i32} : <>, <i32>
    %58 = addi %14#6, %57 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %59 = buffer %55#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i32>
    %60 = cmpi slt, %51#2, %59 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %61 = buffer %39#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %62 = select %48#3[%61, %51#1] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %63 = buffer %55#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i32>
    %64 = select %48#2[%44#1, %63] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %65 = select %48#1[%45, %58] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %66 = cmpi sge, %39#0, %44#0 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i32>
    %67 = buffer %66, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i1>
    %68 = andi %67, %60 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %69 = ori %48#0, %68 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %70 = buffer %69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i1>
    %71:5 = fork [5] %70 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i1>
    %72 = buffer %55#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i32>
    %73 = subi %51#0, %72 {handshake.bb = 1 : ui32, handshake.name = "subi2"} : <i32>
    %74 = buffer %73, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i32>
    %75:3 = fork [3] %74 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i32>
    %76 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_1"} : <>
    %77 = constant %76 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_1", value = 6 : i32} : <>, <i32>
    %78 = addi %18#5, %77 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %79 = buffer %78, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i32>
    %80:3 = fork [3] %79 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i32>
    %81 = addi %14#5, %23 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %82 = cmpi slt, %75#2, %80#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %83 = select %71#4[%62, %75#1] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %84 = buffer %64, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i32>
    %85 = select %71#3[%84, %80#1] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %86 = buffer %65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i32>
    %87 = buffer %81, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i32>
    %88 = select %71#2[%86, %87] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %89 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_5"} : <>
    %90 = constant %89 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_5", value = true} : <>, <i1>
    %91 = xori %71#1, %90 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %92 = andi %91, %82 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %93 = ori %71#0, %92 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %94 = buffer %93, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i1>
    %95:5 = fork [5] %94 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %96 = subi %75#0, %80#0 {handshake.bb = 1 : ui32, handshake.name = "subi3"} : <i32>
    %97 = buffer %96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i32>
    %98:3 = fork [3] %97 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %99 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_1"} : <>
    %100 = constant %99 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_1", value = 8 : i32} : <>, <i32>
    %101 = addi %18#4, %100 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %102 = buffer %101, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i32>
    %103:3 = fork [3] %102 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i32>
    %104 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %105 = constant %104 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 4 : i32} : <>, <i32>
    %106 = addi %14#4, %105 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %107 = cmpi slt, %98#2, %103#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %108 = buffer %83, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i32>
    %109 = select %95#4[%108, %98#1] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %110 = select %95#3[%85, %103#1] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %111 = buffer %88, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i32>
    %112 = buffer %106, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i32>
    %113 = select %95#2[%111, %112] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %114 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_4"} : <>
    %115 = constant %114 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_4", value = true} : <>, <i1>
    %116 = xori %95#1, %115 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %117 = andi %116, %107 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %118 = ori %95#0, %117 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %119 = buffer %118, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i1>
    %120:5 = fork [5] %119 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %121 = subi %98#0, %103#0 {handshake.bb = 1 : ui32, handshake.name = "subi4"} : <i32>
    %122 = buffer %121, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i32>
    %123:3 = fork [3] %122 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i32>
    %124 = addi %18#3, %25 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %125 = buffer %124, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i32>
    %126:3 = fork [3] %125 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i32>
    %127 = addi %14#3, %27 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i32>
    %128 = cmpi slt, %123#2, %126#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i32>
    %129 = select %120#4[%109, %123#1] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %130 = buffer %110, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i32>
    %131 = select %120#3[%130, %126#1] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %132 = buffer %113, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i32>
    %133 = buffer %127, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i32>
    %134 = select %120#2[%132, %133] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %135 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_3"} : <>
    %136 = constant %135 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_3", value = true} : <>, <i1>
    %137 = xori %120#1, %136 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %138 = andi %137, %128 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %139 = ori %120#0, %138 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %140 = buffer %139, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i1>
    %141:5 = fork [5] %140 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %142 = subi %123#0, %126#0 {handshake.bb = 1 : ui32, handshake.name = "subi5"} : <i32>
    %143 = buffer %142, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i32>
    %144:3 = fork [3] %143 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i32>
    %145 = buffer %18#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %146 = addi %145, %29 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %147:3 = fork [3] %146 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i32>
    %148 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %149 = constant %148 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = 6 : i32} : <>, <i32>
    %150 = addi %14#2, %149 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %151 = cmpi slt, %144#2, %147#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %152 = buffer %129, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i32>
    %153 = buffer %144#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i32>
    %154 = select %141#4[%152, %153] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %155 = buffer %147#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i32>
    %156 = select %141#3[%131, %155] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %157 = buffer %150, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i32>
    %158 = select %141#2[%134, %157] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %159 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_2"} : <>
    %160 = constant %159 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_2", value = true} : <>, <i1>
    %161 = xori %141#1, %160 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %162 = buffer %151, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i1>
    %163 = andi %161, %162 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %164 = ori %141#0, %163 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %165 = buffer %164, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i1>
    %166:5 = fork [5] %165 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i1>
    %167 = subi %144#0, %147#0 {handshake.bb = 1 : ui32, handshake.name = "subi6"} : <i32>
    %168 = buffer %167, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i32>
    %169:3 = fork [3] %168 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i32>
    %170 = addi %18#1, %31 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %171 = buffer %170, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i32>
    %172:3 = fork [3] %171 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i32>
    %173 = addi %14#1, %33 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i32>
    %174 = cmpi slt, %169#2, %172#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i32>
    %175 = buffer %169#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i32>
    %176 = select %166#4[%154, %175] {handshake.bb = 1 : ui32, handshake.name = "select20"} : <i1>, <i32>
    %177 = buffer %156, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i32>
    %178 = buffer %172#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i32>
    %179 = select %166#3[%177, %178] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %180 = buffer %158, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i32>
    %181 = buffer %173, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i32>
    %182 = select %166#2[%180, %181] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %183 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %184 = constant %183 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = true} : <>, <i1>
    %185 = xori %166#1, %184 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %186 = buffer %174, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i1>
    %187 = andi %185, %186 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %188 = ori %166#0, %187 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %189 = buffer %188, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i1>
    %190:5 = fork [5] %189 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i1>
    %191 = subi %169#0, %172#0 {handshake.bb = 1 : ui32, handshake.name = "subi7"} : <i32>
    %192 = buffer %191, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i32>
    %193:2 = fork [2] %192 {handshake.bb = 1 : ui32, handshake.name = "fork32"} : <i32>
    %194 = addi %18#0, %35 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %195 = buffer %194, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i32>
    %196:2 = fork [2] %195 {handshake.bb = 1 : ui32, handshake.name = "fork33"} : <i32>
    %197 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %198 = constant %197 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = 8 : i32} : <>, <i32>
    %199 = addi %14#0, %198 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %200 = cmpi slt, %193#1, %196#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %201 = select %190#4[%176, %193#0] {handshake.bb = 1 : ui32, handshake.name = "select24"} : <i1>, <i32>
    %202 = buffer %179, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i32>
    %203 = select %190#3[%202, %196#0] {handshake.bb = 1 : ui32, handshake.name = "select25"} : <i1>, <i32>
    %204 = buffer %199, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i32>
    %205 = select %190#2[%182, %204] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %206 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %207 = constant %206 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %208 = buffer %190#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i1>
    %209 = xori %208, %207 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %210 = buffer %200, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i1>
    %211 = andi %209, %210 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %212 = buffer %190#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i1>
    %213 = buffer %211, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i1>
    %214 = ori %212, %213 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %215:4 = fork [4] %214 {handshake.bb = 1 : ui32, handshake.name = "fork34"} : <i1>
    %216 = buffer %205, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %215#3, %216 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %217 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <>
    %trueResult_8, %falseResult_9 = cond_br %215#2, %217 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %218 = buffer %201, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %215#1, %218 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink2"} : <i32>
    %219 = buffer %203, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %215#0, %219 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %220 = mux %index_15 [%7, %trueResult_6] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%trueResult_0, %trueResult_8]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_14 {handshake.name = "sink4"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %220, %0#2 : <i32>, <>
  }
}

