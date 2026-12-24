module {
  handshake.func @sqrtsub(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.041666666999999998 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %70 = buffer %68, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i1>
    %71 = andi %70, %69 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %72 = buffer %50#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %73 = buffer %71, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i1>
    %74 = ori %72, %73 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %75 = buffer %74, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i1>
    %76:5 = fork [5] %75 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i1>
    %77 = subi %53#0, %58#0 {handshake.bb = 1 : ui32, handshake.name = "subi2"} : <i32>
    %78 = buffer %77, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i32>
    %79:3 = fork [3] %78 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i32>
    %80 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_1"} : <>
    %81 = constant %80 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_1", value = 6 : i32} : <>, <i32>
    %82 = addi %19#5, %81 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %83 = buffer %82, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i32>
    %84:3 = fork [3] %83 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i32>
    %85 = addi %15#5, %24 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %86 = cmpi slt, %79#2, %84#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %87 = buffer %63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i32>
    %88 = select %76#4[%87, %79#1] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %89 = buffer %64, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i32>
    %90 = select %76#3[%89, %84#1] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %91 = buffer %67, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i32>
    %92 = buffer %85, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i32>
    %93 = select %76#2[%91, %92] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %94 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_5"} : <>
    %95 = constant %94 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_5", value = true} : <>, <i1>
    %96 = xori %76#1, %95 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %97 = buffer %86, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i1>
    %98 = buffer %96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i1>
    %99 = andi %98, %97 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %100 = buffer %76#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i1>
    %101 = buffer %99, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i1>
    %102 = ori %100, %101 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %103 = buffer %102, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i1>
    %104:5 = fork [5] %103 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %105 = subi %79#0, %84#0 {handshake.bb = 1 : ui32, handshake.name = "subi3"} : <i32>
    %106 = buffer %105, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i32>
    %107:3 = fork [3] %106 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %108 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_1"} : <>
    %109 = constant %108 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_1", value = 8 : i32} : <>, <i32>
    %110 = addi %19#4, %109 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %111 = buffer %110, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i32>
    %112:3 = fork [3] %111 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i32>
    %113 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %114 = constant %113 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 4 : i32} : <>, <i32>
    %115 = addi %15#4, %114 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %116 = cmpi slt, %107#2, %112#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %117 = buffer %88, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i32>
    %118 = select %104#4[%117, %107#1] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %119 = buffer %90, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i32>
    %120 = select %104#3[%119, %112#1] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %121 = buffer %93, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i32>
    %122 = buffer %115, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i32>
    %123 = select %104#2[%121, %122] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %124 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_4"} : <>
    %125 = constant %124 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_4", value = true} : <>, <i1>
    %126 = xori %104#1, %125 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %127 = buffer %116, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i1>
    %128 = buffer %126, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i1>
    %129 = andi %128, %127 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %130 = buffer %104#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i1>
    %131 = buffer %129, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i1>
    %132 = ori %130, %131 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %133 = buffer %132, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i1>
    %134:5 = fork [5] %133 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %135 = subi %107#0, %112#0 {handshake.bb = 1 : ui32, handshake.name = "subi4"} : <i32>
    %136 = buffer %135, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i32>
    %137:3 = fork [3] %136 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i32>
    %138 = addi %19#3, %26 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %139 = buffer %138, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i32>
    %140:3 = fork [3] %139 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i32>
    %141 = addi %15#3, %28 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i32>
    %142 = cmpi slt, %137#2, %140#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i32>
    %143 = buffer %118, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i32>
    %144 = select %134#4[%143, %137#1] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %145 = buffer %120, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i32>
    %146 = select %134#3[%145, %140#1] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %147 = buffer %123, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i32>
    %148 = buffer %141, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i32>
    %149 = select %134#2[%147, %148] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %150 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_3"} : <>
    %151 = constant %150 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_3", value = true} : <>, <i1>
    %152 = xori %134#1, %151 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %153 = buffer %142, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i1>
    %154 = buffer %152, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i1>
    %155 = andi %154, %153 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %156 = buffer %134#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i1>
    %157 = buffer %155, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i1>
    %158 = ori %156, %157 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %159 = buffer %158, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i1>
    %160:5 = fork [5] %159 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %161 = subi %137#0, %140#0 {handshake.bb = 1 : ui32, handshake.name = "subi5"} : <i32>
    %162 = buffer %161, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i32>
    %163:3 = fork [3] %162 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i32>
    %164 = addi %19#2, %30 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %165 = buffer %164, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i32>
    %166:3 = fork [3] %165 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i32>
    %167 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %168 = constant %167 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = 6 : i32} : <>, <i32>
    %169 = addi %15#2, %168 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %170 = cmpi slt, %163#2, %166#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %171 = buffer %144, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i32>
    %172 = select %160#4[%171, %163#1] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %173 = buffer %146, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i32>
    %174 = select %160#3[%173, %166#1] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %175 = buffer %149, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i32>
    %176 = buffer %169, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i32>
    %177 = select %160#2[%175, %176] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %178 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_2"} : <>
    %179 = constant %178 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_2", value = true} : <>, <i1>
    %180 = xori %160#1, %179 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %181 = buffer %170, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i1>
    %182 = buffer %180, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <i1>
    %183 = andi %182, %181 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %184 = buffer %160#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i1>
    %185 = buffer %183, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <i1>
    %186 = ori %184, %185 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %187 = buffer %186, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i1>
    %188:5 = fork [5] %187 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i1>
    %189 = subi %163#0, %166#0 {handshake.bb = 1 : ui32, handshake.name = "subi6"} : <i32>
    %190 = buffer %189, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer68"} : <i32>
    %191:3 = fork [3] %190 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i32>
    %192 = addi %19#1, %32 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %193 = buffer %192, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer69"} : <i32>
    %194:3 = fork [3] %193 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i32>
    %195 = addi %15#1, %34 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i32>
    %196 = cmpi slt, %191#2, %194#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i32>
    %197 = buffer %172, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i32>
    %198 = select %188#4[%197, %191#1] {handshake.bb = 1 : ui32, handshake.name = "select20"} : <i1>, <i32>
    %199 = buffer %174, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i32>
    %200 = select %188#3[%199, %194#1] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %201 = buffer %177, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i32>
    %202 = buffer %195, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer70"} : <i32>
    %203 = select %188#2[%201, %202] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %204 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %205 = constant %204 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = true} : <>, <i1>
    %206 = xori %188#1, %205 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %207 = buffer %196, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer71"} : <i1>
    %208 = buffer %206, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer75"} : <i1>
    %209 = andi %208, %207 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %210 = buffer %188#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i1>
    %211 = buffer %209, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer76"} : <i1>
    %212 = ori %210, %211 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %213 = buffer %212, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer77"} : <i1>
    %214:5 = fork [5] %213 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i1>
    %215 = subi %191#0, %194#0 {handshake.bb = 1 : ui32, handshake.name = "subi7"} : <i32>
    %216 = buffer %215, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer79"} : <i32>
    %217:2 = fork [2] %216 {handshake.bb = 1 : ui32, handshake.name = "fork32"} : <i32>
    %218 = addi %19#0, %36 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %219 = buffer %218, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer80"} : <i32>
    %220:2 = fork [2] %219 {handshake.bb = 1 : ui32, handshake.name = "fork33"} : <i32>
    %221 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %222 = constant %221 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = 8 : i32} : <>, <i32>
    %223 = addi %15#0, %222 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %224 = cmpi slt, %217#1, %220#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %225 = buffer %198, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer72"} : <i32>
    %226 = select %214#4[%225, %217#0] {handshake.bb = 1 : ui32, handshake.name = "select24"} : <i1>, <i32>
    %227 = buffer %200, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer73"} : <i32>
    %228 = select %214#3[%227, %220#0] {handshake.bb = 1 : ui32, handshake.name = "select25"} : <i1>, <i32>
    %229 = buffer %203, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer74"} : <i32>
    %230 = buffer %223, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer81"} : <i32>
    %231 = select %214#2[%229, %230] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %232 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %233 = constant %232 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %234 = xori %214#1, %233 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %235 = buffer %224, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer82"} : <i1>
    %236 = buffer %234, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer86"} : <i1>
    %237 = andi %236, %235 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %238 = buffer %214#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer78"} : <i1>
    %239 = buffer %237, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer87"} : <i1>
    %240 = ori %238, %239 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %241 = buffer %240, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer88"} : <i1>
    %242:4 = fork [4] %241 {handshake.bb = 1 : ui32, handshake.name = "fork34"} : <i1>
    %243 = buffer %231, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer85"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %242#3, %243 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %244 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <>
    %trueResult_8, %falseResult_9 = cond_br %242#2, %244 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %245 = buffer %226, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer83"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %242#1, %245 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink2"} : <i32>
    %246 = buffer %228, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer84"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %242#0, %246 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %247 = mux %index_15 [%8, %trueResult_6] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%trueResult_0, %trueResult_8]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_14 {handshake.name = "sink4"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %247, %0#2 : <i32>, <>
  }
}

