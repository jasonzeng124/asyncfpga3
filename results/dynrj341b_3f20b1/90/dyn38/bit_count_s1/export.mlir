module {
  handshake.func @bit_count(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.052631578999999998 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i64>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i64} : <>, <i64>
    %4 = cmpi eq, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i64>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer0"} : <i1>
    %6:3 = fork [3] %5 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %7 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %6#0, %7 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    %8 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %9 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %6#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %6#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i64>
    sink %trueResult_2 {handshake.name = "sink0"} : <i64>
    %10 = mux %18#0 [%8, %falseResult_5] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %13:8 = fork [8] %12 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %14 = mux %18#1 [%falseResult_3, %falseResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i64>
    %17:2 = fork [2] %16 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i64>
    %result, %index = control_merge [%falseResult_1, %falseResult_7]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %18:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %20 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %22 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 2 : i32} : <>, <i32>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %24 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = 3 : i32} : <>, <i32>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %26 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 4 : i32} : <>, <i32>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source8"} : <>
    %28 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = 5 : i32} : <>, <i32>
    %29 = source {handshake.bb = 1 : ui32, handshake.name = "source9"} : <>
    %30 = constant %29 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = 6 : i32} : <>, <i32>
    %31 = source {handshake.bb = 1 : ui32, handshake.name = "source10"} : <>
    %32 = constant %31 {handshake.bb = 1 : ui32, handshake.name = "constant21", value = 7 : i32} : <>, <i32>
    %33 = source {handshake.bb = 1 : ui32, handshake.name = "source11"} : <>
    %34 = constant %33 {handshake.bb = 1 : ui32, handshake.name = "constant22", value = 8 : i32} : <>, <i32>
    %35 = addi %13#7, %20 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %36 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_7"} : <>
    %37 = constant %36 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_7", value = -1 : i64} : <>, <i64>
    %38 = addi %17#1, %37 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i64>
    %39 = buffer %17#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i64>
    %40 = buffer %38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i64>
    %41 = andi %39, %40 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i64>
    %42 = buffer %41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i64>
    %43:5 = fork [5] %42 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i64>
    %44 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %45 = constant %44 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 0 : i64} : <>, <i64>
    %46 = cmpi eq, %43#4, %45 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %48:3 = fork [3] %47 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i1>
    %49 = addi %13#6, %22 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %50 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_6"} : <>
    %51 = constant %50 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_6", value = -1 : i64} : <>, <i64>
    %52 = addi %43#3, %51 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %53 = buffer %43#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i64>
    %54 = buffer %52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i64>
    %55 = andi %53, %54 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i64>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i64>
    %57:4 = fork [4] %56 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i64>
    %58 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %59 = constant %58 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 0 : i64} : <>, <i64>
    %60 = cmpi eq, %57#3, %59 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %61 = buffer %35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %62 = buffer %49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i32>
    %63 = select %48#2[%61, %62] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %64 = buffer %57#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i64>
    %65 = select %48#1[%43#1, %64] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %66 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %67 = constant %66 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 0 : i64} : <>, <i64>
    %68 = cmpi ne, %43#0, %67 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i64>
    %69 = buffer %60, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i1>
    %70 = buffer %68, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i1>
    %71 = andi %70, %69 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %72 = buffer %71, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i1>
    %73 = ori %48#0, %72 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %74:4 = fork [4] %73 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i1>
    %75 = addi %13#5, %24 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %76 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %77 = constant %76 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = -1 : i64} : <>, <i64>
    %78 = addi %57#1, %77 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %79 = buffer %57#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i64>
    %80 = buffer %78, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i64>
    %81 = andi %79, %80 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i64>
    %82 = buffer %81, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i64>
    %83:4 = fork [4] %82 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i64>
    %84 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %85 = constant %84 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 0 : i64} : <>, <i64>
    %86 = cmpi eq, %83#3, %85 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i64>
    %87 = buffer %75, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i32>
    %88 = select %74#3[%63, %87] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %89 = select %74#2[%65, %83#2] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %90 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_5"} : <>
    %91 = constant %90 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_5", value = true} : <>, <i1>
    %92 = xori %74#1, %91 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %93 = buffer %86, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i1>
    %94 = buffer %92, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i1>
    %95 = andi %94, %93 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %96 = buffer %74#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i1>
    %97 = ori %96, %95 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %98 = buffer %97, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i1>
    %99:4 = fork [4] %98 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %100 = addi %13#4, %26 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %101 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %102 = constant %101 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = -1 : i64} : <>, <i64>
    %103 = addi %83#1, %102 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i64>
    %104 = buffer %83#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i64>
    %105 = buffer %103, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i64>
    %106 = andi %104, %105 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i64>
    %107:4 = fork [4] %106 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %108 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %109 = constant %108 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 0 : i64} : <>, <i64>
    %110 = buffer %107#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i64>
    %111 = cmpi eq, %110, %109 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %112 = buffer %88, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i32>
    %113 = buffer %100, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i32>
    %114 = select %99#3[%112, %113] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %115 = buffer %89, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i64>
    %116 = buffer %107#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i64>
    %117 = select %99#2[%115, %116] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i64>
    %118 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_4"} : <>
    %119 = constant %118 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_4", value = true} : <>, <i1>
    %120 = xori %99#1, %119 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %121 = buffer %111, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i1>
    %122 = andi %120, %121 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %123 = buffer %99#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i1>
    %124 = buffer %122, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i1>
    %125 = ori %123, %124 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %126:4 = fork [4] %125 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i1>
    %127 = addi %13#3, %28 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %128 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %129 = constant %128 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = -1 : i64} : <>, <i64>
    %130 = buffer %107#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i64>
    %131 = addi %130, %129 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i64>
    %132 = buffer %107#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i64>
    %133 = buffer %131, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i64>
    %134 = andi %132, %133 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i64>
    %135 = buffer %134, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i64>
    %136:4 = fork [4] %135 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %137 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %138 = constant %137 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 0 : i64} : <>, <i64>
    %139 = cmpi eq, %136#3, %138 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i64>
    %140 = buffer %127, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i32>
    %141 = select %126#3[%114, %140] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %142 = select %126#2[%117, %136#2] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i64>
    %143 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_3"} : <>
    %144 = constant %143 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_3", value = true} : <>, <i1>
    %145 = xori %126#1, %144 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %146 = buffer %139, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i1>
    %147 = buffer %145, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i1>
    %148 = andi %147, %146 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %149 = buffer %126#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i1>
    %150 = ori %149, %148 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %151 = buffer %150, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i1>
    %152:4 = fork [4] %151 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %153 = addi %13#2, %30 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %154 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %155 = constant %154 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = -1 : i64} : <>, <i64>
    %156 = addi %136#1, %155 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i64>
    %157 = buffer %136#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i64>
    %158 = buffer %156, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i64>
    %159 = andi %157, %158 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i64>
    %160 = buffer %159, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i64>
    %161:4 = fork [4] %160 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i64>
    %162 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %163 = constant %162 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 0 : i64} : <>, <i64>
    %164 = cmpi eq, %161#3, %163 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i64>
    %165 = buffer %141, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i32>
    %166 = buffer %153, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i32>
    %167 = select %152#3[%165, %166] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %168 = buffer %142, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i64>
    %169 = buffer %161#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i64>
    %170 = select %152#2[%168, %169] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i64>
    %171 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_2"} : <>
    %172 = constant %171 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_2", value = true} : <>, <i1>
    %173 = xori %152#1, %172 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %174 = buffer %164, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i1>
    %175 = andi %173, %174 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %176 = buffer %152#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i1>
    %177 = buffer %175, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i1>
    %178 = ori %176, %177 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %179:4 = fork [4] %178 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i1>
    %180 = addi %13#1, %32 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %181 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %182 = constant %181 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = -1 : i64} : <>, <i64>
    %183 = addi %161#1, %182 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i64>
    %184 = buffer %161#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i64>
    %185 = buffer %183, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i64>
    %186 = andi %184, %185 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i64>
    %187 = buffer %186, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i64>
    %188:4 = fork [4] %187 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i64>
    %189 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %190 = constant %189 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 0 : i64} : <>, <i64>
    %191 = cmpi eq, %188#3, %190 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i64>
    %192 = buffer %180, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i32>
    %193 = select %179#3[%167, %192] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %194 = select %179#2[%170, %188#2] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i64>
    %195 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %196 = constant %195 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = true} : <>, <i1>
    %197 = xori %179#1, %196 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %198 = buffer %191, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i1>
    %199 = buffer %197, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <i1>
    %200 = andi %199, %198 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %201 = buffer %179#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i1>
    %202 = ori %201, %200 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %203 = buffer %202, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i1>
    %204:4 = fork [4] %203 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %205 = addi %13#0, %34 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %206 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %207 = constant %206 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = -1 : i64} : <>, <i64>
    %208 = addi %188#1, %207 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i64>
    %209 = buffer %188#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i64>
    %210 = buffer %208, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer69"} : <i64>
    %211 = andi %209, %210 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i64>
    %212 = buffer %211, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer70"} : <i64>
    %213:2 = fork [2] %212 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i64>
    %214 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %215 = constant %214 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 0 : i64} : <>, <i64>
    %216 = cmpi eq, %213#1, %215 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i64>
    %217 = buffer %193, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i32>
    %218 = buffer %205, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer68"} : <i32>
    %219 = select %204#3[%217, %218] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %220 = buffer %194, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <i64>
    %221 = select %204#2[%220, %213#0] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i64>
    %222 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %223 = constant %222 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %224 = xori %204#1, %223 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %225 = buffer %216, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer71"} : <i1>
    %226 = buffer %224, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer74"} : <i1>
    %227 = andi %226, %225 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %228 = buffer %204#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i1>
    %229 = ori %228, %227 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %230 = buffer %229, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer75"} : <i1>
    %231:3 = fork [3] %230 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i1>
    %232 = buffer %219, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer72"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %231#2, %232 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %233 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %trueResult_6, %falseResult_7 = cond_br %231#1, %233 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %234 = buffer %221, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer73"} : <i64>
    %trueResult_8, %falseResult_9 = cond_br %231#0, %234 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    sink %trueResult_8 {handshake.name = "sink1"} : <i64>
    %235 = mux %index_11 [%9, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %235, %0#1 : <i32>, <>
  }
}

