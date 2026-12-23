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
    %10 = mux %17#0 [%falseResult_3, %falseResult_11] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %11 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer77"} : <i32>
    %12 = mux %17#1 [%6, %11] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %14:8 = fork [8] %13 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %15 = mux %17#2 [%9, %falseResult_13] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %16:9 = fork [9] %15 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_9]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %17:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %19 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 1 : i32} : <>, <i32>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %21 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = 3 : i32} : <>, <i32>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %23 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant21", value = 10 : i32} : <>, <i32>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source8"} : <>
    %25 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant22", value = 5 : i32} : <>, <i32>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source9"} : <>
    %27 = constant %26 {handshake.bb = 1 : ui32, handshake.name = "constant23", value = 12 : i32} : <>, <i32>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source10"} : <>
    %29 = constant %28 {handshake.bb = 1 : ui32, handshake.name = "constant24", value = 14 : i32} : <>, <i32>
    %30 = source {handshake.bb = 1 : ui32, handshake.name = "source11"} : <>
    %31 = constant %30 {handshake.bb = 1 : ui32, handshake.name = "constant25", value = 7 : i32} : <>, <i32>
    %32 = source {handshake.bb = 1 : ui32, handshake.name = "source12"} : <>
    %33 = constant %32 {handshake.bb = 1 : ui32, handshake.name = "constant26", value = 16 : i32} : <>, <i32>
    %34 = buffer %16#8, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %35 = subi %10, %34 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i32>
    %36 = buffer %35, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %37:4 = fork [4] %36 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i32>
    %38 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %39 = constant %38 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 2 : i32} : <>, <i32>
    %40 = addi %16#7, %39 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i32>
    %42:4 = fork [4] %41 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %43 = addi %14#7, %19 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %44 = buffer %37#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i32>
    %45 = buffer %42#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i32>
    %46 = cmpi slt, %44, %45 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i1>
    %48:4 = fork [4] %47 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %49 = subi %37#2, %42#2 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i32>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i32>
    %51:3 = fork [3] %50 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i32>
    %52 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %53 = constant %52 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 4 : i32} : <>, <i32>
    %54 = addi %16#6, %53 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i32>
    %56:3 = fork [3] %55 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i32>
    %57 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %58 = constant %57 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 2 : i32} : <>, <i32>
    %59 = addi %14#6, %58 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %60 = cmpi slt, %51#2, %56#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %61 = select %48#3[%37#1, %51#1] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %62 = select %48#2[%42#1, %56#1] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %63 = select %48#1[%43, %59] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %64 = buffer %37#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i32>
    %65 = buffer %64, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i32>
    %66 = buffer %42#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i32>
    %67 = cmpi sge, %65, %66 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i32>
    %68 = andi %67, %60 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %69 = buffer %48#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i1>
    %70 = buffer %68, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i1>
    %71 = buffer %70, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i1>
    %72 = ori %69, %71 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %73:5 = fork [5] %72 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i1>
    %74 = subi %51#0, %56#0 {handshake.bb = 1 : ui32, handshake.name = "subi2"} : <i32>
    %75:3 = fork [3] %74 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i32>
    %76 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_1"} : <>
    %77 = constant %76 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_1", value = 6 : i32} : <>, <i32>
    %78 = addi %16#5, %77 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %79:3 = fork [3] %78 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i32>
    %80 = addi %14#5, %21 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %81 = buffer %79#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i32>
    %82 = cmpi slt, %75#2, %81 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %83 = buffer %75#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i32>
    %84 = select %73#4[%61, %83] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %85 = buffer %79#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i32>
    %86 = select %73#3[%62, %85] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %87 = buffer %80, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i32>
    %88 = select %73#2[%63, %87] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %89 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_5"} : <>
    %90 = constant %89 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_5", value = true} : <>, <i1>
    %91 = xori %73#1, %90 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %92 = buffer %82, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i1>
    %93 = andi %91, %92 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %94 = buffer %73#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i1>
    %95 = buffer %93, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i1>
    %96 = buffer %95, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i1>
    %97 = ori %94, %96 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %98:5 = fork [5] %97 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %99 = buffer %79#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i32>
    %100 = subi %75#0, %99 {handshake.bb = 1 : ui32, handshake.name = "subi3"} : <i32>
    %101:3 = fork [3] %100 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %102 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_1"} : <>
    %103 = constant %102 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_1", value = 8 : i32} : <>, <i32>
    %104 = addi %16#4, %103 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %105:3 = fork [3] %104 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i32>
    %106 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %107 = constant %106 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 4 : i32} : <>, <i32>
    %108 = buffer %14#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %109 = addi %108, %107 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %110 = buffer %105#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i32>
    %111 = cmpi slt, %101#2, %110 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %112 = buffer %101#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i32>
    %113 = select %98#4[%84, %112] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %114 = buffer %105#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i32>
    %115 = select %98#3[%86, %114] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %116 = buffer %98#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i1>
    %117 = select %116[%88, %109] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %118 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_4"} : <>
    %119 = constant %118 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_4", value = true} : <>, <i1>
    %120 = xori %98#1, %119 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %121 = buffer %111, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i1>
    %122 = andi %120, %121 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %123 = buffer %98#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i1>
    %124 = buffer %123, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i1>
    %125 = buffer %122, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i1>
    %126 = ori %124, %125 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %127:5 = fork [5] %126 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %128 = buffer %101#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i32>
    %129 = buffer %105#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i32>
    %130 = buffer %129, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i32>
    %131 = subi %128, %130 {handshake.bb = 1 : ui32, handshake.name = "subi4"} : <i32>
    %132:3 = fork [3] %131 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i32>
    %133 = addi %16#3, %23 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %134 = buffer %133, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i32>
    %135:3 = fork [3] %134 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i32>
    %136 = addi %14#3, %25 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i32>
    %137 = buffer %132#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i32>
    %138 = cmpi slt, %137, %135#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i32>
    %139 = buffer %113, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i32>
    %140 = select %127#4[%139, %132#1] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %141 = select %127#3[%115, %135#1] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %142 = buffer %136, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i32>
    %143 = select %127#2[%117, %142] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %144 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_3"} : <>
    %145 = constant %144 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_3", value = true} : <>, <i1>
    %146 = buffer %127#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i1>
    %147 = xori %146, %145 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %148 = andi %147, %138 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %149 = buffer %127#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i1>
    %150 = buffer %148, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i1>
    %151 = ori %149, %150 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %152:5 = fork [5] %151 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %153 = subi %132#0, %135#0 {handshake.bb = 1 : ui32, handshake.name = "subi5"} : <i32>
    %154 = buffer %153, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i32>
    %155 = buffer %154, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i32>
    %156:3 = fork [3] %155 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i32>
    %157 = buffer %16#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %158 = addi %157, %27 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %159:3 = fork [3] %158 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i32>
    %160 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %161 = constant %160 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = 6 : i32} : <>, <i32>
    %162 = buffer %14#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %163 = addi %162, %161 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %164 = buffer %159#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i32>
    %165 = cmpi slt, %156#2, %164 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %166 = select %152#4[%140, %156#1] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %167 = select %152#3[%141, %159#1] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %168 = select %152#2[%143, %163] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %169 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_2"} : <>
    %170 = constant %169 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_2", value = true} : <>, <i1>
    %171 = xori %152#1, %170 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %172 = andi %171, %165 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %173 = buffer %152#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i1>
    %174 = buffer %172, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i1>
    %175 = ori %173, %174 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %176 = buffer %175, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i1>
    %177 = buffer %176, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i1>
    %178:5 = fork [5] %177 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i1>
    %179 = subi %156#0, %159#0 {handshake.bb = 1 : ui32, handshake.name = "subi6"} : <i32>
    %180 = buffer %179, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i32>
    %181:3 = fork [3] %180 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i32>
    %182 = buffer %16#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %183 = addi %182, %29 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %184 = buffer %183, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i32>
    %185:3 = fork [3] %184 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i32>
    %186 = buffer %14#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %187 = addi %186, %31 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i32>
    %188 = cmpi slt, %181#2, %185#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i32>
    %189 = select %178#4[%166, %181#1] {handshake.bb = 1 : ui32, handshake.name = "select20"} : <i1>, <i32>
    %190 = buffer %167, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i32>
    %191 = buffer %185#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i32>
    %192 = select %178#3[%190, %191] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %193 = select %178#2[%168, %187] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %194 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %195 = constant %194 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = true} : <>, <i1>
    %196 = xori %178#1, %195 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %197 = buffer %188, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i1>
    %198 = andi %196, %197 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %199 = ori %178#0, %198 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %200 = buffer %199, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <i1>
    %201:5 = fork [5] %200 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i1>
    %202 = subi %181#0, %185#0 {handshake.bb = 1 : ui32, handshake.name = "subi7"} : <i32>
    %203:2 = fork [2] %202 {handshake.bb = 1 : ui32, handshake.name = "fork32"} : <i32>
    %204 = addi %16#0, %33 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %205 = buffer %204, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer71"} : <i32>
    %206 = buffer %205, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer72"} : <i32>
    %207:2 = fork [2] %206 {handshake.bb = 1 : ui32, handshake.name = "fork33"} : <i32>
    %208 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %209 = constant %208 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = 8 : i32} : <>, <i32>
    %210 = addi %14#0, %209 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %211 = cmpi slt, %203#1, %207#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %212 = buffer %189, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i32>
    %213 = buffer %212, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i32>
    %214 = buffer %201#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer69"} : <i1>
    %215 = buffer %203#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer70"} : <i32>
    %216 = select %214[%213, %215] {handshake.bb = 1 : ui32, handshake.name = "select24"} : <i1>, <i32>
    %217 = buffer %192, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i32>
    %218 = buffer %201#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer68"} : <i1>
    %219 = buffer %207#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer73"} : <i32>
    %220 = select %218[%217, %219] {handshake.bb = 1 : ui32, handshake.name = "select25"} : <i1>, <i32>
    %221 = buffer %193, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <i32>
    %222 = buffer %201#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i1>
    %223 = buffer %210, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer74"} : <i32>
    %224 = select %222[%221, %223] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %225 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %226 = constant %225 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %227 = xori %201#1, %226 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %228 = andi %227, %211 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %229 = buffer %201#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i1>
    %230 = buffer %228, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer75"} : <i1>
    %231 = ori %229, %230 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %232 = buffer %231, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer76"} : <i1>
    %233:4 = fork [4] %232 {handshake.bb = 1 : ui32, handshake.name = "fork34"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %233#3, %224 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %234 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <>
    %235 = buffer %234, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <>
    %trueResult_8, %falseResult_9 = cond_br %233#2, %235 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %trueResult_10, %falseResult_11 = cond_br %233#1, %216 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink2"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %233#0, %220 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %236 = mux %index_15 [%7, %trueResult_6] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%trueResult_0, %trueResult_8]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_14 {handshake.name = "sink4"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %236, %0#2 : <i32>, <>
  }
}

