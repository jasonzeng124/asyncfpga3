module {
  handshake.func @sqrtsub(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.14285713999999999 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %8 = buffer %4#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer1"} : <i1>
    %trueResult_2, %falseResult_3 = cond_br %8, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    sink %trueResult_2 {handshake.name = "sink0"} : <i32>
    %9 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %10 = buffer %4#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer0"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %10, %9 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i1>
    sink %trueResult_4 {handshake.name = "sink1"} : <i1>
    %11 = extui %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %12 = buffer %26#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %13 = buffer %falseResult_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer78"} : <i32>
    %14 = mux %12 [%falseResult_3, %13] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %15 = buffer %26#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %16 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer76"} : <i32>
    %17 = mux %15 [%6, %16] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %20:8 = fork [8] %19 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %21 = buffer %26#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %22 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer79"} : <i32>
    %23 = mux %21 [%11, %22] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %24 = buffer %23, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %25:9 = fork [9] %24 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_9]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %26:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %28 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 1 : i32} : <>, <i32>
    %29 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %30 = constant %29 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = 3 : i32} : <>, <i32>
    %31 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %32 = constant %31 {handshake.bb = 1 : ui32, handshake.name = "constant21", value = 10 : i32} : <>, <i32>
    %33 = source {handshake.bb = 1 : ui32, handshake.name = "source8"} : <>
    %34 = constant %33 {handshake.bb = 1 : ui32, handshake.name = "constant22", value = 5 : i32} : <>, <i32>
    %35 = source {handshake.bb = 1 : ui32, handshake.name = "source9"} : <>
    %36 = constant %35 {handshake.bb = 1 : ui32, handshake.name = "constant23", value = 12 : i32} : <>, <i32>
    %37 = source {handshake.bb = 1 : ui32, handshake.name = "source10"} : <>
    %38 = constant %37 {handshake.bb = 1 : ui32, handshake.name = "constant24", value = 14 : i32} : <>, <i32>
    %39 = source {handshake.bb = 1 : ui32, handshake.name = "source11"} : <>
    %40 = constant %39 {handshake.bb = 1 : ui32, handshake.name = "constant25", value = 7 : i32} : <>, <i32>
    %41 = source {handshake.bb = 1 : ui32, handshake.name = "source12"} : <>
    %42 = constant %41 {handshake.bb = 1 : ui32, handshake.name = "constant26", value = 16 : i32} : <>, <i32>
    %43 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %44 = subi %43, %25#8 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i32>
    %45:4 = fork [4] %44 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i32>
    %46 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %47 = constant %46 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 2 : i32} : <>, <i32>
    %48 = addi %25#7, %47 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %49:4 = fork [4] %48 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %50 = addi %20#7, %28 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %51 = cmpi slt, %45#3, %49#3 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %52:4 = fork [4] %51 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %53 = subi %45#2, %49#2 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i32>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i32>
    %55:3 = fork [3] %54 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i32>
    %56 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %57 = constant %56 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 4 : i32} : <>, <i32>
    %58 = addi %25#6, %57 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i32>
    %60:3 = fork [3] %59 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i32>
    %61 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %62 = constant %61 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 2 : i32} : <>, <i32>
    %63 = addi %20#6, %62 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %64 = cmpi slt, %55#2, %60#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %65 = buffer %52#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i1>
    %66 = select %65[%45#1, %55#1] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %67 = buffer %52#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i1>
    %68 = select %67[%49#1, %60#1] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %69 = buffer %52#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i1>
    %70 = select %69[%50, %63] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %71 = buffer %45#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i32>
    %72 = buffer %49#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i32>
    %73 = cmpi sge, %71, %72 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i32>
    %74 = andi %73, %64 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %75 = buffer %52#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i1>
    %76 = ori %75, %74 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %77:5 = fork [5] %76 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i1>
    %78 = subi %55#0, %60#0 {handshake.bb = 1 : ui32, handshake.name = "subi2"} : <i32>
    %79:3 = fork [3] %78 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i32>
    %80 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_1"} : <>
    %81 = constant %80 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_1", value = 6 : i32} : <>, <i32>
    %82 = buffer %25#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %83 = addi %82, %81 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %84:3 = fork [3] %83 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i32>
    %85 = addi %20#5, %30 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %86 = cmpi slt, %79#2, %84#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %87 = buffer %77#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i1>
    %88 = select %87[%66, %79#1] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %89 = buffer %68, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i32>
    %90 = buffer %77#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i1>
    %91 = buffer %84#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i32>
    %92 = select %90[%89, %91] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %93 = buffer %70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i32>
    %94 = buffer %77#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i1>
    %95 = select %94[%93, %85] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %96 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_5"} : <>
    %97 = constant %96 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_5", value = true} : <>, <i1>
    %98 = buffer %77#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i1>
    %99 = xori %98, %97 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %100 = buffer %86, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i1>
    %101 = andi %99, %100 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %102 = buffer %77#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i1>
    %103 = ori %102, %101 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %104:5 = fork [5] %103 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %105 = subi %79#0, %84#0 {handshake.bb = 1 : ui32, handshake.name = "subi3"} : <i32>
    %106 = buffer %105, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i32>
    %107:3 = fork [3] %106 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %108 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_1"} : <>
    %109 = constant %108 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_1", value = 8 : i32} : <>, <i32>
    %110 = addi %25#4, %109 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %111:3 = fork [3] %110 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i32>
    %112 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %113 = constant %112 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 4 : i32} : <>, <i32>
    %114 = addi %20#4, %113 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %115 = buffer %111#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i32>
    %116 = cmpi slt, %107#2, %115 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %117 = buffer %88, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i32>
    %118 = buffer %104#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i1>
    %119 = buffer %107#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i32>
    %120 = select %118[%117, %119] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %121 = buffer %111#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i32>
    %122 = select %104#3[%92, %121] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %123 = buffer %104#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i1>
    %124 = select %123[%95, %114] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %125 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_4"} : <>
    %126 = constant %125 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_4", value = true} : <>, <i1>
    %127 = xori %104#1, %126 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %128 = buffer %116, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i1>
    %129 = buffer %127, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i1>
    %130 = andi %129, %128 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %131 = buffer %104#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i1>
    %132 = ori %131, %130 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %133:5 = fork [5] %132 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %134 = buffer %107#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i32>
    %135 = buffer %111#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i32>
    %136 = subi %134, %135 {handshake.bb = 1 : ui32, handshake.name = "subi4"} : <i32>
    %137:3 = fork [3] %136 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i32>
    %138 = addi %25#3, %32 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %139 = buffer %138, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i32>
    %140:3 = fork [3] %139 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i32>
    %141 = addi %20#3, %34 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i32>
    %142 = cmpi slt, %137#2, %140#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i32>
    %143 = buffer %137#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i32>
    %144 = select %133#4[%120, %143] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %145 = select %133#3[%122, %140#1] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %146 = buffer %133#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i1>
    %147 = select %146[%124, %141] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %148 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_3"} : <>
    %149 = constant %148 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_3", value = true} : <>, <i1>
    %150 = xori %133#1, %149 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %151 = andi %150, %142 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %152 = buffer %133#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i1>
    %153 = ori %152, %151 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %154:5 = fork [5] %153 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %155 = subi %137#0, %140#0 {handshake.bb = 1 : ui32, handshake.name = "subi5"} : <i32>
    %156:3 = fork [3] %155 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i32>
    %157 = buffer %25#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %158 = addi %157, %36 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %159:3 = fork [3] %158 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i32>
    %160 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %161 = constant %160 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = 6 : i32} : <>, <i32>
    %162 = addi %20#2, %161 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %163 = cmpi slt, %156#2, %159#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %164 = buffer %154#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i1>
    %165 = buffer %156#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i32>
    %166 = select %164[%144, %165] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %167 = buffer %145, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i32>
    %168 = buffer %154#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i1>
    %169 = buffer %159#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i32>
    %170 = select %168[%167, %169] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %171 = buffer %147, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i32>
    %172 = buffer %154#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i1>
    %173 = select %172[%171, %162] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %174 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_2"} : <>
    %175 = constant %174 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_2", value = true} : <>, <i1>
    %176 = buffer %154#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i1>
    %177 = xori %176, %175 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %178 = buffer %163, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i1>
    %179 = andi %177, %178 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %180 = buffer %154#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i1>
    %181 = ori %180, %179 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %182:5 = fork [5] %181 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i1>
    %183 = subi %156#0, %159#0 {handshake.bb = 1 : ui32, handshake.name = "subi6"} : <i32>
    %184 = buffer %183, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i32>
    %185:3 = fork [3] %184 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i32>
    %186 = addi %25#1, %38 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %187 = buffer %186, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i32>
    %188 = buffer %187, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i32>
    %189:3 = fork [3] %188 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i32>
    %190 = addi %20#1, %40 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i32>
    %191 = buffer %189#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i32>
    %192 = cmpi slt, %185#2, %191 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i32>
    %193 = select %182#4[%166, %185#1] {handshake.bb = 1 : ui32, handshake.name = "select20"} : <i1>, <i32>
    %194 = select %182#3[%170, %189#1] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %195 = buffer %190, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i32>
    %196 = select %182#2[%173, %195] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %197 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %198 = constant %197 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = true} : <>, <i1>
    %199 = xori %182#1, %198 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %200 = andi %199, %192 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %201 = buffer %182#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i1>
    %202 = buffer %200, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <i1>
    %203 = ori %201, %202 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %204:5 = fork [5] %203 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i1>
    %205 = buffer %185#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i32>
    %206 = buffer %189#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i32>
    %207 = subi %205, %206 {handshake.bb = 1 : ui32, handshake.name = "subi7"} : <i32>
    %208:2 = fork [2] %207 {handshake.bb = 1 : ui32, handshake.name = "fork32"} : <i32>
    %209 = buffer %25#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %210 = addi %209, %42 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %211:2 = fork [2] %210 {handshake.bb = 1 : ui32, handshake.name = "fork33"} : <i32>
    %212 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %213 = constant %212 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = 8 : i32} : <>, <i32>
    %214 = addi %20#0, %213 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %215 = buffer %211#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer70"} : <i32>
    %216 = cmpi slt, %208#1, %215 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %217 = buffer %193, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <i32>
    %218 = buffer %204#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer68"} : <i1>
    %219 = select %218[%217, %208#0] {handshake.bb = 1 : ui32, handshake.name = "select24"} : <i1>, <i32>
    %220 = buffer %211#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer69"} : <i32>
    %221 = select %204#3[%194, %220] {handshake.bb = 1 : ui32, handshake.name = "select25"} : <i1>, <i32>
    %222 = buffer %204#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i1>
    %223 = buffer %214, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer71"} : <i32>
    %224 = select %222[%196, %223] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %225 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %226 = constant %225 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %227 = xori %204#1, %226 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %228 = buffer %227, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer73"} : <i1>
    %229 = andi %228, %216 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %230 = buffer %204#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i1>
    %231 = ori %230, %229 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %232:4 = fork [4] %231 {handshake.bb = 1 : ui32, handshake.name = "fork34"} : <i1>
    %233 = buffer %232#3, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer74"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %233, %224 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %234 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <>
    %trueResult_8, %falseResult_9 = cond_br %232#2, %234 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %trueResult_10, %falseResult_11 = cond_br %232#1, %219 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink2"} : <i32>
    %235 = buffer %221, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer72"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %232#0, %235 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %236 = buffer %trueResult_6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer75"} : <i32>
    %237 = mux %index_15 [%7, %236] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %238 = buffer %trueResult_8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer77"} : <>
    %result_14, %index_15 = control_merge [%trueResult_0, %238]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_14 {handshake.name = "sink4"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %237, %0#2 : <i32>, <>
  }
}

