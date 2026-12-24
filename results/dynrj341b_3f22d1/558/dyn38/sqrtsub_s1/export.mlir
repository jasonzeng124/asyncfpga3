module {
  handshake.func @sqrtsub(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:5 = fork [5] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = constant %0#4 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 1 : i32} : <>, <i32>
    %3 = cmpi slt, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer91"} : <i1>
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
    %11 = buffer %falseResult_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer87"} : <i32>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer88"} : <i32>
    %13 = mux %24#0 [%falseResult_3, %12] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %14 = buffer %24#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i1>
    %15 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer84"} : <i32>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer85"} : <i32>
    %17 = mux %14 [%7, %16] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %18:8 = fork [8] %17 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %19 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer89"} : <i32>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer90"} : <i32>
    %21 = mux %24#2 [%10, %20] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %22:9 = fork [9] %21 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %23 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer86"} : <>
    %result, %index = control_merge [%falseResult_1, %23]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %24:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %26 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 1 : i32} : <>, <i32>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %28 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = 3 : i32} : <>, <i32>
    %29 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %30 = constant %29 {handshake.bb = 1 : ui32, handshake.name = "constant21", value = 10 : i32} : <>, <i32>
    %31 = source {handshake.bb = 1 : ui32, handshake.name = "source8"} : <>
    %32 = constant %31 {handshake.bb = 1 : ui32, handshake.name = "constant22", value = 5 : i32} : <>, <i32>
    %33 = source {handshake.bb = 1 : ui32, handshake.name = "source9"} : <>
    %34 = constant %33 {handshake.bb = 1 : ui32, handshake.name = "constant23", value = 12 : i32} : <>, <i32>
    %35 = source {handshake.bb = 1 : ui32, handshake.name = "source10"} : <>
    %36 = constant %35 {handshake.bb = 1 : ui32, handshake.name = "constant24", value = 14 : i32} : <>, <i32>
    %37 = source {handshake.bb = 1 : ui32, handshake.name = "source11"} : <>
    %38 = constant %37 {handshake.bb = 1 : ui32, handshake.name = "constant25", value = 7 : i32} : <>, <i32>
    %39 = source {handshake.bb = 1 : ui32, handshake.name = "source12"} : <>
    %40 = constant %39 {handshake.bb = 1 : ui32, handshake.name = "constant26", value = 16 : i32} : <>, <i32>
    %41 = buffer %13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %42 = buffer %22#8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %44 = subi %41, %43 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i32>
    %45:4 = fork [4] %44 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i32>
    %46 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %47 = constant %46 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 2 : i32} : <>, <i32>
    %48 = addi %22#7, %47 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %50:4 = fork [4] %49 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %51 = addi %18#7, %26 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %52 = buffer %50#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i32>
    %53 = cmpi slt, %45#3, %52 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %54:4 = fork [4] %53 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %55 = buffer %45#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %56 = subi %55, %50#2 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i32>
    %57:3 = fork [3] %56 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i32>
    %58 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %59 = constant %58 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 4 : i32} : <>, <i32>
    %60 = addi %22#6, %59 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %61:3 = fork [3] %60 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i32>
    %62 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %63 = constant %62 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 2 : i32} : <>, <i32>
    %64 = addi %18#6, %63 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %65 = buffer %57#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i32>
    %66 = cmpi slt, %65, %61#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %67 = select %54#3[%45#1, %57#1] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %68 = buffer %50#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %69 = select %54#2[%68, %61#1] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %70 = select %54#1[%51, %64] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %71 = cmpi sge, %45#0, %50#0 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i32>
    %72 = buffer %66, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i1>
    %73 = buffer %71, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i1>
    %74 = andi %73, %72 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %75 = buffer %54#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %76 = buffer %75, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %77 = ori %76, %74 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %78 = buffer %77, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i1>
    %79:5 = fork [5] %78 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i1>
    %80 = buffer %57#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i32>
    %81 = buffer %61#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i32>
    %82 = subi %80, %81 {handshake.bb = 1 : ui32, handshake.name = "subi2"} : <i32>
    %83 = buffer %82, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i32>
    %84:3 = fork [3] %83 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i32>
    %85 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_1"} : <>
    %86 = constant %85 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_1", value = 6 : i32} : <>, <i32>
    %87 = buffer %22#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %88 = addi %87, %86 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %89 = buffer %88, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i32>
    %90:3 = fork [3] %89 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i32>
    %91 = addi %18#5, %28 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %92 = cmpi slt, %84#2, %90#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %93 = buffer %67, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i32>
    %94 = buffer %93, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i32>
    %95 = select %79#4[%94, %84#1] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %96 = buffer %69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i32>
    %97 = buffer %96, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i32>
    %98 = select %79#3[%97, %90#1] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %99 = buffer %70, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i32>
    %100 = select %79#2[%99, %91] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %101 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_5"} : <>
    %102 = constant %101 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_5", value = true} : <>, <i1>
    %103 = xori %79#1, %102 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %104 = andi %103, %92 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %105 = buffer %79#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i1>
    %106 = buffer %104, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i1>
    %107 = buffer %106, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i1>
    %108 = ori %105, %107 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %109 = buffer %108, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i1>
    %110:5 = fork [5] %109 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %111 = subi %84#0, %90#0 {handshake.bb = 1 : ui32, handshake.name = "subi3"} : <i32>
    %112:3 = fork [3] %111 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %113 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_1"} : <>
    %114 = constant %113 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_1", value = 8 : i32} : <>, <i32>
    %115 = addi %22#4, %114 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %116 = buffer %115, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i32>
    %117 = buffer %116, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i32>
    %118:3 = fork [3] %117 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i32>
    %119 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %120 = constant %119 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 4 : i32} : <>, <i32>
    %121 = addi %18#4, %120 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %122 = buffer %112#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i32>
    %123 = cmpi slt, %122, %118#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %124 = select %110#4[%95, %112#1] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %125 = buffer %98, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i32>
    %126 = select %110#3[%125, %118#1] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %127 = buffer %100, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i32>
    %128 = buffer %127, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i32>
    %129 = buffer %110#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i1>
    %130 = select %129[%128, %121] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %131 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_4"} : <>
    %132 = constant %131 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_4", value = true} : <>, <i1>
    %133 = xori %110#1, %132 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %134 = andi %133, %123 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %135 = ori %110#0, %134 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %136 = buffer %135, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i1>
    %137:5 = fork [5] %136 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %138 = buffer %112#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i32>
    %139 = subi %138, %118#0 {handshake.bb = 1 : ui32, handshake.name = "subi4"} : <i32>
    %140:3 = fork [3] %139 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i32>
    %141 = addi %22#3, %30 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %142 = buffer %141, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i32>
    %143 = buffer %142, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i32>
    %144:3 = fork [3] %143 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i32>
    %145 = addi %18#3, %32 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i32>
    %146 = buffer %140#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i32>
    %147 = buffer %146, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i32>
    %148 = cmpi slt, %147, %144#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i32>
    %149 = select %137#4[%124, %140#1] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %150 = buffer %137#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i1>
    %151 = buffer %150, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i1>
    %152 = select %151[%126, %144#1] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %153 = buffer %130, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i32>
    %154 = buffer %153, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i32>
    %155 = buffer %137#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i1>
    %156 = select %155[%154, %145] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %157 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_3"} : <>
    %158 = constant %157 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_3", value = true} : <>, <i1>
    %159 = xori %137#1, %158 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %160 = buffer %159, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i1>
    %161 = andi %160, %148 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %162 = buffer %137#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i1>
    %163 = buffer %162, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i1>
    %164 = buffer %161, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i1>
    %165 = ori %163, %164 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %166:5 = fork [5] %165 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %167 = subi %140#0, %144#0 {handshake.bb = 1 : ui32, handshake.name = "subi5"} : <i32>
    %168:3 = fork [3] %167 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i32>
    %169 = buffer %22#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %170 = addi %169, %34 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %171:3 = fork [3] %170 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i32>
    %172 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %173 = constant %172 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = 6 : i32} : <>, <i32>
    %174 = addi %18#2, %173 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %175 = buffer %171#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i32>
    %176 = cmpi slt, %168#2, %175 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %177 = buffer %149, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i32>
    %178 = buffer %168#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i32>
    %179 = buffer %178, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i32>
    %180 = select %166#4[%177, %179] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %181 = select %166#3[%152, %171#1] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %182 = buffer %166#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i1>
    %183 = select %182[%156, %174] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %184 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_2"} : <>
    %185 = constant %184 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_2", value = true} : <>, <i1>
    %186 = xori %166#1, %185 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %187 = buffer %176, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i1>
    %188 = buffer %187, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i1>
    %189 = andi %186, %188 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %190 = buffer %189, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <i1>
    %191 = buffer %190, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <i1>
    %192 = ori %166#0, %191 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %193 = buffer %192, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i1>
    %194 = buffer %193, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i1>
    %195:5 = fork [5] %194 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i1>
    %196 = buffer %168#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i32>
    %197 = subi %196, %171#0 {handshake.bb = 1 : ui32, handshake.name = "subi6"} : <i32>
    %198 = buffer %197, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer68"} : <i32>
    %199 = buffer %198, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer69"} : <i32>
    %200:3 = fork [3] %199 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i32>
    %201 = addi %22#1, %36 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %202 = buffer %201, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer73"} : <i32>
    %203 = buffer %202, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer74"} : <i32>
    %204:3 = fork [3] %203 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i32>
    %205 = addi %18#1, %38 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i32>
    %206 = buffer %200#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer72"} : <i32>
    %207 = cmpi slt, %206, %204#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i32>
    %208 = buffer %200#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer71"} : <i32>
    %209 = select %195#4[%180, %208] {handshake.bb = 1 : ui32, handshake.name = "select20"} : <i1>, <i32>
    %210 = buffer %181, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i32>
    %211 = buffer %210, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i32>
    %212 = select %195#3[%211, %204#1] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %213 = buffer %183, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i32>
    %214 = buffer %213, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i32>
    %215 = select %195#2[%214, %205] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %216 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %217 = constant %216 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = true} : <>, <i1>
    %218 = xori %195#1, %217 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %219 = buffer %207, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer75"} : <i1>
    %220 = andi %218, %219 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %221 = ori %195#0, %220 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %222:5 = fork [5] %221 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i1>
    %223 = buffer %200#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer70"} : <i32>
    %224 = subi %223, %204#0 {handshake.bb = 1 : ui32, handshake.name = "subi7"} : <i32>
    %225:2 = fork [2] %224 {handshake.bb = 1 : ui32, handshake.name = "fork32"} : <i32>
    %226 = addi %22#0, %40 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %227:2 = fork [2] %226 {handshake.bb = 1 : ui32, handshake.name = "fork33"} : <i32>
    %228 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %229 = constant %228 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = 8 : i32} : <>, <i32>
    %230 = addi %18#0, %229 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %231 = buffer %227#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer77"} : <i32>
    %232 = cmpi slt, %225#1, %231 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %233 = buffer %209, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer76"} : <i32>
    %234 = select %222#4[%233, %225#0] {handshake.bb = 1 : ui32, handshake.name = "select24"} : <i1>, <i32>
    %235 = select %222#3[%212, %227#0] {handshake.bb = 1 : ui32, handshake.name = "select25"} : <i1>, <i32>
    %236 = select %222#2[%215, %230] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %237 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %238 = constant %237 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %239 = xori %222#1, %238 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %240 = buffer %232, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer78"} : <i1>
    %241 = buffer %240, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer79"} : <i1>
    %242 = andi %239, %241 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %243 = buffer %242, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer81"} : <i1>
    %244 = buffer %243, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer82"} : <i1>
    %245 = ori %222#0, %244 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %246:4 = fork [4] %245 {handshake.bb = 1 : ui32, handshake.name = "fork34"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %246#3, %236 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %247 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %248 = buffer %246#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer83"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %248, %247 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %trueResult_10, %falseResult_11 = cond_br %246#1, %234 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink2"} : <i32>
    %249 = buffer %235, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer80"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %246#0, %249 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %250 = mux %index_15 [%8, %trueResult_6] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%trueResult_0, %trueResult_8]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_14 {handshake.name = "sink4"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %250, %0#2 : <i32>, <>
  }
}

