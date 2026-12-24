module {
  handshake.func @sqrtsub(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.076923077000000006 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %15:8 = fork [8] %14 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %16 = mux %19#2 [%10, %falseResult_13] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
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
    %36 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %37 = subi %36, %18#8 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i32>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %39:4 = fork [4] %38 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i32>
    %40 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %41 = constant %40 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 2 : i32} : <>, <i32>
    %42 = addi %18#7, %41 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i32>
    %44:4 = fork [4] %43 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %45 = addi %15#7, %21 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %46 = cmpi slt, %39#3, %44#3 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %48:4 = fork [4] %47 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %49 = subi %39#2, %44#2 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i32>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i32>
    %51:3 = fork [3] %50 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i32>
    %52 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %53 = constant %52 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 4 : i32} : <>, <i32>
    %54 = addi %18#6, %53 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i32>
    %56:3 = fork [3] %55 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i32>
    %57 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %58 = constant %57 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 2 : i32} : <>, <i32>
    %59 = addi %15#6, %58 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %60 = cmpi slt, %51#2, %56#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %61 = buffer %51#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i32>
    %62 = select %48#3[%39#1, %61] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %63 = buffer %56#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i32>
    %64 = select %48#2[%44#1, %63] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %65 = select %48#1[%45, %59] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %66 = buffer %39#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %67 = buffer %44#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i32>
    %68 = cmpi sge, %66, %67 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i32>
    %69 = andi %68, %60 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %70 = buffer %69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i1>
    %71 = ori %48#0, %70 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %72:5 = fork [5] %71 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i1>
    %73 = subi %51#0, %56#0 {handshake.bb = 1 : ui32, handshake.name = "subi2"} : <i32>
    %74 = buffer %73, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i32>
    %75:3 = fork [3] %74 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i32>
    %76 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_1"} : <>
    %77 = constant %76 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_1", value = 6 : i32} : <>, <i32>
    %78 = addi %18#5, %77 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %79 = buffer %78, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i32>
    %80:3 = fork [3] %79 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i32>
    %81 = addi %15#5, %23 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %82 = cmpi slt, %75#2, %80#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %83 = select %72#4[%62, %75#1] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %84 = buffer %64, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i32>
    %85 = buffer %72#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i1>
    %86 = buffer %80#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i32>
    %87 = select %85[%84, %86] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %88 = buffer %65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i32>
    %89 = select %72#2[%88, %81] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %90 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_5"} : <>
    %91 = constant %90 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_5", value = true} : <>, <i1>
    %92 = xori %72#1, %91 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %93 = buffer %82, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i1>
    %94 = buffer %92, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i1>
    %95 = andi %94, %93 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %96 = buffer %72#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i1>
    %97 = ori %96, %95 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %98 = buffer %97, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i1>
    %99:5 = fork [5] %98 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %100 = subi %75#0, %80#0 {handshake.bb = 1 : ui32, handshake.name = "subi3"} : <i32>
    %101 = buffer %100, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i32>
    %102:3 = fork [3] %101 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %103 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_1"} : <>
    %104 = constant %103 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_1", value = 8 : i32} : <>, <i32>
    %105 = addi %18#4, %104 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %106 = buffer %105, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i32>
    %107:3 = fork [3] %106 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i32>
    %108 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %109 = constant %108 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 4 : i32} : <>, <i32>
    %110 = addi %15#4, %109 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %111 = cmpi slt, %102#2, %107#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %112 = buffer %83, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i32>
    %113 = select %99#4[%112, %102#1] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %114 = select %99#3[%87, %107#1] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %115 = buffer %89, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i32>
    %116 = buffer %110, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i32>
    %117 = select %99#2[%115, %116] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %118 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_4"} : <>
    %119 = constant %118 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_4", value = true} : <>, <i1>
    %120 = xori %99#1, %119 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %121 = andi %120, %111 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %122 = buffer %99#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i1>
    %123 = buffer %121, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i1>
    %124 = ori %122, %123 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %125:5 = fork [5] %124 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %126 = subi %102#0, %107#0 {handshake.bb = 1 : ui32, handshake.name = "subi4"} : <i32>
    %127 = buffer %126, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i32>
    %128:3 = fork [3] %127 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i32>
    %129 = addi %18#3, %25 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %130 = buffer %129, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i32>
    %131:3 = fork [3] %130 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i32>
    %132 = buffer %15#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %133 = addi %132, %27 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i32>
    %134 = cmpi slt, %128#2, %131#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i32>
    %135 = select %125#4[%113, %128#1] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %136 = buffer %114, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i32>
    %137 = select %125#3[%136, %131#1] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %138 = select %125#2[%117, %133] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %139 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_3"} : <>
    %140 = constant %139 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_3", value = true} : <>, <i1>
    %141 = xori %125#1, %140 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %142 = buffer %134, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i1>
    %143 = buffer %141, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i1>
    %144 = andi %143, %142 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %145 = buffer %125#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i1>
    %146 = ori %145, %144 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %147 = buffer %146, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i1>
    %148:5 = fork [5] %147 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %149 = subi %128#0, %131#0 {handshake.bb = 1 : ui32, handshake.name = "subi5"} : <i32>
    %150 = buffer %149, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i32>
    %151:3 = fork [3] %150 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i32>
    %152 = addi %18#2, %29 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %153 = buffer %152, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i32>
    %154:3 = fork [3] %153 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i32>
    %155 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %156 = constant %155 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = 6 : i32} : <>, <i32>
    %157 = addi %15#2, %156 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %158 = cmpi slt, %151#2, %154#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %159 = buffer %135, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i32>
    %160 = select %148#4[%159, %151#1] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %161 = buffer %137, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i32>
    %162 = select %148#3[%161, %154#1] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %163 = buffer %138, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i32>
    %164 = buffer %148#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i1>
    %165 = buffer %157, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i32>
    %166 = select %164[%163, %165] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %167 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_2"} : <>
    %168 = constant %167 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_2", value = true} : <>, <i1>
    %169 = xori %148#1, %168 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %170 = andi %169, %158 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %171 = buffer %148#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i1>
    %172 = buffer %170, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i1>
    %173 = ori %171, %172 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %174 = buffer %173, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i1>
    %175:5 = fork [5] %174 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i1>
    %176 = subi %151#0, %154#0 {handshake.bb = 1 : ui32, handshake.name = "subi6"} : <i32>
    %177 = buffer %176, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i32>
    %178:3 = fork [3] %177 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i32>
    %179 = addi %18#1, %31 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %180 = buffer %179, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i32>
    %181:3 = fork [3] %180 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i32>
    %182 = buffer %15#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %183 = addi %182, %33 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i32>
    %184 = cmpi slt, %178#2, %181#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i32>
    %185 = buffer %160, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i32>
    %186 = select %175#4[%185, %178#1] {handshake.bb = 1 : ui32, handshake.name = "select20"} : <i1>, <i32>
    %187 = buffer %162, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i32>
    %188 = select %175#3[%187, %181#1] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %189 = select %175#2[%166, %183] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %190 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %191 = constant %190 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = true} : <>, <i1>
    %192 = xori %175#1, %191 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %193 = andi %192, %184 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %194 = buffer %175#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i1>
    %195 = buffer %193, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i1>
    %196 = ori %194, %195 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %197:5 = fork [5] %196 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i1>
    %198 = subi %178#0, %181#0 {handshake.bb = 1 : ui32, handshake.name = "subi7"} : <i32>
    %199 = buffer %198, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i32>
    %200:2 = fork [2] %199 {handshake.bb = 1 : ui32, handshake.name = "fork32"} : <i32>
    %201 = addi %18#0, %35 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %202 = buffer %201, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i32>
    %203:2 = fork [2] %202 {handshake.bb = 1 : ui32, handshake.name = "fork33"} : <i32>
    %204 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %205 = constant %204 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = 8 : i32} : <>, <i32>
    %206 = addi %15#0, %205 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %207 = cmpi slt, %200#1, %203#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %208 = select %197#4[%186, %200#0] {handshake.bb = 1 : ui32, handshake.name = "select24"} : <i1>, <i32>
    %209 = select %197#3[%188, %203#0] {handshake.bb = 1 : ui32, handshake.name = "select25"} : <i1>, <i32>
    %210 = buffer %189, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i32>
    %211 = buffer %206, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i32>
    %212 = select %197#2[%210, %211] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %213 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %214 = constant %213 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %215 = xori %197#1, %214 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %216 = buffer %207, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i1>
    %217 = buffer %215, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i1>
    %218 = andi %217, %216 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %219 = buffer %197#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i1>
    %220 = ori %219, %218 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %221 = buffer %220, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer68"} : <i1>
    %222:4 = fork [4] %221 {handshake.bb = 1 : ui32, handshake.name = "fork34"} : <i1>
    %223 = buffer %212, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %222#3, %223 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %224 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <>
    %trueResult_8, %falseResult_9 = cond_br %222#2, %224 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %225 = buffer %208, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %222#1, %225 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink2"} : <i32>
    %226 = buffer %209, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %222#0, %226 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %227 = mux %index_15 [%8, %trueResult_6] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%trueResult_0, %trueResult_8]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_14 {handshake.name = "sink4"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %227, %0#2 : <i32>, <>
  }
}

