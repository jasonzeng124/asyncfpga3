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
    %7 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer104"} : <i1>
    %8 = extui %7 {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %4#3, %0#3 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %4#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    sink %trueResult_2 {handshake.name = "sink0"} : <i32>
    %9 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %4#1, %9 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i1>
    sink %trueResult_4 {handshake.name = "sink1"} : <i1>
    %10 = extui %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %11 = buffer %falseResult_11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer102"} : <i32>
    %12 = mux %24#0 [%falseResult_3, %11] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %13 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer100"} : <i32>
    %14 = mux %24#1 [%6, %13] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %17:8 = fork [8] %16 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %18 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer103"} : <i32>
    %19 = mux %24#2 [%10, %18] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %20 = buffer %19, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %22:9 = fork [9] %21 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %23 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer101"} : <>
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
    %41 = buffer %12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %42 = buffer %41, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %43 = buffer %22#8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i32>
    %45 = subi %42, %44 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i32>
    %46:4 = fork [4] %45 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i32>
    %47 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %48 = constant %47 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 2 : i32} : <>, <i32>
    %49 = addi %22#7, %48 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i32>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i32>
    %52:4 = fork [4] %51 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %53 = addi %17#7, %26 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %54 = cmpi slt, %46#3, %52#3 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i1>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i1>
    %57:4 = fork [4] %56 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %58 = subi %46#2, %52#2 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i32>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i32>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i32>
    %61:3 = fork [3] %60 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i32>
    %62 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %63 = constant %62 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 4 : i32} : <>, <i32>
    %64 = addi %22#6, %63 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %65 = buffer %64, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i32>
    %66 = buffer %65, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i32>
    %67:3 = fork [3] %66 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i32>
    %68 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %69 = constant %68 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 2 : i32} : <>, <i32>
    %70 = addi %17#6, %69 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %71 = cmpi slt, %61#2, %67#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %72 = buffer %46#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i32>
    %73 = buffer %72, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i32>
    %74 = select %57#3[%73, %61#1] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %75 = select %57#2[%52#1, %67#1] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %76 = select %57#1[%53, %70] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %77 = cmpi sge, %46#0, %52#0 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i32>
    %78 = buffer %77, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i1>
    %79 = buffer %78, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i1>
    %80 = andi %79, %71 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %81 = ori %57#0, %80 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %82 = buffer %81, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i1>
    %83 = buffer %82, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i1>
    %84:5 = fork [5] %83 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i1>
    %85 = subi %61#0, %67#0 {handshake.bb = 1 : ui32, handshake.name = "subi2"} : <i32>
    %86:3 = fork [3] %85 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i32>
    %87 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_1"} : <>
    %88 = constant %87 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_1", value = 6 : i32} : <>, <i32>
    %89 = addi %22#5, %88 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %90 = buffer %89, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i32>
    %91 = buffer %90, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i32>
    %92:3 = fork [3] %91 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i32>
    %93 = addi %17#5, %28 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %94 = buffer %86#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i32>
    %95 = buffer %94, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i32>
    %96 = cmpi slt, %95, %92#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %97 = buffer %86#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i32>
    %98 = select %84#4[%74, %97] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %99 = select %84#3[%75, %92#1] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %100 = buffer %76, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i32>
    %101 = buffer %100, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i32>
    %102 = buffer %93, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i32>
    %103 = buffer %102, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i32>
    %104 = select %84#2[%101, %103] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %105 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_5"} : <>
    %106 = constant %105 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_5", value = true} : <>, <i1>
    %107 = xori %84#1, %106 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %108 = andi %107, %96 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %109 = ori %84#0, %108 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %110 = buffer %109, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i1>
    %111 = buffer %110, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i1>
    %112:5 = fork [5] %111 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %113 = buffer %86#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i32>
    %114 = subi %113, %92#0 {handshake.bb = 1 : ui32, handshake.name = "subi3"} : <i32>
    %115 = buffer %114, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i32>
    %116 = buffer %115, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i32>
    %117:3 = fork [3] %116 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %118 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_1"} : <>
    %119 = constant %118 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_1", value = 8 : i32} : <>, <i32>
    %120 = buffer %22#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %121 = addi %120, %119 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %122 = buffer %121, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i32>
    %123 = buffer %122, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i32>
    %124:3 = fork [3] %123 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i32>
    %125 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %126 = constant %125 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 4 : i32} : <>, <i32>
    %127 = addi %17#4, %126 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %128 = cmpi slt, %117#2, %124#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %129 = select %112#4[%98, %117#1] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %130 = select %112#3[%99, %124#1] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %131 = buffer %127, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i32>
    %132 = select %112#2[%104, %131] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %133 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_4"} : <>
    %134 = constant %133 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_4", value = true} : <>, <i1>
    %135 = xori %112#1, %134 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %136 = buffer %135, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i1>
    %137 = andi %136, %128 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %138 = buffer %112#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i1>
    %139 = ori %138, %137 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %140 = buffer %139, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i1>
    %141 = buffer %140, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i1>
    %142:5 = fork [5] %141 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %143 = subi %117#0, %124#0 {handshake.bb = 1 : ui32, handshake.name = "subi4"} : <i32>
    %144 = buffer %143, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i32>
    %145 = buffer %144, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i32>
    %146:3 = fork [3] %145 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i32>
    %147 = addi %22#3, %30 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %148 = buffer %147, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i32>
    %149 = buffer %148, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i32>
    %150:3 = fork [3] %149 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i32>
    %151 = buffer %17#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %152 = addi %151, %32 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i32>
    %153 = cmpi slt, %146#2, %150#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i32>
    %154 = buffer %129, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i32>
    %155 = buffer %154, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i32>
    %156 = select %142#4[%155, %146#1] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %157 = buffer %130, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i32>
    %158 = buffer %157, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i32>
    %159 = select %142#3[%158, %150#1] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %160 = select %142#2[%132, %152] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %161 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_3"} : <>
    %162 = constant %161 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_3", value = true} : <>, <i1>
    %163 = buffer %142#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i1>
    %164 = xori %163, %162 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %165 = buffer %164, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i1>
    %166 = andi %165, %153 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %167 = buffer %142#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i1>
    %168 = buffer %166, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i1>
    %169 = ori %167, %168 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %170 = buffer %169, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i1>
    %171:5 = fork [5] %170 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %172 = subi %146#0, %150#0 {handshake.bb = 1 : ui32, handshake.name = "subi5"} : <i32>
    %173 = buffer %172, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <i32>
    %174:3 = fork [3] %173 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i32>
    %175 = addi %22#2, %34 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %176 = buffer %175, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <i32>
    %177:3 = fork [3] %176 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i32>
    %178 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %179 = constant %178 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = 6 : i32} : <>, <i32>
    %180 = addi %17#2, %179 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %181 = cmpi slt, %174#2, %177#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %182 = buffer %156, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i32>
    %183 = select %171#4[%182, %174#1] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %184 = select %171#3[%159, %177#1] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %185 = buffer %160, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i32>
    %186 = buffer %185, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i32>
    %187 = buffer %180, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i32>
    %188 = select %171#2[%186, %187] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %189 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_2"} : <>
    %190 = constant %189 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_2", value = true} : <>, <i1>
    %191 = xori %171#1, %190 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %192 = buffer %181, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i1>
    %193 = buffer %191, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer68"} : <i1>
    %194 = buffer %193, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer69"} : <i1>
    %195 = andi %194, %192 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %196 = buffer %171#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i1>
    %197 = ori %196, %195 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %198 = buffer %197, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer70"} : <i1>
    %199 = buffer %198, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer71"} : <i1>
    %200:5 = fork [5] %199 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i1>
    %201 = subi %174#0, %177#0 {handshake.bb = 1 : ui32, handshake.name = "subi6"} : <i32>
    %202:3 = fork [3] %201 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i32>
    %203 = addi %22#1, %36 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %204 = buffer %203, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer73"} : <i32>
    %205 = buffer %204, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer74"} : <i32>
    %206:3 = fork [3] %205 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i32>
    %207 = buffer %17#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %208 = addi %207, %38 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i32>
    %209 = buffer %206#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer77"} : <i32>
    %210 = cmpi slt, %202#2, %209 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i32>
    %211 = buffer %202#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer72"} : <i32>
    %212 = select %200#4[%183, %211] {handshake.bb = 1 : ui32, handshake.name = "select20"} : <i1>, <i32>
    %213 = buffer %206#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer76"} : <i32>
    %214 = select %200#3[%184, %213] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %215 = select %200#2[%188, %208] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %216 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %217 = constant %216 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = true} : <>, <i1>
    %218 = xori %200#1, %217 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %219 = buffer %210, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer78"} : <i1>
    %220 = buffer %219, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer79"} : <i1>
    %221 = andi %218, %220 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %222 = ori %200#0, %221 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %223 = buffer %222, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer86"} : <i1>
    %224 = buffer %223, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer87"} : <i1>
    %225:5 = fork [5] %224 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i1>
    %226 = buffer %206#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer75"} : <i32>
    %227 = subi %202#0, %226 {handshake.bb = 1 : ui32, handshake.name = "subi7"} : <i32>
    %228 = buffer %227, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer91"} : <i32>
    %229 = buffer %228, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer92"} : <i32>
    %230:2 = fork [2] %229 {handshake.bb = 1 : ui32, handshake.name = "fork32"} : <i32>
    %231 = addi %22#0, %40 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %232 = buffer %231, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer93"} : <i32>
    %233 = buffer %232, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer94"} : <i32>
    %234:2 = fork [2] %233 {handshake.bb = 1 : ui32, handshake.name = "fork33"} : <i32>
    %235 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %236 = constant %235 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = 8 : i32} : <>, <i32>
    %237 = addi %17#0, %236 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %238 = cmpi slt, %230#1, %234#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %239 = buffer %212, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer80"} : <i32>
    %240 = buffer %239, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer81"} : <i32>
    %241 = select %225#4[%240, %230#0] {handshake.bb = 1 : ui32, handshake.name = "select24"} : <i1>, <i32>
    %242 = buffer %214, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer82"} : <i32>
    %243 = buffer %242, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer83"} : <i32>
    %244 = buffer %225#3, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer90"} : <i1>
    %245 = buffer %234#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer95"} : <i32>
    %246 = select %244[%243, %245] {handshake.bb = 1 : ui32, handshake.name = "select25"} : <i1>, <i32>
    %247 = buffer %215, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer84"} : <i32>
    %248 = buffer %247, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer85"} : <i32>
    %249 = buffer %225#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer89"} : <i1>
    %250 = buffer %237, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer96"} : <i32>
    %251 = select %249[%248, %250] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %252 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %253 = constant %252 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %254 = xori %225#1, %253 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %255 = andi %254, %238 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %256 = buffer %225#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer88"} : <i1>
    %257 = buffer %255, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer98"} : <i1>
    %258 = buffer %257, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer99"} : <i1>
    %259 = ori %256, %258 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %260:4 = fork [4] %259 {handshake.bb = 1 : ui32, handshake.name = "fork34"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %260#3, %251 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %261 = buffer %result, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <>
    %trueResult_8, %falseResult_9 = cond_br %260#2, %261 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %262 = buffer %241, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer97"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %260#1, %262 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink2"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %260#0, %246 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %263 = buffer %index_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer105"} : <i1>
    %264 = mux %263 [%8, %trueResult_6] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%trueResult_0, %trueResult_8]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_14 {handshake.name = "sink4"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %264, %0#2 : <i32>, <>
  }
}

