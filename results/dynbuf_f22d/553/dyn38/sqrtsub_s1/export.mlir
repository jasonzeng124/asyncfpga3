module {
  handshake.func @sqrtsub(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:5 = fork [5] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = constant %0#4 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 1 : i32} : <>, <i32>
    %3 = cmpi slt, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer144"} : <i1>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 0 : ui32, handshake.name = "buffer145"} : <i1>
    %6:4 = fork [4] %5 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %7 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %6#0, %7 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    %8 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %9 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer146"} : <i1>
    %10 = extui %9 {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %6#3, %0#3 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %6#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    sink %trueResult_2 {handshake.name = "sink0"} : <i32>
    %11 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %6#1, %11 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i1>
    sink %trueResult_4 {handshake.name = "sink1"} : <i1>
    %12 = extui %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %13 = buffer %falseResult_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer140"} : <i32>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer141"} : <i32>
    %15 = mux %30#0 [%falseResult_3, %14] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %16 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer136"} : <i32>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer137"} : <i32>
    %18 = mux %30#1 [%8, %17] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %21:8 = fork [8] %20 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %22 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer142"} : <i32>
    %23 = buffer %22, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer143"} : <i32>
    %24 = mux %30#2 [%12, %23] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %25 = buffer %24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %26 = buffer %25, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %27:9 = fork [9] %26 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %28 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer138"} : <>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer139"} : <>
    %result, %index = control_merge [%falseResult_1, %29]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %30:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %31 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %32 = constant %31 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 1 : i32} : <>, <i32>
    %33 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %34 = constant %33 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = 3 : i32} : <>, <i32>
    %35 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %36 = constant %35 {handshake.bb = 1 : ui32, handshake.name = "constant21", value = 10 : i32} : <>, <i32>
    %37 = source {handshake.bb = 1 : ui32, handshake.name = "source8"} : <>
    %38 = constant %37 {handshake.bb = 1 : ui32, handshake.name = "constant22", value = 5 : i32} : <>, <i32>
    %39 = source {handshake.bb = 1 : ui32, handshake.name = "source9"} : <>
    %40 = constant %39 {handshake.bb = 1 : ui32, handshake.name = "constant23", value = 12 : i32} : <>, <i32>
    %41 = source {handshake.bb = 1 : ui32, handshake.name = "source10"} : <>
    %42 = constant %41 {handshake.bb = 1 : ui32, handshake.name = "constant24", value = 14 : i32} : <>, <i32>
    %43 = source {handshake.bb = 1 : ui32, handshake.name = "source11"} : <>
    %44 = constant %43 {handshake.bb = 1 : ui32, handshake.name = "constant25", value = 7 : i32} : <>, <i32>
    %45 = source {handshake.bb = 1 : ui32, handshake.name = "source12"} : <>
    %46 = constant %45 {handshake.bb = 1 : ui32, handshake.name = "constant26", value = 16 : i32} : <>, <i32>
    %47 = buffer %15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %48 = subi %47, %27#8 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i32>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %51:4 = fork [4] %50 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i32>
    %52 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %53 = constant %52 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 2 : i32} : <>, <i32>
    %54 = addi %27#7, %53 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %57:4 = fork [4] %56 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %58 = addi %21#7, %32 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %59 = cmpi slt, %51#3, %57#3 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i1>
    %62:4 = fork [4] %61 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %63 = subi %51#2, %57#2 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i32>
    %64 = buffer %63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i32>
    %65 = buffer %64, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i32>
    %66:3 = fork [3] %65 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i32>
    %67 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %68 = constant %67 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 4 : i32} : <>, <i32>
    %69 = addi %27#6, %68 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %70 = buffer %69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i32>
    %71 = buffer %70, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i32>
    %72:3 = fork [3] %71 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i32>
    %73 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %74 = constant %73 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 2 : i32} : <>, <i32>
    %75 = addi %21#6, %74 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %76 = cmpi slt, %66#2, %72#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %77 = select %62#3[%51#1, %66#1] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %78 = select %62#2[%57#1, %72#1] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %79 = buffer %58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i32>
    %80 = buffer %79, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i32>
    %81 = buffer %75, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i32>
    %82 = buffer %81, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i32>
    %83 = select %62#1[%80, %82] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %84 = cmpi sge, %51#0, %57#0 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i32>
    %85 = buffer %76, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i1>
    %86 = buffer %84, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i1>
    %87 = andi %86, %85 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %88 = buffer %62#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i1>
    %89 = buffer %87, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i1>
    %90 = buffer %89, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i1>
    %91 = ori %88, %90 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %92:5 = fork [5] %91 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i1>
    %93 = subi %66#0, %72#0 {handshake.bb = 1 : ui32, handshake.name = "subi2"} : <i32>
    %94 = buffer %93, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i32>
    %95 = buffer %94, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i32>
    %96:3 = fork [3] %95 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i32>
    %97 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_1"} : <>
    %98 = constant %97 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_1", value = 6 : i32} : <>, <i32>
    %99 = addi %27#5, %98 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %100 = buffer %99, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i32>
    %101 = buffer %100, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i32>
    %102:3 = fork [3] %101 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i32>
    %103 = addi %21#5, %34 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %104 = cmpi slt, %96#2, %102#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %105 = select %92#4[%77, %96#1] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %106 = select %92#3[%78, %102#1] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %107 = buffer %103, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i32>
    %108 = select %92#2[%83, %107] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %109 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_5"} : <>
    %110 = constant %109 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_5", value = true} : <>, <i1>
    %111 = xori %92#1, %110 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %112 = buffer %104, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i1>
    %113 = buffer %112, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i1>
    %114 = buffer %111, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i1>
    %115 = buffer %114, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i1>
    %116 = andi %115, %113 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %117 = buffer %92#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i1>
    %118 = buffer %117, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i1>
    %119 = ori %118, %116 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %120:5 = fork [5] %119 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %121 = subi %96#0, %102#0 {handshake.bb = 1 : ui32, handshake.name = "subi3"} : <i32>
    %122 = buffer %121, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i32>
    %123 = buffer %122, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i32>
    %124:3 = fork [3] %123 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %125 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_1"} : <>
    %126 = constant %125 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_1", value = 8 : i32} : <>, <i32>
    %127 = addi %27#4, %126 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %128 = buffer %127, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i32>
    %129 = buffer %128, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i32>
    %130:3 = fork [3] %129 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i32>
    %131 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %132 = constant %131 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 4 : i32} : <>, <i32>
    %133 = addi %21#4, %132 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %134 = cmpi slt, %124#2, %130#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %135 = buffer %105, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i32>
    %136 = buffer %135, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i32>
    %137 = buffer %120#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i1>
    %138 = buffer %137, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i1>
    %139 = buffer %124#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i32>
    %140 = select %138[%136, %139] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %141 = buffer %106, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i32>
    %142 = buffer %141, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i32>
    %143 = buffer %120#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i1>
    %144 = buffer %143, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i1>
    %145 = buffer %130#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i32>
    %146 = select %144[%142, %145] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %147 = buffer %108, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i32>
    %148 = buffer %147, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i32>
    %149 = buffer %120#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i1>
    %150 = buffer %149, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i1>
    %151 = buffer %133, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i32>
    %152 = buffer %151, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i32>
    %153 = select %150[%148, %152] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %154 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_4"} : <>
    %155 = constant %154 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_4", value = true} : <>, <i1>
    %156 = buffer %120#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i1>
    %157 = buffer %156, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i1>
    %158 = xori %157, %155 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %159 = buffer %134, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i1>
    %160 = buffer %159, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i1>
    %161 = andi %158, %160 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %162 = buffer %120#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i1>
    %163 = buffer %162, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i1>
    %164 = buffer %161, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i1>
    %165 = buffer %164, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i1>
    %166 = ori %163, %165 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %167:5 = fork [5] %166 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %168 = subi %124#0, %130#0 {handshake.bb = 1 : ui32, handshake.name = "subi4"} : <i32>
    %169 = buffer %168, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i32>
    %170 = buffer %169, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i32>
    %171:3 = fork [3] %170 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i32>
    %172 = addi %27#3, %36 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %173 = buffer %172, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer68"} : <i32>
    %174 = buffer %173, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer69"} : <i32>
    %175:3 = fork [3] %174 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i32>
    %176 = addi %21#3, %38 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i32>
    %177 = cmpi slt, %171#2, %175#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i32>
    %178 = select %167#4[%140, %171#1] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %179 = select %167#3[%146, %175#1] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %180 = buffer %176, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer70"} : <i32>
    %181 = select %167#2[%153, %180] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %182 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_3"} : <>
    %183 = constant %182 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_3", value = true} : <>, <i1>
    %184 = xori %167#1, %183 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %185 = buffer %177, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer71"} : <i1>
    %186 = buffer %185, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer72"} : <i1>
    %187 = buffer %184, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer79"} : <i1>
    %188 = buffer %187, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer80"} : <i1>
    %189 = andi %188, %186 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %190 = buffer %167#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <i1>
    %191 = buffer %190, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <i1>
    %192 = ori %191, %189 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %193:5 = fork [5] %192 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %194 = subi %171#0, %175#0 {handshake.bb = 1 : ui32, handshake.name = "subi5"} : <i32>
    %195 = buffer %194, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer91"} : <i32>
    %196 = buffer %195, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer92"} : <i32>
    %197:3 = fork [3] %196 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i32>
    %198 = addi %27#2, %40 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %199 = buffer %198, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer94"} : <i32>
    %200 = buffer %199, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer95"} : <i32>
    %201:3 = fork [3] %200 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i32>
    %202 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %203 = constant %202 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = 6 : i32} : <>, <i32>
    %204 = addi %21#2, %203 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %205 = cmpi slt, %197#2, %201#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %206 = buffer %178, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer73"} : <i32>
    %207 = buffer %206, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer74"} : <i32>
    %208 = buffer %193#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer89"} : <i1>
    %209 = buffer %208, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer90"} : <i1>
    %210 = buffer %197#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer93"} : <i32>
    %211 = select %209[%207, %210] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %212 = buffer %179, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer75"} : <i32>
    %213 = buffer %212, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer76"} : <i32>
    %214 = buffer %193#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer87"} : <i1>
    %215 = buffer %214, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer88"} : <i1>
    %216 = buffer %201#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer96"} : <i32>
    %217 = select %215[%213, %216] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %218 = buffer %181, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer77"} : <i32>
    %219 = buffer %218, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer78"} : <i32>
    %220 = buffer %193#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer85"} : <i1>
    %221 = buffer %220, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer86"} : <i1>
    %222 = buffer %204, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer97"} : <i32>
    %223 = buffer %222, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer98"} : <i32>
    %224 = select %221[%219, %223] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %225 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_2"} : <>
    %226 = constant %225 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_2", value = true} : <>, <i1>
    %227 = buffer %193#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer83"} : <i1>
    %228 = buffer %227, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer84"} : <i1>
    %229 = xori %228, %226 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %230 = buffer %205, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer99"} : <i1>
    %231 = buffer %230, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer100"} : <i1>
    %232 = andi %229, %231 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %233 = buffer %193#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer81"} : <i1>
    %234 = buffer %233, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer82"} : <i1>
    %235 = buffer %232, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer101"} : <i1>
    %236 = buffer %235, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer102"} : <i1>
    %237 = ori %234, %236 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %238:5 = fork [5] %237 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i1>
    %239 = subi %197#0, %201#0 {handshake.bb = 1 : ui32, handshake.name = "subi6"} : <i32>
    %240 = buffer %239, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer105"} : <i32>
    %241 = buffer %240, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer106"} : <i32>
    %242:3 = fork [3] %241 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i32>
    %243 = addi %27#1, %42 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %244 = buffer %243, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer107"} : <i32>
    %245 = buffer %244, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer108"} : <i32>
    %246:3 = fork [3] %245 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i32>
    %247 = addi %21#1, %44 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i32>
    %248 = cmpi slt, %242#2, %246#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i32>
    %249 = select %238#4[%211, %242#1] {handshake.bb = 1 : ui32, handshake.name = "select20"} : <i1>, <i32>
    %250 = select %238#3[%217, %246#1] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %251 = buffer %247, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer109"} : <i32>
    %252 = select %238#2[%224, %251] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %253 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %254 = constant %253 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = true} : <>, <i1>
    %255 = xori %238#1, %254 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %256 = buffer %248, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer110"} : <i1>
    %257 = buffer %256, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer111"} : <i1>
    %258 = buffer %255, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer118"} : <i1>
    %259 = buffer %258, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer119"} : <i1>
    %260 = andi %259, %257 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %261 = buffer %238#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer103"} : <i1>
    %262 = buffer %261, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer104"} : <i1>
    %263 = ori %262, %260 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %264 = buffer %263, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer120"} : <i1>
    %265 = buffer %264, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer121"} : <i1>
    %266:5 = fork [5] %265 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i1>
    %267 = subi %242#0, %246#0 {handshake.bb = 1 : ui32, handshake.name = "subi7"} : <i32>
    %268 = buffer %267, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer124"} : <i32>
    %269:2 = fork [2] %268 {handshake.bb = 1 : ui32, handshake.name = "fork32"} : <i32>
    %270 = addi %27#0, %46 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %271:2 = fork [2] %270 {handshake.bb = 1 : ui32, handshake.name = "fork33"} : <i32>
    %272 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %273 = constant %272 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = 8 : i32} : <>, <i32>
    %274 = addi %21#0, %273 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %275 = buffer %271#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer127"} : <i32>
    %276 = buffer %275, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer128"} : <i32>
    %277 = cmpi slt, %269#1, %276 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %278 = buffer %249, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer112"} : <i32>
    %279 = buffer %278, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer113"} : <i32>
    %280 = buffer %266#4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer123"} : <i1>
    %281 = buffer %269#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer125"} : <i32>
    %282 = select %280[%279, %281] {handshake.bb = 1 : ui32, handshake.name = "select24"} : <i1>, <i32>
    %283 = buffer %250, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer114"} : <i32>
    %284 = buffer %283, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer115"} : <i32>
    %285 = buffer %271#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer126"} : <i32>
    %286 = select %266#3[%284, %285] {handshake.bb = 1 : ui32, handshake.name = "select25"} : <i1>, <i32>
    %287 = buffer %252, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer116"} : <i32>
    %288 = buffer %287, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer117"} : <i32>
    %289 = buffer %274, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer129"} : <i32>
    %290 = select %266#2[%288, %289] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %291 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %292 = constant %291 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %293 = xori %266#1, %292 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %294 = buffer %277, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer130"} : <i1>
    %295 = buffer %294, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer131"} : <i1>
    %296 = andi %293, %295 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %297 = buffer %266#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer122"} : <i1>
    %298 = buffer %296, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer134"} : <i1>
    %299 = buffer %298, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer135"} : <i1>
    %300 = ori %297, %299 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %301:4 = fork [4] %300 {handshake.bb = 1 : ui32, handshake.name = "fork34"} : <i1>
    %302 = buffer %290, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer133"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %301#3, %302 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %303 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %trueResult_8, %falseResult_9 = cond_br %301#2, %303 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %trueResult_10, %falseResult_11 = cond_br %301#1, %282 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink2"} : <i32>
    %304 = buffer %286, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer132"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %301#0, %304 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %305 = buffer %index_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer147"} : <i1>
    %306 = mux %305 [%10, %trueResult_6] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%trueResult_0, %trueResult_8]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_14 {handshake.name = "sink4"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %306, %0#2 : <i32>, <>
  }
}

