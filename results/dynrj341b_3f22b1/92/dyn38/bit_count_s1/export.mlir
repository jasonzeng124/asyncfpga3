module {
  handshake.func @bit_count(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i64>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i64} : <>, <i64>
    %4 = cmpi eq, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i64>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer117"} : <i1>
    %6 = buffer %5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 0 : ui32, handshake.name = "buffer118"} : <i1>
    %7:3 = fork [3] %6 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %8 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %7#0, %8 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    %9 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %10 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %7#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %7#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i64>
    sink %trueResult_2 {handshake.name = "sink0"} : <i64>
    %11 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer115"} : <i32>
    %12 = mux %21#0 [%9, %11] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %15:8 = fork [8] %14 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %16 = mux %21#1 [%falseResult_3, %falseResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %19:2 = fork [2] %18 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i64>
    %20 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer116"} : <>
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
    %38 = addi %15#7, %23 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %39 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_7"} : <>
    %40 = constant %39 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_7", value = -1 : i64} : <>, <i64>
    %41 = addi %19#1, %40 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i64>
    %42 = buffer %19#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i64>
    %43 = buffer %41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i64>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i64>
    %45 = andi %42, %44 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i64>
    %46:5 = fork [5] %45 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i64>
    %47 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %48 = constant %47 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 0 : i64} : <>, <i64>
    %49 = cmpi eq, %46#4, %48 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %52:3 = fork [3] %51 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i1>
    %53 = addi %15#6, %25 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %54 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_6"} : <>
    %55 = constant %54 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_6", value = -1 : i64} : <>, <i64>
    %56 = buffer %46#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i64>
    %57 = addi %56, %55 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %58 = buffer %46#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i64>
    %59 = buffer %57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i64>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i64>
    %61 = andi %58, %60 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i64>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i64>
    %63 = buffer %62, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i64>
    %64:4 = fork [4] %63 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i64>
    %65 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %66 = constant %65 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 0 : i64} : <>, <i64>
    %67 = cmpi eq, %64#3, %66 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %68 = buffer %52#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %69 = select %68[%38, %53] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %70 = buffer %64#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i64>
    %71 = select %52#1[%46#1, %70] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %72 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %73 = constant %72 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 0 : i64} : <>, <i64>
    %74 = cmpi ne, %46#0, %73 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i64>
    %75 = buffer %67, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i1>
    %76 = buffer %75, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i1>
    %77 = buffer %74, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i1>
    %78 = buffer %77, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i1>
    %79 = andi %78, %76 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %80 = ori %52#0, %79 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %81 = buffer %80, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i1>
    %82 = buffer %81, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i1>
    %83:4 = fork [4] %82 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i1>
    %84 = addi %15#5, %27 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %85 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %86 = constant %85 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = -1 : i64} : <>, <i64>
    %87 = addi %64#1, %86 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %88 = buffer %64#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i64>
    %89 = buffer %87, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i64>
    %90 = buffer %89, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i64>
    %91 = andi %88, %90 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i64>
    %92 = buffer %91, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i64>
    %93 = buffer %92, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i64>
    %94:4 = fork [4] %93 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i64>
    %95 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %96 = constant %95 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 0 : i64} : <>, <i64>
    %97 = cmpi eq, %94#3, %96 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i64>
    %98 = buffer %69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i32>
    %99 = buffer %98, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i32>
    %100 = buffer %83#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i1>
    %101 = select %100[%99, %84] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %102 = buffer %71, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i64>
    %103 = buffer %102, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i64>
    %104 = select %83#2[%103, %94#2] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %105 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_5"} : <>
    %106 = constant %105 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_5", value = true} : <>, <i1>
    %107 = xori %83#1, %106 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %108 = buffer %97, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i1>
    %109 = buffer %107, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i1>
    %110 = andi %109, %108 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %111 = buffer %83#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i1>
    %112 = buffer %110, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i1>
    %113 = buffer %112, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i1>
    %114 = ori %111, %113 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %115:4 = fork [4] %114 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %116 = addi %15#4, %29 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %117 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %118 = constant %117 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = -1 : i64} : <>, <i64>
    %119 = addi %94#1, %118 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i64>
    %120 = buffer %94#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i64>
    %121 = buffer %119, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i64>
    %122 = andi %120, %121 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i64>
    %123 = buffer %122, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i64>
    %124:4 = fork [4] %123 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %125 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %126 = constant %125 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 0 : i64} : <>, <i64>
    %127 = cmpi eq, %124#3, %126 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %128 = buffer %101, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i32>
    %129 = buffer %128, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i32>
    %130 = buffer %115#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i1>
    %131 = select %130[%129, %116] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %132 = select %115#2[%104, %124#2] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i64>
    %133 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_4"} : <>
    %134 = constant %133 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_4", value = true} : <>, <i1>
    %135 = xori %115#1, %134 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %136 = buffer %127, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i1>
    %137 = buffer %135, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i1>
    %138 = buffer %137, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i1>
    %139 = andi %138, %136 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %140 = buffer %115#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i1>
    %141 = buffer %139, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i1>
    %142 = ori %140, %141 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %143 = buffer %142, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i1>
    %144 = buffer %143, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i1>
    %145:4 = fork [4] %144 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i1>
    %146 = addi %15#3, %31 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %147 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %148 = constant %147 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = -1 : i64} : <>, <i64>
    %149 = buffer %124#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i64>
    %150 = addi %149, %148 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i64>
    %151 = buffer %124#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i64>
    %152 = buffer %150, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i64>
    %153 = andi %151, %152 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i64>
    %154 = buffer %153, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i64>
    %155 = buffer %154, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <i64>
    %156:4 = fork [4] %155 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %157 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %158 = constant %157 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 0 : i64} : <>, <i64>
    %159 = cmpi eq, %156#3, %158 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i64>
    %160 = buffer %131, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i32>
    %161 = buffer %160, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i32>
    %162 = buffer %145#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i1>
    %163 = buffer %146, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i32>
    %164 = buffer %163, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i32>
    %165 = select %162[%161, %164] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %166 = buffer %132, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i64>
    %167 = buffer %166, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i64>
    %168 = buffer %156#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i64>
    %169 = select %145#2[%167, %168] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i64>
    %170 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_3"} : <>
    %171 = constant %170 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_3", value = true} : <>, <i1>
    %172 = xori %145#1, %171 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %173 = buffer %159, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i1>
    %174 = buffer %173, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer68"} : <i1>
    %175 = andi %172, %174 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %176 = buffer %145#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i1>
    %177 = buffer %175, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer69"} : <i1>
    %178 = buffer %177, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer70"} : <i1>
    %179 = ori %176, %178 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %180:4 = fork [4] %179 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %181 = addi %15#2, %33 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %182 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %183 = constant %182 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = -1 : i64} : <>, <i64>
    %184 = addi %156#1, %183 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i64>
    %185 = buffer %156#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <i64>
    %186 = buffer %184, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer74"} : <i64>
    %187 = andi %185, %186 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i64>
    %188 = buffer %187, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer75"} : <i64>
    %189 = buffer %188, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer76"} : <i64>
    %190:4 = fork [4] %189 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i64>
    %191 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %192 = constant %191 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 0 : i64} : <>, <i64>
    %193 = cmpi eq, %190#3, %192 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i64>
    %194 = buffer %180#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer73"} : <i1>
    %195 = select %194[%165, %181] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %196 = select %180#2[%169, %190#2] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i64>
    %197 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_2"} : <>
    %198 = constant %197 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_2", value = true} : <>, <i1>
    %199 = xori %180#1, %198 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %200 = buffer %193, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer78"} : <i1>
    %201 = buffer %200, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer79"} : <i1>
    %202 = buffer %199, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer84"} : <i1>
    %203 = buffer %202, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer85"} : <i1>
    %204 = andi %203, %201 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %205 = buffer %180#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer71"} : <i1>
    %206 = buffer %205, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer72"} : <i1>
    %207 = ori %206, %204 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %208 = buffer %207, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer86"} : <i1>
    %209 = buffer %208, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer87"} : <i1>
    %210:4 = fork [4] %209 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i1>
    %211 = addi %15#1, %35 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %212 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %213 = constant %212 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = -1 : i64} : <>, <i64>
    %214 = addi %190#1, %213 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i64>
    %215 = buffer %190#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer77"} : <i64>
    %216 = buffer %214, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer90"} : <i64>
    %217 = andi %215, %216 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i64>
    %218 = buffer %217, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer91"} : <i64>
    %219 = buffer %218, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer92"} : <i64>
    %220:4 = fork [4] %219 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i64>
    %221 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %222 = constant %221 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 0 : i64} : <>, <i64>
    %223 = cmpi eq, %220#3, %222 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i64>
    %224 = buffer %195, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer80"} : <i32>
    %225 = buffer %224, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer81"} : <i32>
    %226 = buffer %210#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer89"} : <i1>
    %227 = select %226[%225, %211] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %228 = buffer %196, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer82"} : <i64>
    %229 = buffer %228, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer83"} : <i64>
    %230 = select %210#2[%229, %220#2] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i64>
    %231 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %232 = constant %231 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = true} : <>, <i1>
    %233 = xori %210#1, %232 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %234 = buffer %223, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer94"} : <i1>
    %235 = buffer %233, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer97"} : <i1>
    %236 = andi %235, %234 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %237 = buffer %210#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer88"} : <i1>
    %238 = buffer %236, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer98"} : <i1>
    %239 = buffer %238, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer99"} : <i1>
    %240 = ori %237, %239 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %241:4 = fork [4] %240 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %242 = addi %15#0, %37 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %243 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %244 = constant %243 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = -1 : i64} : <>, <i64>
    %245 = addi %220#1, %244 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i64>
    %246 = buffer %220#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer93"} : <i64>
    %247 = buffer %245, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer102"} : <i64>
    %248 = buffer %247, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer103"} : <i64>
    %249 = andi %246, %248 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i64>
    %250:2 = fork [2] %249 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i64>
    %251 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %252 = constant %251 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 0 : i64} : <>, <i64>
    %253 = cmpi eq, %250#1, %252 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i64>
    %254 = buffer %227, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer95"} : <i32>
    %255 = buffer %254, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer96"} : <i32>
    %256 = select %241#3[%255, %242] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %257 = select %241#2[%230, %250#0] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i64>
    %258 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %259 = constant %258 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %260 = xori %241#1, %259 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %261 = buffer %253, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer104"} : <i1>
    %262 = buffer %261, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer105"} : <i1>
    %263 = buffer %260, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer110"} : <i1>
    %264 = buffer %263, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer111"} : <i1>
    %265 = andi %264, %262 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %266 = buffer %241#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer100"} : <i1>
    %267 = buffer %266, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer101"} : <i1>
    %268 = buffer %265, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer112"} : <i1>
    %269 = ori %267, %268 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %270 = buffer %269, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer113"} : <i1>
    %271:3 = fork [3] %270 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i1>
    %272 = buffer %256, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer106"} : <i32>
    %273 = buffer %272, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer107"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %271#2, %273 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %274 = buffer %result, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %trueResult_6, %falseResult_7 = cond_br %271#1, %274 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %275 = buffer %257, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer108"} : <i64>
    %276 = buffer %275, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer109"} : <i64>
    %277 = buffer %271#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer114"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %277, %276 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    sink %trueResult_8 {handshake.name = "sink1"} : <i64>
    %278 = buffer %10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer119"} : <i32>
    %279 = buffer %index_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer120"} : <i1>
    %280 = mux %279 [%278, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %280, %0#1 : <i32>, <>
  }
}

