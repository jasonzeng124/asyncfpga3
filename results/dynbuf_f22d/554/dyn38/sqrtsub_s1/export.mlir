module {
  handshake.func @sqrtsub(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:5 = fork [5] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = constant %0#4 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 1 : i32} : <>, <i32>
    %3 = cmpi slt, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 0 : ui32, handshake.name = "buffer127"} : <i1>
    %5:4 = fork [4] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %5#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    %7 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %8 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer129"} : <i1>
    %9 = extui %8 {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %10 = buffer %5#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer128"} : <i1>
    %trueResult_0, %falseResult_1 = cond_br %10, %0#3 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %5#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    sink %trueResult_2 {handshake.name = "sink0"} : <i32>
    %11 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %5#1, %11 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i1>
    sink %trueResult_4 {handshake.name = "sink1"} : <i1>
    %12 = extui %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %13 = buffer %27#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %14 = buffer %falseResult_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer125"} : <i32>
    %15 = mux %13 [%falseResult_3, %14] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %16 = buffer %27#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %17 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer124"} : <i32>
    %18 = mux %16 [%7, %17] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %21:8 = fork [8] %20 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %22 = buffer %27#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %23 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer126"} : <i32>
    %24 = mux %22 [%12, %23] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %25 = buffer %24, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %26:9 = fork [9] %25 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_9]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %27:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %29 = constant %28 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 1 : i32} : <>, <i32>
    %30 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %31 = constant %30 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = 3 : i32} : <>, <i32>
    %32 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %33 = constant %32 {handshake.bb = 1 : ui32, handshake.name = "constant21", value = 10 : i32} : <>, <i32>
    %34 = source {handshake.bb = 1 : ui32, handshake.name = "source8"} : <>
    %35 = constant %34 {handshake.bb = 1 : ui32, handshake.name = "constant22", value = 5 : i32} : <>, <i32>
    %36 = source {handshake.bb = 1 : ui32, handshake.name = "source9"} : <>
    %37 = constant %36 {handshake.bb = 1 : ui32, handshake.name = "constant23", value = 12 : i32} : <>, <i32>
    %38 = source {handshake.bb = 1 : ui32, handshake.name = "source10"} : <>
    %39 = constant %38 {handshake.bb = 1 : ui32, handshake.name = "constant24", value = 14 : i32} : <>, <i32>
    %40 = source {handshake.bb = 1 : ui32, handshake.name = "source11"} : <>
    %41 = constant %40 {handshake.bb = 1 : ui32, handshake.name = "constant25", value = 7 : i32} : <>, <i32>
    %42 = source {handshake.bb = 1 : ui32, handshake.name = "source12"} : <>
    %43 = constant %42 {handshake.bb = 1 : ui32, handshake.name = "constant26", value = 16 : i32} : <>, <i32>
    %44 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %45 = subi %44, %26#8 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i32>
    %46 = buffer %45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i32>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i32>
    %48:4 = fork [4] %47 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i32>
    %49 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %50 = constant %49 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 2 : i32} : <>, <i32>
    %51 = addi %26#7, %50 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i32>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i32>
    %54:4 = fork [4] %53 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %55 = addi %21#7, %29 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %56 = cmpi slt, %48#3, %54#3 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i1>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i1>
    %59:4 = fork [4] %58 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %60 = buffer %48#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i32>
    %61 = subi %60, %54#2 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i32>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i32>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i32>
    %64:3 = fork [3] %63 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i32>
    %65 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %66 = constant %65 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 4 : i32} : <>, <i32>
    %67 = addi %26#6, %66 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i32>
    %69 = buffer %68, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i32>
    %70:3 = fork [3] %69 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i32>
    %71 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %72 = constant %71 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 2 : i32} : <>, <i32>
    %73 = addi %21#6, %72 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %74 = cmpi slt, %64#2, %70#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %75 = buffer %64#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i32>
    %76 = buffer %75, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i32>
    %77 = select %59#3[%48#1, %76] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %78 = buffer %70#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i32>
    %79 = select %59#2[%54#1, %78] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %80 = buffer %59#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i1>
    %81 = select %80[%55, %73] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %82 = cmpi sge, %48#0, %54#0 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i32>
    %83 = buffer %82, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i1>
    %84 = buffer %83, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i1>
    %85 = andi %84, %74 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %86 = buffer %85, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i1>
    %87 = buffer %86, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i1>
    %88 = ori %59#0, %87 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %89:5 = fork [5] %88 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i1>
    %90 = subi %64#0, %70#0 {handshake.bb = 1 : ui32, handshake.name = "subi2"} : <i32>
    %91 = buffer %90, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i32>
    %92 = buffer %91, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i32>
    %93:3 = fork [3] %92 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i32>
    %94 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_1"} : <>
    %95 = constant %94 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_1", value = 6 : i32} : <>, <i32>
    %96 = addi %26#5, %95 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %97 = buffer %96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i32>
    %98 = buffer %97, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i32>
    %99:3 = fork [3] %98 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i32>
    %100 = addi %21#5, %31 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %101 = cmpi slt, %93#2, %99#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %102 = select %89#4[%77, %93#1] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %103 = select %89#3[%79, %99#1] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %104 = buffer %81, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i32>
    %105 = buffer %104, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i32>
    %106 = buffer %89#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i1>
    %107 = buffer %106, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i1>
    %108 = buffer %100, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i32>
    %109 = buffer %108, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i32>
    %110 = select %107[%105, %109] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %111 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_5"} : <>
    %112 = constant %111 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_5", value = true} : <>, <i1>
    %113 = xori %89#1, %112 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %114 = buffer %101, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i1>
    %115 = buffer %113, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i1>
    %116 = buffer %115, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i1>
    %117 = andi %116, %114 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %118 = buffer %89#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i1>
    %119 = buffer %117, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i1>
    %120 = ori %118, %119 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %121:5 = fork [5] %120 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %122 = subi %93#0, %99#0 {handshake.bb = 1 : ui32, handshake.name = "subi3"} : <i32>
    %123 = buffer %122, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i32>
    %124:3 = fork [3] %123 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %125 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_1"} : <>
    %126 = constant %125 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_1", value = 8 : i32} : <>, <i32>
    %127 = addi %26#4, %126 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %128 = buffer %127, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i32>
    %129:3 = fork [3] %128 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i32>
    %130 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %131 = constant %130 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 4 : i32} : <>, <i32>
    %132 = addi %21#4, %131 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %133 = cmpi slt, %124#2, %129#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %134 = buffer %102, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i32>
    %135 = buffer %134, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i32>
    %136 = buffer %121#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i1>
    %137 = select %136[%135, %124#1] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %138 = buffer %103, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i32>
    %139 = buffer %138, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i32>
    %140 = buffer %121#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i1>
    %141 = select %140[%139, %129#1] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %142 = buffer %121#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i1>
    %143 = select %142[%110, %132] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %144 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_4"} : <>
    %145 = constant %144 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_4", value = true} : <>, <i1>
    %146 = buffer %121#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i1>
    %147 = buffer %146, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i1>
    %148 = xori %147, %145 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %149 = buffer %133, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i1>
    %150 = buffer %149, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i1>
    %151 = buffer %148, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <i1>
    %152 = buffer %151, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i1>
    %153 = andi %152, %150 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %154 = buffer %121#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i1>
    %155 = buffer %154, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i1>
    %156 = ori %155, %153 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %157 = buffer %156, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i1>
    %158 = buffer %157, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer68"} : <i1>
    %159:5 = fork [5] %158 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %160 = subi %124#0, %129#0 {handshake.bb = 1 : ui32, handshake.name = "subi4"} : <i32>
    %161 = buffer %160, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer71"} : <i32>
    %162 = buffer %161, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer72"} : <i32>
    %163:3 = fork [3] %162 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i32>
    %164 = addi %26#3, %33 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %165 = buffer %164, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer73"} : <i32>
    %166 = buffer %165, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer74"} : <i32>
    %167:3 = fork [3] %166 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i32>
    %168 = addi %21#3, %35 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i32>
    %169 = cmpi slt, %163#2, %167#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i32>
    %170 = buffer %137, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i32>
    %171 = buffer %170, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i32>
    %172 = select %159#4[%171, %163#1] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %173 = buffer %141, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i32>
    %174 = buffer %173, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i32>
    %175 = select %159#3[%174, %167#1] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %176 = buffer %143, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i32>
    %177 = buffer %176, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <i32>
    %178 = buffer %159#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer70"} : <i1>
    %179 = select %178[%177, %168] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %180 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_3"} : <>
    %181 = constant %180 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_3", value = true} : <>, <i1>
    %182 = xori %159#1, %181 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %183 = buffer %169, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer75"} : <i1>
    %184 = buffer %182, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer78"} : <i1>
    %185 = andi %184, %183 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %186 = buffer %159#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer69"} : <i1>
    %187 = buffer %185, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer79"} : <i1>
    %188 = ori %186, %187 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %189 = buffer %188, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer80"} : <i1>
    %190:5 = fork [5] %189 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %191 = subi %163#0, %167#0 {handshake.bb = 1 : ui32, handshake.name = "subi5"} : <i32>
    %192 = buffer %191, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer82"} : <i32>
    %193:3 = fork [3] %192 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i32>
    %194 = addi %26#2, %37 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %195 = buffer %194, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer83"} : <i32>
    %196:3 = fork [3] %195 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i32>
    %197 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %198 = constant %197 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = 6 : i32} : <>, <i32>
    %199 = addi %21#2, %198 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %200 = cmpi slt, %193#2, %196#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %201 = select %190#4[%172, %193#1] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %202 = select %190#3[%175, %196#1] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %203 = buffer %179, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer76"} : <i32>
    %204 = buffer %203, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer77"} : <i32>
    %205 = select %190#2[%204, %199] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %206 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_2"} : <>
    %207 = constant %206 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_2", value = true} : <>, <i1>
    %208 = xori %190#1, %207 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %209 = buffer %200, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer84"} : <i1>
    %210 = buffer %209, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer85"} : <i1>
    %211 = buffer %208, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer92"} : <i1>
    %212 = buffer %211, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer93"} : <i1>
    %213 = andi %212, %210 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %214 = buffer %190#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer81"} : <i1>
    %215 = ori %214, %213 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %216 = buffer %215, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer94"} : <i1>
    %217 = buffer %216, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer95"} : <i1>
    %218:5 = fork [5] %217 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i1>
    %219 = subi %193#0, %196#0 {handshake.bb = 1 : ui32, handshake.name = "subi6"} : <i32>
    %220 = buffer %219, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer97"} : <i32>
    %221 = buffer %220, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer98"} : <i32>
    %222:3 = fork [3] %221 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i32>
    %223 = addi %26#1, %39 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %224 = buffer %223, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer99"} : <i32>
    %225 = buffer %224, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer100"} : <i32>
    %226:3 = fork [3] %225 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i32>
    %227 = addi %21#1, %41 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i32>
    %228 = cmpi slt, %222#2, %226#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i32>
    %229 = buffer %201, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer86"} : <i32>
    %230 = buffer %229, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer87"} : <i32>
    %231 = select %218#4[%230, %222#1] {handshake.bb = 1 : ui32, handshake.name = "select20"} : <i1>, <i32>
    %232 = buffer %202, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer88"} : <i32>
    %233 = buffer %232, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer89"} : <i32>
    %234 = select %218#3[%233, %226#1] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %235 = buffer %205, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer90"} : <i32>
    %236 = buffer %235, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer91"} : <i32>
    %237 = buffer %227, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer101"} : <i32>
    %238 = buffer %237, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer102"} : <i32>
    %239 = select %218#2[%236, %238] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %240 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %241 = constant %240 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = true} : <>, <i1>
    %242 = xori %218#1, %241 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %243 = buffer %228, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer103"} : <i1>
    %244 = buffer %242, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer104"} : <i1>
    %245 = andi %244, %243 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %246 = buffer %218#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer96"} : <i1>
    %247 = buffer %245, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer105"} : <i1>
    %248 = buffer %247, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer106"} : <i1>
    %249 = ori %246, %248 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %250:5 = fork [5] %249 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i1>
    %251 = subi %222#0, %226#0 {handshake.bb = 1 : ui32, handshake.name = "subi7"} : <i32>
    %252 = buffer %251, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer109"} : <i32>
    %253:2 = fork [2] %252 {handshake.bb = 1 : ui32, handshake.name = "fork32"} : <i32>
    %254 = addi %26#0, %43 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %255 = buffer %254, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer110"} : <i32>
    %256 = buffer %255, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer111"} : <i32>
    %257:2 = fork [2] %256 {handshake.bb = 1 : ui32, handshake.name = "fork33"} : <i32>
    %258 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %259 = constant %258 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = 8 : i32} : <>, <i32>
    %260 = buffer %21#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %261 = addi %260, %259 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %262 = cmpi slt, %253#1, %257#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %263 = select %250#4[%231, %253#0] {handshake.bb = 1 : ui32, handshake.name = "select24"} : <i1>, <i32>
    %264 = select %250#3[%234, %257#0] {handshake.bb = 1 : ui32, handshake.name = "select25"} : <i1>, <i32>
    %265 = select %250#2[%239, %261] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %266 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %267 = constant %266 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %268 = xori %250#1, %267 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %269 = buffer %262, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer112"} : <i1>
    %270 = buffer %269, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer113"} : <i1>
    %271 = buffer %268, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer120"} : <i1>
    %272 = buffer %271, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer121"} : <i1>
    %273 = andi %272, %270 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %274 = buffer %250#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer107"} : <i1>
    %275 = buffer %274, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer108"} : <i1>
    %276 = ori %275, %273 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %277 = buffer %276, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer122"} : <i1>
    %278 = buffer %277, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer123"} : <i1>
    %279:4 = fork [4] %278 {handshake.bb = 1 : ui32, handshake.name = "fork34"} : <i1>
    %280 = buffer %265, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer118"} : <i32>
    %281 = buffer %280, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer119"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %279#3, %281 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %282 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %283 = buffer %282, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %trueResult_8, %falseResult_9 = cond_br %279#2, %283 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %284 = buffer %263, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer114"} : <i32>
    %285 = buffer %284, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer115"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %279#1, %285 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink2"} : <i32>
    %286 = buffer %264, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer116"} : <i32>
    %287 = buffer %286, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer117"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %279#0, %287 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %288 = buffer %index_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer130"} : <i1>
    %289 = mux %288 [%9, %trueResult_6] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%trueResult_0, %trueResult_8]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_14 {handshake.name = "sink4"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %289, %0#2 : <i32>, <>
  }
}

