module {
  handshake.func @bit_count(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i64>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i64} : <>, <i64>
    %4 = cmpi eq, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i64>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer90"} : <i1>
    %6 = buffer %5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 0 : ui32, handshake.name = "buffer91"} : <i1>
    %7:3 = fork [3] %6 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %8 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %7#0, %8 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    %9 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %10 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %7#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %7#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i64>
    sink %trueResult_2 {handshake.name = "sink0"} : <i64>
    %11 = mux %19#0 [%9, %falseResult_5] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %14:8 = fork [8] %13 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %15 = mux %19#1 [%falseResult_3, %falseResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i64>
    %18:2 = fork [2] %17 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i64>
    %result, %index = control_merge [%falseResult_1, %falseResult_7]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %19:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %21 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %23 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 2 : i32} : <>, <i32>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %25 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = 3 : i32} : <>, <i32>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %27 = constant %26 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 4 : i32} : <>, <i32>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source8"} : <>
    %29 = constant %28 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = 5 : i32} : <>, <i32>
    %30 = source {handshake.bb = 1 : ui32, handshake.name = "source9"} : <>
    %31 = constant %30 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = 6 : i32} : <>, <i32>
    %32 = source {handshake.bb = 1 : ui32, handshake.name = "source10"} : <>
    %33 = constant %32 {handshake.bb = 1 : ui32, handshake.name = "constant21", value = 7 : i32} : <>, <i32>
    %34 = source {handshake.bb = 1 : ui32, handshake.name = "source11"} : <>
    %35 = constant %34 {handshake.bb = 1 : ui32, handshake.name = "constant22", value = 8 : i32} : <>, <i32>
    %36 = addi %14#7, %21 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %37 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_7"} : <>
    %38 = constant %37 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_7", value = -1 : i64} : <>, <i64>
    %39 = addi %18#1, %38 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i64>
    %40 = buffer %18#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i64>
    %41 = buffer %39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i64>
    %42 = buffer %41, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i64>
    %43 = andi %40, %42 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i64>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i64>
    %45:5 = fork [5] %44 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i64>
    %46 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %47 = constant %46 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 0 : i64} : <>, <i64>
    %48 = cmpi eq, %45#4, %47 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %51:3 = fork [3] %50 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i1>
    %52 = addi %14#6, %23 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %53 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_6"} : <>
    %54 = constant %53 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_6", value = -1 : i64} : <>, <i64>
    %55 = addi %45#3, %54 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %56 = andi %45#2, %55 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i64>
    %57:4 = fork [4] %56 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i64>
    %58 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %59 = constant %58 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 0 : i64} : <>, <i64>
    %60 = buffer %57#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i64>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i64>
    %62 = cmpi eq, %61, %59 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %63 = buffer %51#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i1>
    %64 = select %63[%36, %52] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %65 = buffer %57#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i64>
    %66 = buffer %65, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i64>
    %67 = select %51#1[%45#1, %66] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %68 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %69 = constant %68 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 0 : i64} : <>, <i64>
    %70 = cmpi ne, %45#0, %69 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i64>
    %71 = buffer %70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i1>
    %72 = andi %71, %62 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %73 = ori %51#0, %72 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %74 = buffer %73, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i1>
    %75 = buffer %74, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i1>
    %76:4 = fork [4] %75 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i1>
    %77 = addi %14#5, %25 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %78 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %79 = constant %78 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = -1 : i64} : <>, <i64>
    %80 = buffer %57#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i64>
    %81 = addi %80, %79 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %82 = buffer %57#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i64>
    %83 = buffer %82, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i64>
    %84 = buffer %81, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i64>
    %85 = buffer %84, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i64>
    %86 = andi %83, %85 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i64>
    %87:4 = fork [4] %86 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i64>
    %88 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %89 = constant %88 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 0 : i64} : <>, <i64>
    %90 = cmpi eq, %87#3, %89 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i64>
    %91 = buffer %64, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i32>
    %92 = buffer %91, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i32>
    %93 = buffer %76#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i1>
    %94 = select %93[%92, %77] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %95 = buffer %87#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i64>
    %96 = select %76#2[%67, %95] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %97 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_5"} : <>
    %98 = constant %97 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_5", value = true} : <>, <i1>
    %99 = xori %76#1, %98 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %100 = buffer %90, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i1>
    %101 = buffer %100, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i1>
    %102 = andi %99, %101 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %103 = ori %76#0, %102 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %104:4 = fork [4] %103 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %105 = buffer %14#4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %106 = addi %105, %27 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %107 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %108 = constant %107 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = -1 : i64} : <>, <i64>
    %109 = addi %87#1, %108 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i64>
    %110 = andi %87#0, %109 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i64>
    %111 = buffer %110, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i64>
    %112 = buffer %111, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i64>
    %113:4 = fork [4] %112 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %114 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %115 = constant %114 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 0 : i64} : <>, <i64>
    %116 = cmpi eq, %113#3, %115 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %117 = buffer %104#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i1>
    %118 = select %117[%94, %106] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %119 = select %104#2[%96, %113#2] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i64>
    %120 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_4"} : <>
    %121 = constant %120 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_4", value = true} : <>, <i1>
    %122 = xori %104#1, %121 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %123 = buffer %116, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i1>
    %124 = buffer %122, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i1>
    %125 = buffer %124, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i1>
    %126 = andi %125, %123 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %127 = buffer %104#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i1>
    %128 = buffer %127, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i1>
    %129 = buffer %126, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i1>
    %130 = ori %128, %129 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %131:4 = fork [4] %130 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i1>
    %132 = addi %14#3, %29 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %133 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %134 = constant %133 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = -1 : i64} : <>, <i64>
    %135 = addi %113#1, %134 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i64>
    %136 = andi %113#0, %135 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i64>
    %137:4 = fork [4] %136 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %138 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %139 = constant %138 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 0 : i64} : <>, <i64>
    %140 = buffer %137#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i64>
    %141 = cmpi eq, %140, %139 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i64>
    %142 = buffer %118, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i32>
    %143 = buffer %142, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i32>
    %144 = buffer %131#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i1>
    %145 = select %144[%143, %132] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %146 = buffer %119, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i64>
    %147 = buffer %146, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i64>
    %148 = buffer %137#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i64>
    %149 = buffer %148, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i64>
    %150 = select %131#2[%147, %149] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i64>
    %151 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_3"} : <>
    %152 = constant %151 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_3", value = true} : <>, <i1>
    %153 = xori %131#1, %152 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %154 = buffer %141, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i1>
    %155 = andi %153, %154 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %156 = buffer %131#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i1>
    %157 = buffer %156, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i1>
    %158 = buffer %155, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i1>
    %159 = buffer %158, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i1>
    %160 = ori %157, %159 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %161:4 = fork [4] %160 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %162 = addi %14#2, %31 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %163 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %164 = constant %163 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = -1 : i64} : <>, <i64>
    %165 = buffer %137#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i64>
    %166 = addi %165, %164 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i64>
    %167 = buffer %137#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i64>
    %168 = buffer %166, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i64>
    %169 = andi %167, %168 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i64>
    %170:4 = fork [4] %169 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i64>
    %171 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %172 = constant %171 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 0 : i64} : <>, <i64>
    %173 = buffer %170#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <i64>
    %174 = buffer %173, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i64>
    %175 = cmpi eq, %174, %172 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i64>
    %176 = buffer %145, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i32>
    %177 = buffer %161#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i1>
    %178 = buffer %162, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i32>
    %179 = select %177[%176, %178] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %180 = buffer %170#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <i64>
    %181 = select %161#2[%150, %180] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i64>
    %182 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_2"} : <>
    %183 = constant %182 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_2", value = true} : <>, <i1>
    %184 = xori %161#1, %183 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %185 = andi %184, %175 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %186 = buffer %161#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i1>
    %187 = buffer %186, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i1>
    %188 = buffer %185, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer68"} : <i1>
    %189 = buffer %188, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer69"} : <i1>
    %190 = ori %187, %189 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %191:4 = fork [4] %190 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i1>
    %192 = addi %14#1, %33 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %193 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %194 = constant %193 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = -1 : i64} : <>, <i64>
    %195 = buffer %170#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i64>
    %196 = addi %195, %194 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i64>
    %197 = buffer %170#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i64>
    %198 = andi %197, %196 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i64>
    %199 = buffer %198, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer72"} : <i64>
    %200 = buffer %199, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer73"} : <i64>
    %201:4 = fork [4] %200 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i64>
    %202 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %203 = constant %202 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 0 : i64} : <>, <i64>
    %204 = cmpi eq, %201#3, %203 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i64>
    %205 = select %191#3[%179, %192] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %206 = buffer %181, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i64>
    %207 = select %191#2[%206, %201#2] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i64>
    %208 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %209 = constant %208 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = true} : <>, <i1>
    %210 = xori %191#1, %209 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %211 = andi %210, %204 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %212 = buffer %191#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer70"} : <i1>
    %213 = buffer %212, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer71"} : <i1>
    %214 = buffer %211, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer78"} : <i1>
    %215 = buffer %214, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer79"} : <i1>
    %216 = ori %213, %215 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %217 = buffer %216, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer80"} : <i1>
    %218:4 = fork [4] %217 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %219 = addi %14#0, %35 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %220 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %221 = constant %220 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = -1 : i64} : <>, <i64>
    %222 = addi %201#1, %221 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i64>
    %223 = andi %201#0, %222 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i64>
    %224 = buffer %223, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer85"} : <i64>
    %225:2 = fork [2] %224 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i64>
    %226 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %227 = constant %226 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 0 : i64} : <>, <i64>
    %228 = buffer %225#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer87"} : <i64>
    %229 = cmpi eq, %228, %227 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i64>
    %230 = buffer %205, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer74"} : <i32>
    %231 = buffer %230, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer75"} : <i32>
    %232 = buffer %218#3, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer83"} : <i1>
    %233 = buffer %219, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer84"} : <i32>
    %234 = select %232[%231, %233] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %235 = buffer %207, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer76"} : <i64>
    %236 = buffer %235, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer77"} : <i64>
    %237 = buffer %218#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer82"} : <i1>
    %238 = buffer %225#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer86"} : <i64>
    %239 = select %237[%236, %238] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i64>
    %240 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %241 = constant %240 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %242 = xori %218#1, %241 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %243 = andi %242, %229 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %244 = buffer %218#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer81"} : <i1>
    %245 = buffer %243, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer88"} : <i1>
    %246 = ori %244, %245 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %247 = buffer %246, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer89"} : <i1>
    %248:3 = fork [3] %247 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %248#2, %234 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %249 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %250 = buffer %249, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <>
    %trueResult_6, %falseResult_7 = cond_br %248#1, %250 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %248#0, %239 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    sink %trueResult_8 {handshake.name = "sink1"} : <i64>
    %251 = mux %index_11 [%10, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %251, %0#1 : <i32>, <>
  }
}

