module {
  handshake.func @bit_count(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i64>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i64} : <>, <i64>
    %4 = cmpi eq, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i64>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer122"} : <i1>
    %6 = buffer %5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 0 : ui32, handshake.name = "buffer123"} : <i1>
    %7:3 = fork [3] %6 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %8 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %7#0, %8 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    %9 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %10 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %7#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %7#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i64>
    sink %trueResult_2 {handshake.name = "sink0"} : <i64>
    %11 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer116"} : <i32>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer117"} : <i32>
    %13 = mux %25#0 [%9, %12] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %16:8 = fork [8] %15 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %17 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer120"} : <i64>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer121"} : <i64>
    %19 = mux %25#1 [%falseResult_3, %18] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %22:2 = fork [2] %21 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i64>
    %23 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer118"} : <>
    %24 = buffer %23, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer119"} : <>
    %result, %index = control_merge [%falseResult_1, %24]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %25:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %27 = constant %26 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %29 = constant %28 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 2 : i32} : <>, <i32>
    %30 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %31 = constant %30 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = 3 : i32} : <>, <i32>
    %32 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %33 = constant %32 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 4 : i32} : <>, <i32>
    %34 = source {handshake.bb = 1 : ui32, handshake.name = "source8"} : <>
    %35 = constant %34 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = 5 : i32} : <>, <i32>
    %36 = source {handshake.bb = 1 : ui32, handshake.name = "source9"} : <>
    %37 = constant %36 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = 6 : i32} : <>, <i32>
    %38 = source {handshake.bb = 1 : ui32, handshake.name = "source10"} : <>
    %39 = constant %38 {handshake.bb = 1 : ui32, handshake.name = "constant21", value = 7 : i32} : <>, <i32>
    %40 = source {handshake.bb = 1 : ui32, handshake.name = "source11"} : <>
    %41 = constant %40 {handshake.bb = 1 : ui32, handshake.name = "constant22", value = 8 : i32} : <>, <i32>
    %42 = addi %16#7, %27 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %43 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_7"} : <>
    %44 = constant %43 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_7", value = -1 : i64} : <>, <i64>
    %45 = addi %22#1, %44 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i64>
    %46 = buffer %22#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i64>
    %47 = buffer %45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i64>
    %48 = andi %46, %47 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i64>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i64>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i64>
    %51:5 = fork [5] %50 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i64>
    %52 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %53 = constant %52 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 0 : i64} : <>, <i64>
    %54 = cmpi eq, %51#4, %53 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %57:3 = fork [3] %56 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i1>
    %58 = addi %16#6, %29 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %59 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_6"} : <>
    %60 = constant %59 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_6", value = -1 : i64} : <>, <i64>
    %61 = addi %51#3, %60 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %62 = buffer %51#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i64>
    %63 = buffer %61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i64>
    %64 = andi %62, %63 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i64>
    %65 = buffer %64, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i64>
    %66 = buffer %65, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i64>
    %67:4 = fork [4] %66 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i64>
    %68 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %69 = constant %68 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 0 : i64} : <>, <i64>
    %70 = cmpi eq, %67#3, %69 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %71 = buffer %42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %72 = buffer %58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i32>
    %73 = select %57#2[%71, %72] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %74 = select %57#1[%51#1, %67#2] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %75 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %76 = constant %75 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 0 : i64} : <>, <i64>
    %77 = cmpi ne, %51#0, %76 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i64>
    %78 = buffer %70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i1>
    %79 = buffer %78, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i1>
    %80 = buffer %77, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i1>
    %81 = buffer %80, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i1>
    %82 = andi %81, %79 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %83 = buffer %57#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i1>
    %84 = ori %83, %82 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %85 = buffer %84, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i1>
    %86 = buffer %85, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i1>
    %87:4 = fork [4] %86 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i1>
    %88 = addi %16#5, %31 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %89 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %90 = constant %89 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = -1 : i64} : <>, <i64>
    %91 = addi %67#1, %90 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %92 = buffer %67#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i64>
    %93 = buffer %91, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i64>
    %94 = andi %92, %93 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i64>
    %95 = buffer %94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i64>
    %96 = buffer %95, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i64>
    %97:4 = fork [4] %96 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i64>
    %98 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %99 = constant %98 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 0 : i64} : <>, <i64>
    %100 = cmpi eq, %97#3, %99 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i64>
    %101 = buffer %73, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i32>
    %102 = buffer %101, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i32>
    %103 = buffer %88, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i32>
    %104 = buffer %103, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i32>
    %105 = select %87#3[%102, %104] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %106 = select %87#2[%74, %97#2] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %107 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_5"} : <>
    %108 = constant %107 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_5", value = true} : <>, <i1>
    %109 = xori %87#1, %108 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %110 = buffer %100, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i1>
    %111 = buffer %110, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i1>
    %112 = buffer %109, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i1>
    %113 = buffer %112, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i1>
    %114 = andi %113, %111 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %115 = buffer %87#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i1>
    %116 = ori %115, %114 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %117 = buffer %116, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i1>
    %118 = buffer %117, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i1>
    %119:4 = fork [4] %118 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %120 = addi %16#4, %33 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %121 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %122 = constant %121 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = -1 : i64} : <>, <i64>
    %123 = addi %97#1, %122 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i64>
    %124 = buffer %97#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i64>
    %125 = buffer %123, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i64>
    %126 = andi %124, %125 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i64>
    %127 = buffer %126, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i64>
    %128 = buffer %127, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i64>
    %129:4 = fork [4] %128 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %130 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %131 = constant %130 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 0 : i64} : <>, <i64>
    %132 = cmpi eq, %129#3, %131 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %133 = buffer %120, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i32>
    %134 = select %119#3[%105, %133] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %135 = buffer %106, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i64>
    %136 = buffer %135, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i64>
    %137 = select %119#2[%136, %129#2] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i64>
    %138 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_4"} : <>
    %139 = constant %138 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_4", value = true} : <>, <i1>
    %140 = xori %119#1, %139 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %141 = buffer %132, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i1>
    %142 = buffer %141, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i1>
    %143 = buffer %140, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i1>
    %144 = buffer %143, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i1>
    %145 = andi %144, %142 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %146 = buffer %119#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i1>
    %147 = ori %146, %145 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %148 = buffer %147, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i1>
    %149 = buffer %148, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i1>
    %150:4 = fork [4] %149 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i1>
    %151 = addi %16#3, %35 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %152 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %153 = constant %152 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = -1 : i64} : <>, <i64>
    %154 = addi %129#1, %153 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i64>
    %155 = buffer %129#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i64>
    %156 = buffer %154, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i64>
    %157 = andi %155, %156 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i64>
    %158 = buffer %157, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i64>
    %159 = buffer %158, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i64>
    %160:4 = fork [4] %159 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %161 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %162 = constant %161 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 0 : i64} : <>, <i64>
    %163 = cmpi eq, %160#3, %162 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i64>
    %164 = buffer %134, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i32>
    %165 = buffer %164, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i32>
    %166 = buffer %151, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i32>
    %167 = buffer %166, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i32>
    %168 = select %150#3[%165, %167] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %169 = select %150#2[%137, %160#2] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i64>
    %170 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_3"} : <>
    %171 = constant %170 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_3", value = true} : <>, <i1>
    %172 = xori %150#1, %171 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %173 = buffer %163, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i1>
    %174 = buffer %173, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <i1>
    %175 = buffer %172, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i1>
    %176 = buffer %175, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer68"} : <i1>
    %177 = andi %176, %174 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %178 = buffer %150#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i1>
    %179 = ori %178, %177 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %180 = buffer %179, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer69"} : <i1>
    %181 = buffer %180, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer70"} : <i1>
    %182:4 = fork [4] %181 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %183 = addi %16#2, %37 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %184 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %185 = constant %184 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = -1 : i64} : <>, <i64>
    %186 = addi %160#1, %185 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i64>
    %187 = buffer %160#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i64>
    %188 = buffer %186, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer74"} : <i64>
    %189 = andi %187, %188 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i64>
    %190 = buffer %189, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer75"} : <i64>
    %191 = buffer %190, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer76"} : <i64>
    %192:4 = fork [4] %191 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i64>
    %193 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %194 = constant %193 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 0 : i64} : <>, <i64>
    %195 = cmpi eq, %192#3, %194 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i64>
    %196 = buffer %183, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer73"} : <i32>
    %197 = select %182#3[%168, %196] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %198 = buffer %169, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <i64>
    %199 = buffer %198, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i64>
    %200 = select %182#2[%199, %192#2] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i64>
    %201 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_2"} : <>
    %202 = constant %201 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_2", value = true} : <>, <i1>
    %203 = buffer %182#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer72"} : <i1>
    %204 = xori %203, %202 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %205 = buffer %195, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer78"} : <i1>
    %206 = buffer %205, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer79"} : <i1>
    %207 = andi %204, %206 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %208 = buffer %182#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer71"} : <i1>
    %209 = buffer %207, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer82"} : <i1>
    %210 = buffer %209, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer83"} : <i1>
    %211 = ori %208, %210 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %212 = buffer %211, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer84"} : <i1>
    %213 = buffer %212, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer85"} : <i1>
    %214:4 = fork [4] %213 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i1>
    %215 = addi %16#1, %39 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %216 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %217 = constant %216 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = -1 : i64} : <>, <i64>
    %218 = addi %192#1, %217 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i64>
    %219 = buffer %192#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer77"} : <i64>
    %220 = buffer %218, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer89"} : <i64>
    %221 = andi %219, %220 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i64>
    %222 = buffer %221, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer90"} : <i64>
    %223 = buffer %222, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer91"} : <i64>
    %224:4 = fork [4] %223 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i64>
    %225 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %226 = constant %225 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 0 : i64} : <>, <i64>
    %227 = cmpi eq, %224#3, %226 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i64>
    %228 = buffer %197, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer80"} : <i32>
    %229 = buffer %228, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer81"} : <i32>
    %230 = buffer %215, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer87"} : <i32>
    %231 = buffer %230, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer88"} : <i32>
    %232 = select %214#3[%229, %231] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %233 = buffer %224#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer93"} : <i64>
    %234 = select %214#2[%200, %233] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i64>
    %235 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %236 = constant %235 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = true} : <>, <i1>
    %237 = xori %214#1, %236 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %238 = buffer %227, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer94"} : <i1>
    %239 = buffer %238, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer95"} : <i1>
    %240 = andi %237, %239 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %241 = buffer %214#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer86"} : <i1>
    %242 = buffer %240, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer98"} : <i1>
    %243 = buffer %242, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer99"} : <i1>
    %244 = ori %241, %243 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %245:4 = fork [4] %244 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %246 = addi %16#0, %41 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %247 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %248 = constant %247 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = -1 : i64} : <>, <i64>
    %249 = addi %224#1, %248 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i64>
    %250 = buffer %224#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer92"} : <i64>
    %251 = buffer %249, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer103"} : <i64>
    %252 = andi %250, %251 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i64>
    %253:2 = fork [2] %252 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i64>
    %254 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %255 = constant %254 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 0 : i64} : <>, <i64>
    %256 = buffer %253#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer105"} : <i64>
    %257 = buffer %256, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer106"} : <i64>
    %258 = cmpi eq, %257, %255 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i64>
    %259 = buffer %246, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer102"} : <i32>
    %260 = select %245#3[%232, %259] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %261 = buffer %234, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer96"} : <i64>
    %262 = buffer %261, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer97"} : <i64>
    %263 = buffer %253#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer104"} : <i64>
    %264 = select %245#2[%262, %263] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i64>
    %265 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %266 = constant %265 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %267 = xori %245#1, %266 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %268 = buffer %258, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer107"} : <i1>
    %269 = buffer %267, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer112"} : <i1>
    %270 = buffer %269, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer113"} : <i1>
    %271 = andi %270, %268 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %272 = buffer %245#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer100"} : <i1>
    %273 = buffer %272, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer101"} : <i1>
    %274 = buffer %271, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer114"} : <i1>
    %275 = buffer %274, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer115"} : <i1>
    %276 = ori %273, %275 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %277:3 = fork [3] %276 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i1>
    %278 = buffer %260, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer108"} : <i32>
    %279 = buffer %278, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer109"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %277#2, %279 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %280 = buffer %result, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %trueResult_6, %falseResult_7 = cond_br %277#1, %280 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %281 = buffer %264, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer110"} : <i64>
    %282 = buffer %281, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer111"} : <i64>
    %trueResult_8, %falseResult_9 = cond_br %277#0, %282 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    sink %trueResult_8 {handshake.name = "sink1"} : <i64>
    %283 = buffer %10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer124"} : <i32>
    %284 = buffer %index_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer125"} : <i1>
    %285 = mux %284 [%283, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %285, %0#1 : <i32>, <>
  }
}

