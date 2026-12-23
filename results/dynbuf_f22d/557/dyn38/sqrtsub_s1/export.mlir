module {
  handshake.func @sqrtsub(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:5 = fork [5] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = constant %0#4 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 1 : i32} : <>, <i32>
    %3 = cmpi slt, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer112"} : <i1>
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
    %11 = buffer %falseResult_11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer109"} : <i32>
    %12 = mux %23#0 [%falseResult_3, %11] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %13 = buffer %23#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %14 = mux %13 [%7, %falseResult_7] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %17:8 = fork [8] %16 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %18 = buffer %23#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %19 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer110"} : <i32>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer111"} : <i32>
    %21 = mux %18 [%10, %20] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %22:9 = fork [9] %21 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_9]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %23:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %25 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 1 : i32} : <>, <i32>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %27 = constant %26 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = 3 : i32} : <>, <i32>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %29 = constant %28 {handshake.bb = 1 : ui32, handshake.name = "constant21", value = 10 : i32} : <>, <i32>
    %30 = source {handshake.bb = 1 : ui32, handshake.name = "source8"} : <>
    %31 = constant %30 {handshake.bb = 1 : ui32, handshake.name = "constant22", value = 5 : i32} : <>, <i32>
    %32 = source {handshake.bb = 1 : ui32, handshake.name = "source9"} : <>
    %33 = constant %32 {handshake.bb = 1 : ui32, handshake.name = "constant23", value = 12 : i32} : <>, <i32>
    %34 = source {handshake.bb = 1 : ui32, handshake.name = "source10"} : <>
    %35 = constant %34 {handshake.bb = 1 : ui32, handshake.name = "constant24", value = 14 : i32} : <>, <i32>
    %36 = source {handshake.bb = 1 : ui32, handshake.name = "source11"} : <>
    %37 = constant %36 {handshake.bb = 1 : ui32, handshake.name = "constant25", value = 7 : i32} : <>, <i32>
    %38 = source {handshake.bb = 1 : ui32, handshake.name = "source12"} : <>
    %39 = constant %38 {handshake.bb = 1 : ui32, handshake.name = "constant26", value = 16 : i32} : <>, <i32>
    %40 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %41 = buffer %22#8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %42 = subi %40, %41 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i32>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i32>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i32>
    %45:4 = fork [4] %44 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i32>
    %46 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %47 = constant %46 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 2 : i32} : <>, <i32>
    %48 = addi %22#7, %47 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i32>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i32>
    %51:4 = fork [4] %50 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %52 = addi %17#7, %25 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %53 = buffer %45#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i32>
    %54 = cmpi slt, %53, %51#3 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %55:4 = fork [4] %54 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %56 = buffer %51#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i32>
    %57 = subi %45#2, %56 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i32>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i32>
    %59:3 = fork [3] %58 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i32>
    %60 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %61 = constant %60 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 4 : i32} : <>, <i32>
    %62 = buffer %22#6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %63 = addi %62, %61 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %64:3 = fork [3] %63 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i32>
    %65 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %66 = constant %65 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 2 : i32} : <>, <i32>
    %67 = addi %17#6, %66 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %68 = buffer %64#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i32>
    %69 = buffer %68, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i32>
    %70 = cmpi slt, %59#2, %69 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %71 = buffer %55#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i1>
    %72 = select %71[%45#1, %59#1] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %73 = buffer %64#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i32>
    %74 = select %55#2[%51#1, %73] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %75 = buffer %55#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i1>
    %76 = select %75[%52, %67] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %77 = buffer %45#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i32>
    %78 = buffer %51#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i32>
    %79 = cmpi sge, %77, %78 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i32>
    %80 = andi %79, %70 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %81 = buffer %55#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i1>
    %82 = buffer %80, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i1>
    %83 = ori %81, %82 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %84 = buffer %83, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i1>
    %85 = buffer %84, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i1>
    %86:5 = fork [5] %85 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i1>
    %87 = buffer %59#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i32>
    %88 = buffer %64#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i32>
    %89 = subi %87, %88 {handshake.bb = 1 : ui32, handshake.name = "subi2"} : <i32>
    %90:3 = fork [3] %89 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i32>
    %91 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_1"} : <>
    %92 = constant %91 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_1", value = 6 : i32} : <>, <i32>
    %93 = buffer %22#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %94 = addi %93, %92 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %95:3 = fork [3] %94 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i32>
    %96 = addi %17#5, %27 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %97 = cmpi slt, %90#2, %95#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %98 = select %86#4[%72, %90#1] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %99 = select %86#3[%74, %95#1] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %100 = buffer %76, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i32>
    %101 = buffer %86#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i1>
    %102 = select %101[%100, %96] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %103 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_5"} : <>
    %104 = constant %103 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_5", value = true} : <>, <i1>
    %105 = buffer %86#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i1>
    %106 = xori %105, %104 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %107 = buffer %97, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i1>
    %108 = buffer %107, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i1>
    %109 = andi %106, %108 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %110 = buffer %86#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i1>
    %111 = buffer %109, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i1>
    %112 = ori %110, %111 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %113 = buffer %112, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i1>
    %114 = buffer %113, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i1>
    %115:5 = fork [5] %114 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %116 = subi %90#0, %95#0 {handshake.bb = 1 : ui32, handshake.name = "subi3"} : <i32>
    %117 = buffer %116, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i32>
    %118 = buffer %117, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i32>
    %119:3 = fork [3] %118 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %120 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_1"} : <>
    %121 = constant %120 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_1", value = 8 : i32} : <>, <i32>
    %122 = addi %22#4, %121 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %123 = buffer %122, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i32>
    %124 = buffer %123, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i32>
    %125:3 = fork [3] %124 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i32>
    %126 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %127 = constant %126 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 4 : i32} : <>, <i32>
    %128 = addi %17#4, %127 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %129 = cmpi slt, %119#2, %125#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %130 = select %115#4[%98, %119#1] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %131 = select %115#3[%99, %125#1] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %132 = buffer %115#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i1>
    %133 = select %132[%102, %128] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %134 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_4"} : <>
    %135 = constant %134 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_4", value = true} : <>, <i1>
    %136 = xori %115#1, %135 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %137 = andi %136, %129 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %138 = buffer %137, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i1>
    %139 = ori %115#0, %138 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %140:5 = fork [5] %139 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %141 = subi %119#0, %125#0 {handshake.bb = 1 : ui32, handshake.name = "subi4"} : <i32>
    %142:3 = fork [3] %141 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i32>
    %143 = addi %22#3, %29 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %144 = buffer %143, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i32>
    %145 = buffer %144, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i32>
    %146:3 = fork [3] %145 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i32>
    %147 = addi %17#3, %31 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i32>
    %148 = cmpi slt, %142#2, %146#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i32>
    %149 = buffer %130, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i32>
    %150 = buffer %149, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i32>
    %151 = select %140#4[%150, %142#1] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %152 = buffer %131, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i32>
    %153 = buffer %152, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i32>
    %154 = select %140#3[%153, %146#1] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %155 = buffer %133, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i32>
    %156 = buffer %155, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i32>
    %157 = buffer %140#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i1>
    %158 = select %157[%156, %147] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %159 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_3"} : <>
    %160 = constant %159 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_3", value = true} : <>, <i1>
    %161 = xori %140#1, %160 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %162 = buffer %148, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i1>
    %163 = buffer %161, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i1>
    %164 = buffer %163, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <i1>
    %165 = andi %164, %162 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %166 = buffer %140#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i1>
    %167 = ori %166, %165 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %168 = buffer %167, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <i1>
    %169:5 = fork [5] %168 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %170 = subi %142#0, %146#0 {handshake.bb = 1 : ui32, handshake.name = "subi5"} : <i32>
    %171 = buffer %170, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer68"} : <i32>
    %172 = buffer %171, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer69"} : <i32>
    %173:3 = fork [3] %172 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i32>
    %174 = addi %22#2, %33 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %175 = buffer %174, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer72"} : <i32>
    %176 = buffer %175, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer73"} : <i32>
    %177:3 = fork [3] %176 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i32>
    %178 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %179 = constant %178 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = 6 : i32} : <>, <i32>
    %180 = addi %17#2, %179 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %181 = buffer %173#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer71"} : <i32>
    %182 = buffer %177#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer75"} : <i32>
    %183 = cmpi slt, %181, %182 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %184 = buffer %151, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i32>
    %185 = buffer %184, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i32>
    %186 = select %169#4[%185, %173#1] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %187 = buffer %154, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i32>
    %188 = buffer %187, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i32>
    %189 = select %169#3[%188, %177#1] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %190 = buffer %169#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i1>
    %191 = select %190[%158, %180] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %192 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_2"} : <>
    %193 = constant %192 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_2", value = true} : <>, <i1>
    %194 = xori %169#1, %193 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %195 = buffer %194, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer77"} : <i1>
    %196 = andi %195, %183 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %197 = buffer %169#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i1>
    %198 = buffer %196, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer78"} : <i1>
    %199 = ori %197, %198 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %200:5 = fork [5] %199 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i1>
    %201 = buffer %173#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer70"} : <i32>
    %202 = buffer %177#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer74"} : <i32>
    %203 = subi %201, %202 {handshake.bb = 1 : ui32, handshake.name = "subi6"} : <i32>
    %204:3 = fork [3] %203 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i32>
    %205 = buffer %22#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %206 = addi %205, %35 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %207:3 = fork [3] %206 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i32>
    %208 = addi %17#1, %37 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i32>
    %209 = buffer %207#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer85"} : <i32>
    %210 = cmpi slt, %204#2, %209 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i32>
    %211 = buffer %200#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer81"} : <i1>
    %212 = buffer %204#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer82"} : <i32>
    %213 = select %211[%186, %212] {handshake.bb = 1 : ui32, handshake.name = "select20"} : <i1>, <i32>
    %214 = buffer %207#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer84"} : <i32>
    %215 = select %200#3[%189, %214] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %216 = buffer %191, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer76"} : <i32>
    %217 = buffer %200#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer80"} : <i1>
    %218 = select %217[%216, %208] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %219 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %220 = constant %219 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = true} : <>, <i1>
    %221 = xori %200#1, %220 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %222 = buffer %221, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer90"} : <i1>
    %223 = buffer %222, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer91"} : <i1>
    %224 = andi %223, %210 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %225 = buffer %200#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer79"} : <i1>
    %226 = buffer %224, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer92"} : <i1>
    %227 = buffer %226, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer93"} : <i1>
    %228 = ori %225, %227 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %229 = buffer %228, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer94"} : <i1>
    %230 = buffer %229, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer95"} : <i1>
    %231:5 = fork [5] %230 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i1>
    %232 = buffer %207#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer83"} : <i32>
    %233 = subi %204#0, %232 {handshake.bb = 1 : ui32, handshake.name = "subi7"} : <i32>
    %234 = buffer %233, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer100"} : <i32>
    %235 = buffer %234, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer101"} : <i32>
    %236:2 = fork [2] %235 {handshake.bb = 1 : ui32, handshake.name = "fork32"} : <i32>
    %237 = buffer %22#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %238 = buffer %237, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %239 = addi %238, %39 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %240:2 = fork [2] %239 {handshake.bb = 1 : ui32, handshake.name = "fork33"} : <i32>
    %241 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %242 = constant %241 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = 8 : i32} : <>, <i32>
    %243 = addi %17#0, %242 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %244 = cmpi slt, %236#1, %240#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %245 = buffer %213, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer86"} : <i32>
    %246 = buffer %231#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer99"} : <i1>
    %247 = select %246[%245, %236#0] {handshake.bb = 1 : ui32, handshake.name = "select24"} : <i1>, <i32>
    %248 = buffer %215, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer87"} : <i32>
    %249 = buffer %231#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer98"} : <i1>
    %250 = buffer %240#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer102"} : <i32>
    %251 = select %249[%248, %250] {handshake.bb = 1 : ui32, handshake.name = "select25"} : <i1>, <i32>
    %252 = buffer %218, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer88"} : <i32>
    %253 = buffer %252, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer89"} : <i32>
    %254 = buffer %231#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer97"} : <i1>
    %255 = select %254[%253, %243] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %256 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %257 = constant %256 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %258 = xori %231#1, %257 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %259 = buffer %258, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer104"} : <i1>
    %260 = andi %259, %244 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %261 = buffer %231#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer96"} : <i1>
    %262 = buffer %260, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer105"} : <i1>
    %263 = buffer %262, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer106"} : <i1>
    %264 = ori %261, %263 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %265:4 = fork [4] %264 {handshake.bb = 1 : ui32, handshake.name = "fork34"} : <i1>
    %266 = buffer %265#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer108"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %266, %255 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %267 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <>
    %268 = buffer %267, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <>
    %269 = buffer %265#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer107"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %269, %268 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %270 = buffer %247, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer103"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %265#1, %270 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink2"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %265#0, %251 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %271 = buffer %index_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer113"} : <i1>
    %272 = mux %271 [%8, %trueResult_6] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%trueResult_0, %trueResult_8]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_14 {handshake.name = "sink4"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %272, %0#2 : <i32>, <>
  }
}

