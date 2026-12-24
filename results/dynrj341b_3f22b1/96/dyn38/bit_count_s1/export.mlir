module {
  handshake.func @bit_count(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i64>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i64} : <>, <i64>
    %4 = cmpi eq, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i64>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer85"} : <i1>
    %6:3 = fork [3] %5 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %7 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %6#0, %7 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    %8 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %9 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %6#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %6#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i64>
    sink %trueResult_2 {handshake.name = "sink0"} : <i64>
    %10 = buffer %21#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i1>
    %11 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer79"} : <i32>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer80"} : <i32>
    %13 = mux %10 [%8, %12] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %14:8 = fork [8] %13 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %15 = buffer %falseResult_9, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer83"} : <i64>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer84"} : <i64>
    %17 = mux %21#1 [%falseResult_3, %16] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %18:2 = fork [2] %17 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i64>
    %19 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer81"} : <>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer82"} : <>
    %result, %index = control_merge [%falseResult_1, %20]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %21:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %23 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %25 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 2 : i32} : <>, <i32>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %27 = constant %26 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = 3 : i32} : <>, <i32>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %29 = constant %28 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 4 : i32} : <>, <i32>
    %30 = source {handshake.bb = 1 : ui32, handshake.name = "source8"} : <>
    %31 = constant %30 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = 5 : i32} : <>, <i32>
    %32 = source {handshake.bb = 1 : ui32, handshake.name = "source9"} : <>
    %33 = constant %32 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = 6 : i32} : <>, <i32>
    %34 = source {handshake.bb = 1 : ui32, handshake.name = "source10"} : <>
    %35 = constant %34 {handshake.bb = 1 : ui32, handshake.name = "constant21", value = 7 : i32} : <>, <i32>
    %36 = source {handshake.bb = 1 : ui32, handshake.name = "source11"} : <>
    %37 = constant %36 {handshake.bb = 1 : ui32, handshake.name = "constant22", value = 8 : i32} : <>, <i32>
    %38 = addi %14#7, %23 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %39 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_7"} : <>
    %40 = constant %39 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_7", value = -1 : i64} : <>, <i64>
    %41 = addi %18#1, %40 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i64>
    %42 = buffer %18#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
    %43 = buffer %41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i64>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i64>
    %45 = andi %42, %44 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i64>
    %46:5 = fork [5] %45 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i64>
    %47 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %48 = constant %47 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 0 : i64} : <>, <i64>
    %49 = cmpi eq, %46#4, %48 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i1>
    %52:3 = fork [3] %51 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i1>
    %53 = addi %14#6, %25 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %54 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_6"} : <>
    %55 = constant %54 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_6", value = -1 : i64} : <>, <i64>
    %56 = addi %46#3, %55 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %57 = buffer %46#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i64>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i64>
    %59 = buffer %56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i64>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i64>
    %61 = andi %58, %60 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i64>
    %62:4 = fork [4] %61 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i64>
    %63 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %64 = constant %63 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 0 : i64} : <>, <i64>
    %65 = cmpi eq, %62#3, %64 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %66 = select %52#2[%38, %53] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %67 = buffer %46#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i64>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i64>
    %69 = select %52#1[%68, %62#2] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %70 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %71 = constant %70 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 0 : i64} : <>, <i64>
    %72 = buffer %46#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i64>
    %73 = cmpi ne, %72, %71 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i64>
    %74 = buffer %73, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i1>
    %75 = buffer %74, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i1>
    %76 = andi %75, %65 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %77 = ori %52#0, %76 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %78 = buffer %77, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i1>
    %79 = buffer %78, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i1>
    %80:4 = fork [4] %79 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i1>
    %81 = addi %14#5, %27 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %82 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %83 = constant %82 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = -1 : i64} : <>, <i64>
    %84 = addi %62#1, %83 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %85 = andi %62#0, %84 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i64>
    %86 = buffer %85, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i64>
    %87 = buffer %86, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i64>
    %88:4 = fork [4] %87 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i64>
    %89 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %90 = constant %89 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 0 : i64} : <>, <i64>
    %91 = cmpi eq, %88#3, %90 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i64>
    %92 = buffer %66, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i32>
    %93 = buffer %92, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i32>
    %94 = buffer %81, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i32>
    %95 = select %80#3[%93, %94] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %96 = select %80#2[%69, %88#2] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %97 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_5"} : <>
    %98 = constant %97 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_5", value = true} : <>, <i1>
    %99 = xori %80#1, %98 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %100 = buffer %91, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i1>
    %101 = buffer %100, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i1>
    %102 = andi %99, %101 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %103 = ori %80#0, %102 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %104 = buffer %103, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i1>
    %105 = buffer %104, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i1>
    %106:4 = fork [4] %105 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %107 = buffer %14#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %108 = addi %107, %29 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %109 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %110 = constant %109 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = -1 : i64} : <>, <i64>
    %111 = addi %88#1, %110 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i64>
    %112 = buffer %88#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i64>
    %113 = buffer %112, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i64>
    %114 = buffer %111, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i64>
    %115 = buffer %114, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i64>
    %116 = andi %113, %115 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i64>
    %117:4 = fork [4] %116 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %118 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %119 = constant %118 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 0 : i64} : <>, <i64>
    %120 = cmpi eq, %117#3, %119 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %121 = select %106#3[%95, %108] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %122 = buffer %106#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i1>
    %123 = select %122[%96, %117#2] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i64>
    %124 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_4"} : <>
    %125 = constant %124 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_4", value = true} : <>, <i1>
    %126 = xori %106#1, %125 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %127 = buffer %120, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i1>
    %128 = andi %126, %127 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %129 = ori %106#0, %128 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %130 = buffer %129, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i1>
    %131 = buffer %130, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i1>
    %132:4 = fork [4] %131 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i1>
    %133 = buffer %14#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %134 = addi %133, %31 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %135 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %136 = constant %135 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = -1 : i64} : <>, <i64>
    %137 = addi %117#1, %136 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i64>
    %138 = buffer %117#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i64>
    %139 = buffer %137, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i64>
    %140 = buffer %139, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i64>
    %141 = andi %138, %140 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i64>
    %142:4 = fork [4] %141 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %143 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %144 = constant %143 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 0 : i64} : <>, <i64>
    %145 = cmpi eq, %142#3, %144 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i64>
    %146 = buffer %121, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i32>
    %147 = buffer %146, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i32>
    %148 = select %132#3[%147, %134] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %149 = buffer %123, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i64>
    %150 = buffer %149, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i64>
    %151 = select %132#2[%150, %142#2] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i64>
    %152 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_3"} : <>
    %153 = constant %152 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_3", value = true} : <>, <i1>
    %154 = xori %132#1, %153 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %155 = andi %154, %145 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %156 = ori %132#0, %155 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %157 = buffer %156, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i1>
    %158 = buffer %157, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i1>
    %159:4 = fork [4] %158 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %160 = addi %14#2, %33 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %161 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %162 = constant %161 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = -1 : i64} : <>, <i64>
    %163 = addi %142#1, %162 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i64>
    %164 = andi %142#0, %163 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i64>
    %165:4 = fork [4] %164 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i64>
    %166 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %167 = constant %166 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 0 : i64} : <>, <i64>
    %168 = buffer %165#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i64>
    %169 = cmpi eq, %168, %167 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i64>
    %170 = buffer %148, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i32>
    %171 = buffer %170, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i32>
    %172 = buffer %160, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i32>
    %173 = select %159#3[%171, %172] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %174 = buffer %165#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i64>
    %175 = buffer %174, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i64>
    %176 = select %159#2[%151, %175] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i64>
    %177 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_2"} : <>
    %178 = constant %177 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_2", value = true} : <>, <i1>
    %179 = xori %159#1, %178 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %180 = buffer %169, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i1>
    %181 = andi %179, %180 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %182 = ori %159#0, %181 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %183 = buffer %182, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i1>
    %184 = buffer %183, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i1>
    %185:4 = fork [4] %184 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i1>
    %186 = addi %14#1, %35 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %187 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %188 = constant %187 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = -1 : i64} : <>, <i64>
    %189 = buffer %165#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i64>
    %190 = buffer %189, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i64>
    %191 = addi %190, %188 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i64>
    %192 = buffer %165#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i64>
    %193 = buffer %192, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i64>
    %194 = andi %193, %191 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i64>
    %195:4 = fork [4] %194 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i64>
    %196 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %197 = constant %196 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 0 : i64} : <>, <i64>
    %198 = cmpi eq, %195#3, %197 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i64>
    %199 = buffer %186, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i32>
    %200 = select %185#3[%173, %199] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %201 = buffer %195#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <i64>
    %202 = select %185#2[%176, %201] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i64>
    %203 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %204 = constant %203 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = true} : <>, <i1>
    %205 = xori %185#1, %204 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %206 = buffer %198, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <i1>
    %207 = buffer %206, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i1>
    %208 = andi %205, %207 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %209 = ori %185#0, %208 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %210:4 = fork [4] %209 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %211 = addi %14#0, %37 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %212 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %213 = constant %212 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = -1 : i64} : <>, <i64>
    %214 = buffer %195#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i64>
    %215 = buffer %214, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i64>
    %216 = addi %215, %213 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i64>
    %217 = buffer %195#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i64>
    %218 = buffer %217, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i64>
    %219 = andi %218, %216 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i64>
    %220:2 = fork [2] %219 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i64>
    %221 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %222 = constant %221 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 0 : i64} : <>, <i64>
    %223 = cmpi eq, %220#1, %222 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i64>
    %224 = buffer %211, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer71"} : <i32>
    %225 = select %210#3[%200, %224] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %226 = buffer %202, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i64>
    %227 = buffer %226, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer68"} : <i64>
    %228 = buffer %210#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer70"} : <i1>
    %229 = buffer %220#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer72"} : <i64>
    %230 = select %228[%227, %229] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i64>
    %231 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %232 = constant %231 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %233 = xori %210#1, %232 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %234 = buffer %223, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer73"} : <i1>
    %235 = buffer %233, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer75"} : <i1>
    %236 = andi %235, %234 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %237 = buffer %210#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer69"} : <i1>
    %238 = buffer %236, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer76"} : <i1>
    %239 = ori %237, %238 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %240 = buffer %239, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer77"} : <i1>
    %241:3 = fork [3] %240 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i1>
    %242 = buffer %225, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer74"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %241#2, %242 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %243 = buffer %result, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <>
    %trueResult_6, %falseResult_7 = cond_br %241#1, %243 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %244 = buffer %241#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer78"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %244, %230 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    sink %trueResult_8 {handshake.name = "sink1"} : <i64>
    %245 = mux %index_11 [%9, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %245, %0#1 : <i32>, <>
  }
}

