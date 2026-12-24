module {
  handshake.func @bit_count(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i64>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i64} : <>, <i64>
    %4 = cmpi eq, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i64>
    %5:3 = fork [3] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %5#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    %7 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %8 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %5#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i64>
    sink %trueResult_2 {handshake.name = "sink0"} : <i64>
    %9 = mux %16#0 [%7, %falseResult_5] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %12:8 = fork [8] %11 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %13 = mux %16#1 [%falseResult_3, %falseResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i64>
    %15:2 = fork [2] %14 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i64>
    %result, %index = control_merge [%falseResult_1, %falseResult_7]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %16:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %18 = constant %17 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %20 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 2 : i32} : <>, <i32>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %22 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = 3 : i32} : <>, <i32>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %24 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 4 : i32} : <>, <i32>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source8"} : <>
    %26 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = 5 : i32} : <>, <i32>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source9"} : <>
    %28 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = 6 : i32} : <>, <i32>
    %29 = source {handshake.bb = 1 : ui32, handshake.name = "source10"} : <>
    %30 = constant %29 {handshake.bb = 1 : ui32, handshake.name = "constant21", value = 7 : i32} : <>, <i32>
    %31 = source {handshake.bb = 1 : ui32, handshake.name = "source11"} : <>
    %32 = constant %31 {handshake.bb = 1 : ui32, handshake.name = "constant22", value = 8 : i32} : <>, <i32>
    %33 = addi %12#7, %18 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %34 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_7"} : <>
    %35 = constant %34 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_7", value = -1 : i64} : <>, <i64>
    %36 = addi %15#1, %35 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i64>
    %37 = andi %15#0, %36 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i64>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i64>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i64>
    %40:5 = fork [5] %39 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i64>
    %41 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %42 = constant %41 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 0 : i64} : <>, <i64>
    %43 = cmpi eq, %40#4, %42 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %44 = buffer %43, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %45:3 = fork [3] %44 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i1>
    %46 = addi %12#6, %20 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %47 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_6"} : <>
    %48 = constant %47 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_6", value = -1 : i64} : <>, <i64>
    %49 = addi %40#3, %48 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %50 = andi %40#2, %49 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i64>
    %51:4 = fork [4] %50 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i64>
    %52 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %53 = constant %52 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 0 : i64} : <>, <i64>
    %54 = cmpi eq, %51#3, %53 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %55 = buffer %45#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %56 = select %55[%33, %46] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %57 = select %45#1[%40#1, %51#2] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %58 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %59 = constant %58 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 0 : i64} : <>, <i64>
    %60 = cmpi ne, %40#0, %59 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i64>
    %61 = andi %60, %54 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %62 = ori %45#0, %61 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i1>
    %64 = buffer %63, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i1>
    %65:4 = fork [4] %64 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i1>
    %66 = addi %12#5, %22 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %67 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %68 = constant %67 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = -1 : i64} : <>, <i64>
    %69 = addi %51#1, %68 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %70 = buffer %51#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i64>
    %71 = andi %70, %69 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i64>
    %72:4 = fork [4] %71 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i64>
    %73 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %74 = constant %73 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 0 : i64} : <>, <i64>
    %75 = buffer %72#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i64>
    %76 = buffer %75, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i64>
    %77 = cmpi eq, %76, %74 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i64>
    %78 = buffer %65#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i1>
    %79 = select %78[%56, %66] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %80 = buffer %72#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i64>
    %81 = select %65#2[%57, %80] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %82 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_5"} : <>
    %83 = constant %82 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_5", value = true} : <>, <i1>
    %84 = xori %65#1, %83 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %85 = andi %84, %77 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %86 = ori %65#0, %85 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %87 = buffer %86, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i1>
    %88:4 = fork [4] %87 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %89 = addi %12#4, %24 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %90 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %91 = constant %90 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = -1 : i64} : <>, <i64>
    %92 = buffer %72#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i64>
    %93 = buffer %92, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i64>
    %94 = addi %93, %91 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i64>
    %95 = buffer %72#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i64>
    %96 = andi %95, %94 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i64>
    %97 = buffer %96, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i64>
    %98:4 = fork [4] %97 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %99 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %100 = constant %99 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 0 : i64} : <>, <i64>
    %101 = cmpi eq, %98#3, %100 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %102 = buffer %88#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i1>
    %103 = select %102[%79, %89] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %104 = select %88#2[%81, %98#2] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i64>
    %105 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_4"} : <>
    %106 = constant %105 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_4", value = true} : <>, <i1>
    %107 = xori %88#1, %106 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %108 = andi %107, %101 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %109 = ori %88#0, %108 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %110 = buffer %109, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i1>
    %111 = buffer %110, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i1>
    %112:4 = fork [4] %111 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i1>
    %113 = addi %12#3, %26 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %114 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %115 = constant %114 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = -1 : i64} : <>, <i64>
    %116 = addi %98#1, %115 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i64>
    %117 = buffer %116, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i64>
    %118 = andi %98#0, %117 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i64>
    %119 = buffer %118, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i64>
    %120:4 = fork [4] %119 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %121 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %122 = constant %121 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 0 : i64} : <>, <i64>
    %123 = cmpi eq, %120#3, %122 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i64>
    %124 = select %112#3[%103, %113] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %125 = buffer %104, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i64>
    %126 = buffer %125, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i64>
    %127 = select %112#2[%126, %120#2] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i64>
    %128 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_3"} : <>
    %129 = constant %128 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_3", value = true} : <>, <i1>
    %130 = xori %112#1, %129 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %131 = buffer %123, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i1>
    %132 = buffer %131, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i1>
    %133 = andi %130, %132 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %134 = ori %112#0, %133 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %135 = buffer %134, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i1>
    %136:4 = fork [4] %135 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %137 = buffer %12#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %138 = addi %137, %28 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %139 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %140 = constant %139 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = -1 : i64} : <>, <i64>
    %141 = addi %120#1, %140 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i64>
    %142 = andi %120#0, %141 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i64>
    %143 = buffer %142, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i64>
    %144:4 = fork [4] %143 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i64>
    %145 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %146 = constant %145 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 0 : i64} : <>, <i64>
    %147 = cmpi eq, %144#3, %146 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i64>
    %148 = select %136#3[%124, %138] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %149 = select %136#2[%127, %144#2] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i64>
    %150 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_2"} : <>
    %151 = constant %150 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_2", value = true} : <>, <i1>
    %152 = xori %136#1, %151 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %153 = andi %152, %147 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %154 = ori %136#0, %153 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %155 = buffer %154, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i1>
    %156 = buffer %155, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i1>
    %157:4 = fork [4] %156 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i1>
    %158 = buffer %12#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %159 = addi %158, %30 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %160 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %161 = constant %160 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = -1 : i64} : <>, <i64>
    %162 = addi %144#1, %161 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i64>
    %163 = andi %144#0, %162 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i64>
    %164 = buffer %163, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i64>
    %165 = buffer %164, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i64>
    %166:4 = fork [4] %165 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i64>
    %167 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %168 = constant %167 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 0 : i64} : <>, <i64>
    %169 = cmpi eq, %166#3, %168 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i64>
    %170 = buffer %148, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i32>
    %171 = buffer %170, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i32>
    %172 = select %157#3[%171, %159] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %173 = select %157#2[%149, %166#2] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i64>
    %174 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %175 = constant %174 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = true} : <>, <i1>
    %176 = xori %157#1, %175 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %177 = andi %176, %169 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %178 = ori %157#0, %177 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %179 = buffer %178, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i1>
    %180:4 = fork [4] %179 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %181 = buffer %12#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %182 = addi %181, %32 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %183 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %184 = constant %183 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = -1 : i64} : <>, <i64>
    %185 = addi %166#1, %184 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i64>
    %186 = andi %166#0, %185 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i64>
    %187 = buffer %186, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i64>
    %188:2 = fork [2] %187 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i64>
    %189 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %190 = constant %189 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 0 : i64} : <>, <i64>
    %191 = cmpi eq, %188#1, %190 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i64>
    %192 = select %180#3[%172, %182] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %193 = select %180#2[%173, %188#0] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i64>
    %194 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %195 = constant %194 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %196 = xori %180#1, %195 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %197 = andi %196, %191 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %198 = ori %180#0, %197 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %199 = buffer %198, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i1>
    %200:3 = fork [3] %199 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %200#2, %192 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %201 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %202 = buffer %201, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <>
    %trueResult_6, %falseResult_7 = cond_br %200#1, %202 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %203 = buffer %193, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i64>
    %trueResult_8, %falseResult_9 = cond_br %200#0, %203 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    sink %trueResult_8 {handshake.name = "sink1"} : <i64>
    %204 = mux %index_11 [%8, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %204, %0#1 : <i32>, <>
  }
}

