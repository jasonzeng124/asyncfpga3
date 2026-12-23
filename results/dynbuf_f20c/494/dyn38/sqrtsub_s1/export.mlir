module {
  handshake.func @sqrtsub(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.071428570999999996 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %15:8 = fork [8] %14 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %16 = mux %20#2 [%10, %falseResult_13] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %19:9 = fork [9] %18 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_9]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %20:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %22 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 1 : i32} : <>, <i32>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %24 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = 3 : i32} : <>, <i32>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %26 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant21", value = 10 : i32} : <>, <i32>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source8"} : <>
    %28 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant22", value = 5 : i32} : <>, <i32>
    %29 = source {handshake.bb = 1 : ui32, handshake.name = "source9"} : <>
    %30 = constant %29 {handshake.bb = 1 : ui32, handshake.name = "constant23", value = 12 : i32} : <>, <i32>
    %31 = source {handshake.bb = 1 : ui32, handshake.name = "source10"} : <>
    %32 = constant %31 {handshake.bb = 1 : ui32, handshake.name = "constant24", value = 14 : i32} : <>, <i32>
    %33 = source {handshake.bb = 1 : ui32, handshake.name = "source11"} : <>
    %34 = constant %33 {handshake.bb = 1 : ui32, handshake.name = "constant25", value = 7 : i32} : <>, <i32>
    %35 = source {handshake.bb = 1 : ui32, handshake.name = "source12"} : <>
    %36 = constant %35 {handshake.bb = 1 : ui32, handshake.name = "constant26", value = 16 : i32} : <>, <i32>
    %37 = buffer %11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %39 = subi %38, %19#8 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i32>
    %40 = buffer %39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %41:4 = fork [4] %40 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i32>
    %42 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %43 = constant %42 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 2 : i32} : <>, <i32>
    %44 = addi %19#7, %43 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %46:4 = fork [4] %45 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %47 = addi %15#7, %22 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %48 = cmpi slt, %41#3, %46#3 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %50:4 = fork [4] %49 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %51 = subi %41#2, %46#2 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i32>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i32>
    %53:3 = fork [3] %52 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i32>
    %54 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %55 = constant %54 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 4 : i32} : <>, <i32>
    %56 = addi %19#6, %55 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i32>
    %58:3 = fork [3] %57 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i32>
    %59 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %60 = constant %59 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 2 : i32} : <>, <i32>
    %61 = addi %15#6, %60 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %62 = cmpi slt, %53#2, %58#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %63 = select %50#3[%41#1, %53#1] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %64 = select %50#2[%46#1, %58#1] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %65 = buffer %47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i32>
    %66 = buffer %61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i32>
    %67 = select %50#1[%65, %66] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %68 = cmpi sge, %41#0, %46#0 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i32>
    %69 = buffer %62, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i1>
    %70 = buffer %68, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i1>
    %71 = andi %70, %69 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %72 = buffer %50#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %73 = ori %72, %71 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %74 = buffer %73, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i1>
    %75:5 = fork [5] %74 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i1>
    %76 = subi %53#0, %58#0 {handshake.bb = 1 : ui32, handshake.name = "subi2"} : <i32>
    %77 = buffer %76, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i32>
    %78:3 = fork [3] %77 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i32>
    %79 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_1"} : <>
    %80 = constant %79 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_1", value = 6 : i32} : <>, <i32>
    %81 = addi %19#5, %80 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %82 = buffer %81, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i32>
    %83:3 = fork [3] %82 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i32>
    %84 = addi %15#5, %24 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %85 = cmpi slt, %78#2, %83#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %86 = buffer %78#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i32>
    %87 = select %75#4[%63, %86] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %88 = buffer %83#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i32>
    %89 = select %75#3[%64, %88] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %90 = buffer %84, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i32>
    %91 = select %75#2[%67, %90] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %92 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_5"} : <>
    %93 = constant %92 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_5", value = true} : <>, <i1>
    %94 = xori %75#1, %93 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %95 = buffer %85, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i1>
    %96 = andi %94, %95 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %97 = buffer %75#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i1>
    %98 = buffer %96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i1>
    %99 = ori %97, %98 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %100:5 = fork [5] %99 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %101 = subi %78#0, %83#0 {handshake.bb = 1 : ui32, handshake.name = "subi3"} : <i32>
    %102 = buffer %101, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i32>
    %103:3 = fork [3] %102 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %104 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_1"} : <>
    %105 = constant %104 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_1", value = 8 : i32} : <>, <i32>
    %106 = addi %19#4, %105 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %107 = buffer %106, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i32>
    %108:3 = fork [3] %107 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i32>
    %109 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %110 = constant %109 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 4 : i32} : <>, <i32>
    %111 = addi %15#4, %110 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %112 = cmpi slt, %103#2, %108#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %113 = buffer %87, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i32>
    %114 = select %100#4[%113, %103#1] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %115 = buffer %89, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i32>
    %116 = select %100#3[%115, %108#1] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %117 = buffer %91, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i32>
    %118 = buffer %111, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i32>
    %119 = select %100#2[%117, %118] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %120 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_4"} : <>
    %121 = constant %120 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_4", value = true} : <>, <i1>
    %122 = xori %100#1, %121 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %123 = buffer %112, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i1>
    %124 = buffer %122, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i1>
    %125 = andi %124, %123 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %126 = buffer %100#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i1>
    %127 = ori %126, %125 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %128 = buffer %127, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i1>
    %129:5 = fork [5] %128 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %130 = subi %103#0, %108#0 {handshake.bb = 1 : ui32, handshake.name = "subi4"} : <i32>
    %131 = buffer %130, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i32>
    %132:3 = fork [3] %131 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i32>
    %133 = addi %19#3, %26 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %134 = buffer %133, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i32>
    %135:3 = fork [3] %134 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i32>
    %136 = addi %15#3, %28 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i32>
    %137 = cmpi slt, %132#2, %135#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i32>
    %138 = buffer %114, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i32>
    %139 = buffer %132#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i32>
    %140 = select %129#4[%138, %139] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %141 = buffer %116, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i32>
    %142 = buffer %135#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i32>
    %143 = select %129#3[%141, %142] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %144 = buffer %119, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i32>
    %145 = buffer %136, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i32>
    %146 = select %129#2[%144, %145] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %147 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_3"} : <>
    %148 = constant %147 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_3", value = true} : <>, <i1>
    %149 = xori %129#1, %148 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %150 = buffer %137, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i1>
    %151 = andi %149, %150 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %152 = buffer %129#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i1>
    %153 = buffer %151, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i1>
    %154 = ori %152, %153 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %155:5 = fork [5] %154 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %156 = subi %132#0, %135#0 {handshake.bb = 1 : ui32, handshake.name = "subi5"} : <i32>
    %157 = buffer %156, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i32>
    %158:3 = fork [3] %157 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i32>
    %159 = addi %19#2, %30 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %160 = buffer %159, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i32>
    %161:3 = fork [3] %160 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i32>
    %162 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %163 = constant %162 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = 6 : i32} : <>, <i32>
    %164 = addi %15#2, %163 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %165 = cmpi slt, %158#2, %161#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %166 = select %155#4[%140, %158#1] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %167 = select %155#3[%143, %161#1] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %168 = buffer %164, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i32>
    %169 = select %155#2[%146, %168] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %170 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_2"} : <>
    %171 = constant %170 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_2", value = true} : <>, <i1>
    %172 = xori %155#1, %171 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %173 = buffer %165, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i1>
    %174 = buffer %172, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i1>
    %175 = andi %174, %173 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %176 = buffer %155#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i1>
    %177 = ori %176, %175 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %178 = buffer %177, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i1>
    %179:5 = fork [5] %178 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i1>
    %180 = subi %158#0, %161#0 {handshake.bb = 1 : ui32, handshake.name = "subi6"} : <i32>
    %181 = buffer %180, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i32>
    %182:3 = fork [3] %181 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i32>
    %183 = addi %19#1, %32 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %184 = buffer %183, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i32>
    %185:3 = fork [3] %184 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i32>
    %186 = addi %15#1, %34 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i32>
    %187 = cmpi slt, %182#2, %185#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i32>
    %188 = buffer %166, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i32>
    %189 = buffer %182#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i32>
    %190 = select %179#4[%188, %189] {handshake.bb = 1 : ui32, handshake.name = "select20"} : <i1>, <i32>
    %191 = buffer %167, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i32>
    %192 = buffer %185#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i32>
    %193 = select %179#3[%191, %192] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %194 = buffer %169, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i32>
    %195 = buffer %186, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i32>
    %196 = select %179#2[%194, %195] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %197 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %198 = constant %197 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = true} : <>, <i1>
    %199 = xori %179#1, %198 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %200 = buffer %187, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <i1>
    %201 = andi %199, %200 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %202 = buffer %179#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i1>
    %203 = buffer %201, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <i1>
    %204 = ori %202, %203 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %205:5 = fork [5] %204 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i1>
    %206 = subi %182#0, %185#0 {handshake.bb = 1 : ui32, handshake.name = "subi7"} : <i32>
    %207 = buffer %206, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i32>
    %208:2 = fork [2] %207 {handshake.bb = 1 : ui32, handshake.name = "fork32"} : <i32>
    %209 = addi %19#0, %36 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %210 = buffer %209, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer68"} : <i32>
    %211:2 = fork [2] %210 {handshake.bb = 1 : ui32, handshake.name = "fork33"} : <i32>
    %212 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %213 = constant %212 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = 8 : i32} : <>, <i32>
    %214 = addi %15#0, %213 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %215 = cmpi slt, %208#1, %211#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %216 = select %205#4[%190, %208#0] {handshake.bb = 1 : ui32, handshake.name = "select24"} : <i1>, <i32>
    %217 = select %205#3[%193, %211#0] {handshake.bb = 1 : ui32, handshake.name = "select25"} : <i1>, <i32>
    %218 = buffer %214, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer69"} : <i32>
    %219 = select %205#2[%196, %218] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %220 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %221 = constant %220 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %222 = xori %205#1, %221 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %223 = buffer %215, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer70"} : <i1>
    %224 = buffer %222, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer74"} : <i1>
    %225 = andi %224, %223 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %226 = buffer %205#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i1>
    %227 = buffer %225, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer75"} : <i1>
    %228 = ori %226, %227 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %229:4 = fork [4] %228 {handshake.bb = 1 : ui32, handshake.name = "fork34"} : <i1>
    %230 = buffer %219, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer73"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %229#3, %230 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %231 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <>
    %trueResult_8, %falseResult_9 = cond_br %229#2, %231 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %232 = buffer %216, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer71"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %229#1, %232 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink2"} : <i32>
    %233 = buffer %217, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer72"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %229#0, %233 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %234 = mux %index_15 [%8, %trueResult_6] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%trueResult_0, %trueResult_8]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_14 {handshake.name = "sink4"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %234, %0#2 : <i32>, <>
  }
}

