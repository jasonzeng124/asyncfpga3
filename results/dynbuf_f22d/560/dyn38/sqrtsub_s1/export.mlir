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
    %10 = mux %21#0 [%falseResult_3, %falseResult_11] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %11 = mux %21#1 [%6, %falseResult_7] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %14:8 = fork [8] %13 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %15 = mux %21#2 [%9, %falseResult_13] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %18:9 = fork [9] %17 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %19 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <>
    %result, %index = control_merge [%falseResult_1, %20]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %21:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %23 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 1 : i32} : <>, <i32>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %25 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = 3 : i32} : <>, <i32>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %27 = constant %26 {handshake.bb = 1 : ui32, handshake.name = "constant21", value = 10 : i32} : <>, <i32>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source8"} : <>
    %29 = constant %28 {handshake.bb = 1 : ui32, handshake.name = "constant22", value = 5 : i32} : <>, <i32>
    %30 = source {handshake.bb = 1 : ui32, handshake.name = "source9"} : <>
    %31 = constant %30 {handshake.bb = 1 : ui32, handshake.name = "constant23", value = 12 : i32} : <>, <i32>
    %32 = source {handshake.bb = 1 : ui32, handshake.name = "source10"} : <>
    %33 = constant %32 {handshake.bb = 1 : ui32, handshake.name = "constant24", value = 14 : i32} : <>, <i32>
    %34 = source {handshake.bb = 1 : ui32, handshake.name = "source11"} : <>
    %35 = constant %34 {handshake.bb = 1 : ui32, handshake.name = "constant25", value = 7 : i32} : <>, <i32>
    %36 = source {handshake.bb = 1 : ui32, handshake.name = "source12"} : <>
    %37 = constant %36 {handshake.bb = 1 : ui32, handshake.name = "constant26", value = 16 : i32} : <>, <i32>
    %38 = buffer %10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %40 = subi %39, %18#8 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i32>
    %41:4 = fork [4] %40 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i32>
    %42 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %43 = constant %42 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 2 : i32} : <>, <i32>
    %44 = addi %18#7, %43 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %45:4 = fork [4] %44 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %46 = addi %14#7, %23 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %47 = cmpi slt, %41#3, %45#3 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %50:4 = fork [4] %49 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %51 = subi %41#2, %45#2 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i32>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i32>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i32>
    %54:3 = fork [3] %53 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i32>
    %55 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %56 = constant %55 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 4 : i32} : <>, <i32>
    %57 = addi %18#6, %56 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %58:3 = fork [3] %57 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i32>
    %59 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %60 = constant %59 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 2 : i32} : <>, <i32>
    %61 = addi %14#6, %60 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %62 = cmpi slt, %54#2, %58#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %63 = select %50#3[%41#1, %54#1] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %64 = select %50#2[%45#1, %58#1] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %65 = select %50#1[%46, %61] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %66 = cmpi sge, %41#0, %45#0 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i32>
    %67 = andi %66, %62 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %68 = buffer %50#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %69 = buffer %68, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %70 = buffer %67, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i1>
    %71 = buffer %70, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i1>
    %72 = ori %69, %71 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %73:5 = fork [5] %72 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i1>
    %74 = subi %54#0, %58#0 {handshake.bb = 1 : ui32, handshake.name = "subi2"} : <i32>
    %75:3 = fork [3] %74 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i32>
    %76 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_1"} : <>
    %77 = constant %76 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_1", value = 6 : i32} : <>, <i32>
    %78 = addi %18#5, %77 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %79:3 = fork [3] %78 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i32>
    %80 = addi %14#5, %25 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %81 = cmpi slt, %75#2, %79#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %82 = select %73#4[%63, %75#1] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %83 = select %73#3[%64, %79#1] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %84 = select %73#2[%65, %80] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %85 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_5"} : <>
    %86 = constant %85 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_5", value = true} : <>, <i1>
    %87 = xori %73#1, %86 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %88 = andi %87, %81 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %89 = buffer %88, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i1>
    %90 = buffer %89, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i1>
    %91 = ori %73#0, %90 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %92:5 = fork [5] %91 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %93 = subi %75#0, %79#0 {handshake.bb = 1 : ui32, handshake.name = "subi3"} : <i32>
    %94 = buffer %93, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i32>
    %95 = buffer %94, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i32>
    %96:3 = fork [3] %95 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %97 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_1"} : <>
    %98 = constant %97 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_1", value = 8 : i32} : <>, <i32>
    %99 = addi %18#4, %98 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %100:3 = fork [3] %99 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i32>
    %101 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %102 = constant %101 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 4 : i32} : <>, <i32>
    %103 = addi %14#4, %102 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %104 = cmpi slt, %96#2, %100#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %105 = buffer %82, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i32>
    %106 = buffer %105, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i32>
    %107 = select %92#4[%106, %96#1] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %108 = select %92#3[%83, %100#1] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %109 = select %92#2[%84, %103] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %110 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_4"} : <>
    %111 = constant %110 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_4", value = true} : <>, <i1>
    %112 = xori %92#1, %111 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %113 = andi %112, %104 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %114 = buffer %113, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i1>
    %115 = buffer %114, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i1>
    %116 = ori %92#0, %115 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %117 = buffer %116, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i1>
    %118 = buffer %117, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i1>
    %119:5 = fork [5] %118 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %120 = subi %96#0, %100#0 {handshake.bb = 1 : ui32, handshake.name = "subi4"} : <i32>
    %121:3 = fork [3] %120 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i32>
    %122 = addi %18#3, %27 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %123 = buffer %122, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i32>
    %124 = buffer %123, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i32>
    %125:3 = fork [3] %124 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i32>
    %126 = addi %14#3, %29 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i32>
    %127 = cmpi slt, %121#2, %125#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i32>
    %128 = select %119#4[%107, %121#1] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %129 = buffer %108, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i32>
    %130 = buffer %129, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i32>
    %131 = select %119#3[%130, %125#1] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %132 = select %119#2[%109, %126] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %133 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_3"} : <>
    %134 = constant %133 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_3", value = true} : <>, <i1>
    %135 = xori %119#1, %134 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %136 = andi %135, %127 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %137 = ori %119#0, %136 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %138 = buffer %137, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i1>
    %139 = buffer %138, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i1>
    %140:5 = fork [5] %139 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %141 = subi %121#0, %125#0 {handshake.bb = 1 : ui32, handshake.name = "subi5"} : <i32>
    %142:3 = fork [3] %141 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i32>
    %143 = addi %18#2, %31 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %144:3 = fork [3] %143 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i32>
    %145 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %146 = constant %145 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = 6 : i32} : <>, <i32>
    %147 = addi %14#2, %146 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %148 = cmpi slt, %142#2, %144#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %149 = select %140#4[%128, %142#1] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %150 = select %140#3[%131, %144#1] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %151 = select %140#2[%132, %147] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %152 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_2"} : <>
    %153 = constant %152 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_2", value = true} : <>, <i1>
    %154 = xori %140#1, %153 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %155 = buffer %148, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i1>
    %156 = andi %154, %155 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %157 = buffer %156, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i1>
    %158 = buffer %157, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i1>
    %159 = ori %140#0, %158 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %160:5 = fork [5] %159 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i1>
    %161 = buffer %142#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i32>
    %162 = buffer %161, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i32>
    %163 = subi %162, %144#0 {handshake.bb = 1 : ui32, handshake.name = "subi6"} : <i32>
    %164:3 = fork [3] %163 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i32>
    %165 = addi %18#1, %33 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %166:3 = fork [3] %165 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i32>
    %167 = addi %14#1, %35 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i32>
    %168 = cmpi slt, %164#2, %166#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i32>
    %169 = buffer %149, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i32>
    %170 = buffer %169, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i32>
    %171 = select %160#4[%170, %164#1] {handshake.bb = 1 : ui32, handshake.name = "select20"} : <i1>, <i32>
    %172 = select %160#3[%150, %166#1] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %173 = buffer %151, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i32>
    %174 = buffer %173, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i32>
    %175 = select %160#2[%174, %167] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %176 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %177 = constant %176 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = true} : <>, <i1>
    %178 = xori %160#1, %177 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %179 = andi %178, %168 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %180 = buffer %160#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i1>
    %181 = buffer %180, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i1>
    %182 = buffer %179, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i1>
    %183 = buffer %182, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i1>
    %184 = ori %181, %183 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %185 = buffer %184, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i1>
    %186 = buffer %185, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i1>
    %187:5 = fork [5] %186 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i1>
    %188 = buffer %164#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i32>
    %189 = buffer %188, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i32>
    %190 = subi %189, %166#0 {handshake.bb = 1 : ui32, handshake.name = "subi7"} : <i32>
    %191:2 = fork [2] %190 {handshake.bb = 1 : ui32, handshake.name = "fork32"} : <i32>
    %192 = addi %18#0, %37 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %193:2 = fork [2] %192 {handshake.bb = 1 : ui32, handshake.name = "fork33"} : <i32>
    %194 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %195 = constant %194 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = 8 : i32} : <>, <i32>
    %196 = addi %14#0, %195 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %197 = cmpi slt, %191#1, %193#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %198 = select %187#4[%171, %191#0] {handshake.bb = 1 : ui32, handshake.name = "select24"} : <i1>, <i32>
    %199 = select %187#3[%172, %193#0] {handshake.bb = 1 : ui32, handshake.name = "select25"} : <i1>, <i32>
    %200 = select %187#2[%175, %196] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %201 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %202 = constant %201 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %203 = xori %187#1, %202 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %204 = andi %203, %197 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %205 = buffer %204, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i1>
    %206 = buffer %205, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i1>
    %207 = ori %187#0, %206 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %208:4 = fork [4] %207 {handshake.bb = 1 : ui32, handshake.name = "fork34"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %208#3, %200 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %209 = buffer %result, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %trueResult_8, %falseResult_9 = cond_br %208#2, %209 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %trueResult_10, %falseResult_11 = cond_br %208#1, %198 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink2"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %208#0, %199 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %210 = mux %index_15 [%7, %trueResult_6] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%trueResult_0, %trueResult_8]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_14 {handshake.name = "sink4"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %210, %0#2 : <i32>, <>
  }
}

