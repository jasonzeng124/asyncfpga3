module {
  handshake.func @sqrtsub(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.000000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %11 = buffer %falseResult_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer70"} : <i32>
    %12 = mux %22#0 [%falseResult_3, %11] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %13 = mux %22#1 [%7, %falseResult_7] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %16:8 = fork [8] %15 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %17 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer71"} : <i32>
    %18 = mux %22#2 [%10, %17] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %20:9 = fork [9] %19 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_9]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %21 = buffer %index, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %22:3 = fork [3] %21 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %24 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 1 : i32} : <>, <i32>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %26 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = 3 : i32} : <>, <i32>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %28 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant21", value = 10 : i32} : <>, <i32>
    %29 = source {handshake.bb = 1 : ui32, handshake.name = "source8"} : <>
    %30 = constant %29 {handshake.bb = 1 : ui32, handshake.name = "constant22", value = 5 : i32} : <>, <i32>
    %31 = source {handshake.bb = 1 : ui32, handshake.name = "source9"} : <>
    %32 = constant %31 {handshake.bb = 1 : ui32, handshake.name = "constant23", value = 12 : i32} : <>, <i32>
    %33 = source {handshake.bb = 1 : ui32, handshake.name = "source10"} : <>
    %34 = constant %33 {handshake.bb = 1 : ui32, handshake.name = "constant24", value = 14 : i32} : <>, <i32>
    %35 = source {handshake.bb = 1 : ui32, handshake.name = "source11"} : <>
    %36 = constant %35 {handshake.bb = 1 : ui32, handshake.name = "constant25", value = 7 : i32} : <>, <i32>
    %37 = source {handshake.bb = 1 : ui32, handshake.name = "source12"} : <>
    %38 = constant %37 {handshake.bb = 1 : ui32, handshake.name = "constant26", value = 16 : i32} : <>, <i32>
    %39 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %40 = subi %39, %20#8 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i32>
    %41:4 = fork [4] %40 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i32>
    %42 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %43 = constant %42 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 2 : i32} : <>, <i32>
    %44 = addi %20#7, %43 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %45:4 = fork [4] %44 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %46 = addi %16#7, %24 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %47 = buffer %41#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i32>
    %48 = cmpi slt, %47, %45#3 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i1>
    %50:4 = fork [4] %49 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %51 = buffer %41#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i32>
    %52 = subi %51, %45#2 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i32>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i32>
    %54:3 = fork [3] %53 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i32>
    %55 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %56 = constant %55 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 4 : i32} : <>, <i32>
    %57 = addi %20#6, %56 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i32>
    %59:3 = fork [3] %58 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i32>
    %60 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %61 = constant %60 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 2 : i32} : <>, <i32>
    %62 = addi %16#6, %61 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %63 = cmpi slt, %54#2, %59#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %64 = select %50#3[%41#1, %54#1] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %65 = select %50#2[%45#1, %59#1] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %66 = buffer %50#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i1>
    %67 = select %66[%46, %62] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %68 = cmpi sge, %41#0, %45#0 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i32>
    %69 = buffer %68, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i1>
    %70 = andi %69, %63 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %71 = ori %50#0, %70 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %72 = buffer %71, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i1>
    %73:5 = fork [5] %72 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i1>
    %74 = subi %54#0, %59#0 {handshake.bb = 1 : ui32, handshake.name = "subi2"} : <i32>
    %75 = buffer %74, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i32>
    %76:3 = fork [3] %75 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i32>
    %77 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_1"} : <>
    %78 = constant %77 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_1", value = 6 : i32} : <>, <i32>
    %79 = buffer %20#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i32>
    %80 = addi %79, %78 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %81 = buffer %80, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i32>
    %82:3 = fork [3] %81 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i32>
    %83 = addi %16#5, %26 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %84 = cmpi slt, %76#2, %82#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %85 = buffer %64, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i32>
    %86 = select %73#4[%85, %76#1] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %87 = buffer %65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i32>
    %88 = buffer %73#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i1>
    %89 = buffer %82#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i32>
    %90 = select %88[%87, %89] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %91 = buffer %73#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i1>
    %92 = select %91[%67, %83] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %93 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_5"} : <>
    %94 = constant %93 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_5", value = true} : <>, <i1>
    %95 = xori %73#1, %94 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %96 = andi %95, %84 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %97 = buffer %73#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i1>
    %98 = buffer %96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i1>
    %99 = ori %97, %98 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %100:5 = fork [5] %99 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %101 = subi %76#0, %82#0 {handshake.bb = 1 : ui32, handshake.name = "subi3"} : <i32>
    %102 = buffer %101, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i32>
    %103:3 = fork [3] %102 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %104 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_1"} : <>
    %105 = constant %104 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_1", value = 8 : i32} : <>, <i32>
    %106 = buffer %20#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %107 = addi %106, %105 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %108 = buffer %107, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i32>
    %109:3 = fork [3] %108 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i32>
    %110 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %111 = constant %110 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 4 : i32} : <>, <i32>
    %112 = addi %16#4, %111 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %113 = cmpi slt, %103#2, %109#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %114 = select %100#4[%86, %103#1] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %115 = select %100#3[%90, %109#1] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %116 = buffer %92, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i32>
    %117 = buffer %100#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i1>
    %118 = select %117[%116, %112] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %119 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_4"} : <>
    %120 = constant %119 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_4", value = true} : <>, <i1>
    %121 = xori %100#1, %120 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %122 = andi %121, %113 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %123 = buffer %100#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i1>
    %124 = buffer %122, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i1>
    %125 = ori %123, %124 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %126:5 = fork [5] %125 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %127 = subi %103#0, %109#0 {handshake.bb = 1 : ui32, handshake.name = "subi4"} : <i32>
    %128 = buffer %127, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i32>
    %129:3 = fork [3] %128 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i32>
    %130 = addi %20#3, %28 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %131 = buffer %130, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i32>
    %132:3 = fork [3] %131 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i32>
    %133 = addi %16#3, %30 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i32>
    %134 = cmpi slt, %129#2, %132#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i32>
    %135 = buffer %114, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i32>
    %136 = select %126#4[%135, %129#1] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %137 = buffer %115, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i32>
    %138 = select %126#3[%137, %132#1] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %139 = select %126#2[%118, %133] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %140 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_3"} : <>
    %141 = constant %140 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_3", value = true} : <>, <i1>
    %142 = xori %126#1, %141 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %143 = andi %142, %134 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %144 = buffer %126#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i1>
    %145 = buffer %143, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i1>
    %146 = ori %144, %145 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %147:5 = fork [5] %146 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %148 = subi %129#0, %132#0 {handshake.bb = 1 : ui32, handshake.name = "subi5"} : <i32>
    %149:3 = fork [3] %148 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i32>
    %150 = addi %20#2, %32 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %151 = buffer %150, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i32>
    %152:3 = fork [3] %151 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i32>
    %153 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %154 = constant %153 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = 6 : i32} : <>, <i32>
    %155 = buffer %16#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %156 = addi %155, %154 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %157 = buffer %149#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i32>
    %158 = cmpi slt, %157, %152#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %159 = buffer %149#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i32>
    %160 = select %147#4[%136, %159] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %161 = buffer %147#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i1>
    %162 = select %161[%138, %152#1] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %163 = buffer %139, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i32>
    %164 = buffer %147#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i1>
    %165 = select %164[%163, %156] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %166 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_2"} : <>
    %167 = constant %166 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_2", value = true} : <>, <i1>
    %168 = xori %147#1, %167 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %169 = buffer %168, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i1>
    %170 = andi %169, %158 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %171 = buffer %147#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i1>
    %172 = ori %171, %170 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %173 = buffer %172, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i1>
    %174:5 = fork [5] %173 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i1>
    %175 = buffer %149#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i32>
    %176 = subi %175, %152#0 {handshake.bb = 1 : ui32, handshake.name = "subi6"} : <i32>
    %177:3 = fork [3] %176 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i32>
    %178 = buffer %20#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %179 = addi %178, %34 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %180:3 = fork [3] %179 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i32>
    %181 = buffer %16#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %182 = addi %181, %36 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i32>
    %183 = buffer %177#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i32>
    %184 = cmpi slt, %183, %180#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i32>
    %185 = buffer %177#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i32>
    %186 = select %174#4[%160, %185] {handshake.bb = 1 : ui32, handshake.name = "select20"} : <i1>, <i32>
    %187 = buffer %162, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i32>
    %188 = select %174#3[%187, %180#1] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %189 = select %174#2[%165, %182] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %190 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %191 = constant %190 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = true} : <>, <i1>
    %192 = xori %174#1, %191 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %193 = andi %192, %184 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %194 = buffer %174#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i1>
    %195 = buffer %193, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i1>
    %196 = ori %194, %195 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %197:5 = fork [5] %196 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i1>
    %198 = buffer %177#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i32>
    %199 = subi %198, %180#0 {handshake.bb = 1 : ui32, handshake.name = "subi7"} : <i32>
    %200:2 = fork [2] %199 {handshake.bb = 1 : ui32, handshake.name = "fork32"} : <i32>
    %201 = addi %20#0, %38 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %202 = buffer %201, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i32>
    %203:2 = fork [2] %202 {handshake.bb = 1 : ui32, handshake.name = "fork33"} : <i32>
    %204 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %205 = constant %204 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = 8 : i32} : <>, <i32>
    %206 = buffer %16#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %207 = addi %206, %205 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %208 = buffer %200#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <i32>
    %209 = cmpi slt, %208, %203#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %210 = buffer %186, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i32>
    %211 = buffer %197#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i1>
    %212 = buffer %200#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <i32>
    %213 = select %211[%210, %212] {handshake.bb = 1 : ui32, handshake.name = "select24"} : <i1>, <i32>
    %214 = buffer %197#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i1>
    %215 = buffer %203#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i32>
    %216 = select %214[%188, %215] {handshake.bb = 1 : ui32, handshake.name = "select25"} : <i1>, <i32>
    %217 = buffer %189, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i32>
    %218 = select %197#2[%217, %207] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %219 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %220 = constant %219 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %221 = buffer %197#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i1>
    %222 = xori %221, %220 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %223 = andi %222, %209 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %224 = buffer %197#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i1>
    %225 = ori %224, %223 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %226:4 = fork [4] %225 {handshake.bb = 1 : ui32, handshake.name = "fork34"} : <i1>
    %227 = buffer %218, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer68"} : <i32>
    %228 = buffer %226#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer69"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %228, %227 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %229 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <>
    %trueResult_8, %falseResult_9 = cond_br %226#2, %229 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %trueResult_10, %falseResult_11 = cond_br %226#1, %213 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink2"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %226#0, %216 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %230 = mux %index_15 [%8, %trueResult_6] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%trueResult_0, %trueResult_8]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_14 {handshake.name = "sink4"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %230, %0#2 : <i32>, <>
  }
}

