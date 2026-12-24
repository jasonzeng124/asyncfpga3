module {
  handshake.func @bit_count(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.055555555999999999 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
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
    %36 = buffer %15#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i64>
    %37 = addi %36, %35 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i64>
    %38 = buffer %15#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %39 = buffer %37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i64>
    %40 = andi %38, %39 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i64>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i64>
    %42:5 = fork [5] %41 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i64>
    %43 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %44 = constant %43 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 0 : i64} : <>, <i64>
    %45 = cmpi eq, %42#4, %44 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %46 = buffer %45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %47:3 = fork [3] %46 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i1>
    %48 = addi %12#6, %20 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %49 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_6"} : <>
    %50 = constant %49 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_6", value = -1 : i64} : <>, <i64>
    %51 = addi %42#3, %50 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %52 = buffer %42#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i64>
    %53 = buffer %51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i64>
    %54 = andi %52, %53 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i64>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i64>
    %56:4 = fork [4] %55 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i64>
    %57 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %58 = constant %57 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 0 : i64} : <>, <i64>
    %59 = cmpi eq, %56#3, %58 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %60 = buffer %47#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %61 = select %60[%33, %48] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %62 = buffer %56#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i64>
    %63 = select %47#1[%42#1, %62] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %64 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %65 = constant %64 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 0 : i64} : <>, <i64>
    %66 = cmpi ne, %42#0, %65 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i64>
    %67 = buffer %66, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i1>
    %68 = andi %67, %59 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %69 = buffer %68, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i1>
    %70 = ori %47#0, %69 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %71 = buffer %70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i1>
    %72:4 = fork [4] %71 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i1>
    %73 = addi %12#5, %22 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %74 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %75 = constant %74 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = -1 : i64} : <>, <i64>
    %76 = addi %56#1, %75 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %77 = buffer %56#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i64>
    %78 = buffer %76, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i64>
    %79 = andi %77, %78 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i64>
    %80 = buffer %79, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i64>
    %81:4 = fork [4] %80 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i64>
    %82 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %83 = constant %82 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 0 : i64} : <>, <i64>
    %84 = cmpi eq, %81#3, %83 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i64>
    %85 = buffer %61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i32>
    %86 = buffer %72#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i1>
    %87 = select %86[%85, %73] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %88 = select %72#2[%63, %81#2] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %89 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_5"} : <>
    %90 = constant %89 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_5", value = true} : <>, <i1>
    %91 = xori %72#1, %90 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %92 = andi %91, %84 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %93 = buffer %72#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i1>
    %94 = buffer %92, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i1>
    %95 = ori %93, %94 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %96 = buffer %95, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i1>
    %97:4 = fork [4] %96 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %98 = addi %12#4, %24 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %99 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %100 = constant %99 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = -1 : i64} : <>, <i64>
    %101 = addi %81#1, %100 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i64>
    %102 = buffer %81#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i64>
    %103 = buffer %101, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i64>
    %104 = andi %102, %103 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i64>
    %105 = buffer %104, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i64>
    %106:4 = fork [4] %105 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %107 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %108 = constant %107 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 0 : i64} : <>, <i64>
    %109 = cmpi eq, %106#3, %108 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %110 = buffer %87, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i32>
    %111 = select %97#3[%110, %98] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %112 = buffer %88, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i64>
    %113 = select %97#2[%112, %106#2] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i64>
    %114 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_4"} : <>
    %115 = constant %114 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_4", value = true} : <>, <i1>
    %116 = xori %97#1, %115 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %117 = andi %116, %109 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %118 = buffer %97#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i1>
    %119 = buffer %117, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i1>
    %120 = ori %118, %119 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %121:4 = fork [4] %120 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i1>
    %122 = addi %12#3, %26 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %123 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %124 = constant %123 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = -1 : i64} : <>, <i64>
    %125 = addi %106#1, %124 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i64>
    %126 = buffer %106#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i64>
    %127 = buffer %125, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i64>
    %128 = andi %126, %127 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i64>
    %129 = buffer %128, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i64>
    %130:4 = fork [4] %129 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %131 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %132 = constant %131 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 0 : i64} : <>, <i64>
    %133 = cmpi eq, %130#3, %132 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i64>
    %134 = buffer %111, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i32>
    %135 = buffer %122, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i32>
    %136 = select %121#3[%134, %135] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %137 = select %121#2[%113, %130#2] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i64>
    %138 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_3"} : <>
    %139 = constant %138 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_3", value = true} : <>, <i1>
    %140 = xori %121#1, %139 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %141 = buffer %133, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i1>
    %142 = buffer %140, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i1>
    %143 = andi %142, %141 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %144 = buffer %121#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i1>
    %145 = buffer %143, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i1>
    %146 = ori %144, %145 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %147:4 = fork [4] %146 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %148 = addi %12#2, %28 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %149 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %150 = constant %149 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = -1 : i64} : <>, <i64>
    %151 = addi %130#1, %150 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i64>
    %152 = buffer %130#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i64>
    %153 = buffer %151, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i64>
    %154 = andi %152, %153 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i64>
    %155 = buffer %154, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i64>
    %156:4 = fork [4] %155 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i64>
    %157 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %158 = constant %157 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 0 : i64} : <>, <i64>
    %159 = cmpi eq, %156#3, %158 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i64>
    %160 = buffer %136, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i32>
    %161 = buffer %148, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i32>
    %162 = select %147#3[%160, %161] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %163 = buffer %137, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i64>
    %164 = select %147#2[%163, %156#2] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i64>
    %165 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_2"} : <>
    %166 = constant %165 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_2", value = true} : <>, <i1>
    %167 = xori %147#1, %166 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %168 = buffer %159, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i1>
    %169 = buffer %167, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i1>
    %170 = andi %169, %168 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %171 = buffer %147#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i1>
    %172 = ori %171, %170 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %173 = buffer %172, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i1>
    %174:4 = fork [4] %173 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i1>
    %175 = addi %12#1, %30 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %176 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %177 = constant %176 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = -1 : i64} : <>, <i64>
    %178 = addi %156#1, %177 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i64>
    %179 = buffer %156#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i64>
    %180 = buffer %178, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i64>
    %181 = andi %179, %180 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i64>
    %182 = buffer %181, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i64>
    %183:4 = fork [4] %182 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i64>
    %184 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %185 = constant %184 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 0 : i64} : <>, <i64>
    %186 = cmpi eq, %183#3, %185 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i64>
    %187 = buffer %162, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i32>
    %188 = buffer %175, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i32>
    %189 = select %174#3[%187, %188] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %190 = buffer %164, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i64>
    %191 = select %174#2[%190, %183#2] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i64>
    %192 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %193 = constant %192 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = true} : <>, <i1>
    %194 = xori %174#1, %193 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %195 = andi %194, %186 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %196 = buffer %174#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i1>
    %197 = buffer %195, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i1>
    %198 = ori %196, %197 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %199:4 = fork [4] %198 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %200 = addi %12#0, %32 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %201 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %202 = constant %201 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = -1 : i64} : <>, <i64>
    %203 = addi %183#1, %202 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i64>
    %204 = buffer %183#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i64>
    %205 = buffer %203, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i64>
    %206 = andi %204, %205 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i64>
    %207:2 = fork [2] %206 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i64>
    %208 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %209 = constant %208 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 0 : i64} : <>, <i64>
    %210 = cmpi eq, %207#1, %209 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i64>
    %211 = buffer %200, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i32>
    %212 = select %199#3[%189, %211] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %213 = select %199#2[%191, %207#0] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i64>
    %214 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %215 = constant %214 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %216 = xori %199#1, %215 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %217 = buffer %210, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i1>
    %218 = buffer %216, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i1>
    %219 = andi %218, %217 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %220 = buffer %199#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i1>
    %221 = ori %220, %219 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %222 = buffer %221, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i1>
    %223:3 = fork [3] %222 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i1>
    %224 = buffer %212, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %223#2, %224 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %225 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %trueResult_6, %falseResult_7 = cond_br %223#1, %225 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %226 = buffer %213, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <i64>
    %trueResult_8, %falseResult_9 = cond_br %223#0, %226 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    sink %trueResult_8 {handshake.name = "sink1"} : <i64>
    %227 = mux %index_11 [%8, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %227, %0#1 : <i32>, <>
  }
}

