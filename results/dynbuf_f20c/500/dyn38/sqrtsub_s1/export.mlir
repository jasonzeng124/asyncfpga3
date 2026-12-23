module {
  handshake.func @sqrtsub(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.16666666999999999 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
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
    %43:4 = fork [4] %42 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %44 = addi %14#7, %21 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %45 = cmpi slt, %39#3, %43#3 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %46:4 = fork [4] %45 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %47 = subi %39#2, %43#2 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i32>
    %48:3 = fork [3] %47 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i32>
    %49 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %50 = constant %49 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 4 : i32} : <>, <i32>
    %51 = addi %18#6, %50 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %52:3 = fork [3] %51 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i32>
    %53 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %54 = constant %53 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 2 : i32} : <>, <i32>
    %55 = addi %14#6, %54 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %56 = cmpi slt, %48#2, %52#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %57 = select %46#3[%39#1, %48#1] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %58 = select %46#2[%43#1, %52#1] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %59 = select %46#1[%44, %55] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %60 = cmpi sge, %39#0, %43#0 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i32>
    %61 = andi %60, %56 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %62 = ori %46#0, %61 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %64:5 = fork [5] %63 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i1>
    %65 = subi %48#0, %52#0 {handshake.bb = 1 : ui32, handshake.name = "subi2"} : <i32>
    %66 = buffer %65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i32>
    %67:3 = fork [3] %66 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i32>
    %68 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_1"} : <>
    %69 = constant %68 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_1", value = 6 : i32} : <>, <i32>
    %70 = buffer %18#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i32>
    %71 = addi %70, %69 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %72:3 = fork [3] %71 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i32>
    %73 = addi %14#5, %23 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %74 = cmpi slt, %67#2, %72#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %75 = select %64#4[%57, %67#1] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %76 = select %64#3[%58, %72#1] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %77 = buffer %73, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i32>
    %78 = select %64#2[%59, %77] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %79 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_5"} : <>
    %80 = constant %79 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_5", value = true} : <>, <i1>
    %81 = xori %64#1, %80 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %82 = andi %81, %74 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %83 = ori %64#0, %82 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %84:5 = fork [5] %83 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %85 = subi %67#0, %72#0 {handshake.bb = 1 : ui32, handshake.name = "subi3"} : <i32>
    %86:3 = fork [3] %85 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %87 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_1"} : <>
    %88 = constant %87 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_1", value = 8 : i32} : <>, <i32>
    %89 = buffer %18#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %90 = addi %89, %88 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %91:3 = fork [3] %90 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i32>
    %92 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %93 = constant %92 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 4 : i32} : <>, <i32>
    %94 = addi %14#4, %93 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %95 = cmpi slt, %86#2, %91#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %96 = select %84#4[%75, %86#1] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %97 = select %84#3[%76, %91#1] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %98 = buffer %94, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i32>
    %99 = select %84#2[%78, %98] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %100 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_4"} : <>
    %101 = constant %100 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_4", value = true} : <>, <i1>
    %102 = xori %84#1, %101 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %103 = andi %102, %95 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %104 = buffer %84#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i1>
    %105 = buffer %103, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i1>
    %106 = ori %104, %105 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %107:5 = fork [5] %106 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %108 = subi %86#0, %91#0 {handshake.bb = 1 : ui32, handshake.name = "subi4"} : <i32>
    %109:3 = fork [3] %108 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i32>
    %110 = buffer %18#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %111 = addi %110, %25 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %112:3 = fork [3] %111 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i32>
    %113 = addi %14#3, %27 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i32>
    %114 = cmpi slt, %109#2, %112#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i32>
    %115 = buffer %96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i32>
    %116 = buffer %109#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i32>
    %117 = select %107#4[%115, %116] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %118 = buffer %97, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i32>
    %119 = buffer %112#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i32>
    %120 = select %107#3[%118, %119] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %121 = buffer %113, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i32>
    %122 = select %107#2[%99, %121] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %123 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_3"} : <>
    %124 = constant %123 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_3", value = true} : <>, <i1>
    %125 = xori %107#1, %124 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %126 = buffer %114, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i1>
    %127 = buffer %125, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i1>
    %128 = andi %127, %126 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %129 = buffer %107#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i1>
    %130 = buffer %128, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i1>
    %131 = ori %129, %130 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %132:5 = fork [5] %131 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %133 = subi %109#0, %112#0 {handshake.bb = 1 : ui32, handshake.name = "subi5"} : <i32>
    %134 = buffer %133, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i32>
    %135:3 = fork [3] %134 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i32>
    %136 = addi %18#2, %29 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %137 = buffer %136, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i32>
    %138:3 = fork [3] %137 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i32>
    %139 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %140 = constant %139 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = 6 : i32} : <>, <i32>
    %141 = addi %14#2, %140 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %142 = cmpi slt, %135#2, %138#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %143 = select %132#4[%117, %135#1] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %144 = select %132#3[%120, %138#1] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %145 = buffer %122, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i32>
    %146 = buffer %141, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i32>
    %147 = select %132#2[%145, %146] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %148 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_2"} : <>
    %149 = constant %148 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_2", value = true} : <>, <i1>
    %150 = xori %132#1, %149 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %151 = andi %150, %142 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %152 = ori %132#0, %151 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %153:5 = fork [5] %152 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i1>
    %154 = subi %135#0, %138#0 {handshake.bb = 1 : ui32, handshake.name = "subi6"} : <i32>
    %155:3 = fork [3] %154 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i32>
    %156 = addi %18#1, %31 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %157 = buffer %156, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i32>
    %158:3 = fork [3] %157 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i32>
    %159 = buffer %14#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %160 = addi %159, %33 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i32>
    %161 = buffer %155#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i32>
    %162 = cmpi slt, %161, %158#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i32>
    %163 = select %153#4[%143, %155#1] {handshake.bb = 1 : ui32, handshake.name = "select20"} : <i1>, <i32>
    %164 = buffer %153#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i1>
    %165 = select %164[%144, %158#1] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %166 = buffer %153#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i1>
    %167 = select %166[%147, %160] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %168 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %169 = constant %168 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = true} : <>, <i1>
    %170 = buffer %153#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i1>
    %171 = xori %170, %169 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %172 = andi %171, %162 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %173 = buffer %153#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i1>
    %174 = ori %173, %172 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %175 = buffer %174, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i1>
    %176:5 = fork [5] %175 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i1>
    %177 = buffer %155#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i32>
    %178 = subi %177, %158#0 {handshake.bb = 1 : ui32, handshake.name = "subi7"} : <i32>
    %179 = buffer %178, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i32>
    %180:2 = fork [2] %179 {handshake.bb = 1 : ui32, handshake.name = "fork32"} : <i32>
    %181 = addi %18#0, %35 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %182 = buffer %181, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i32>
    %183:2 = fork [2] %182 {handshake.bb = 1 : ui32, handshake.name = "fork33"} : <i32>
    %184 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %185 = constant %184 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = 8 : i32} : <>, <i32>
    %186 = buffer %14#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %187 = addi %186, %185 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %188 = cmpi slt, %180#1, %183#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %189 = buffer %163, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i32>
    %190 = select %176#4[%189, %180#0] {handshake.bb = 1 : ui32, handshake.name = "select24"} : <i1>, <i32>
    %191 = select %176#3[%165, %183#0] {handshake.bb = 1 : ui32, handshake.name = "select25"} : <i1>, <i32>
    %192 = select %176#2[%167, %187] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %193 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %194 = constant %193 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %195 = xori %176#1, %194 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %196 = andi %195, %188 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %197 = ori %176#0, %196 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %198:4 = fork [4] %197 {handshake.bb = 1 : ui32, handshake.name = "fork34"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %198#3, %192 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %199 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <>
    %trueResult_8, %falseResult_9 = cond_br %198#2, %199 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %trueResult_10, %falseResult_11 = cond_br %198#1, %190 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink2"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %198#0, %191 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %200 = mux %index_15 [%7, %trueResult_6] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%trueResult_0, %trueResult_8]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_14 {handshake.name = "sink4"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %200, %0#2 : <i32>, <>
  }
}

